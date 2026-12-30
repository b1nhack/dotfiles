#!/usr/bin/env nu

def dnf-history [...args: string] {
    let result = (^dnf5 history ...$args --json | complete)
    if $result.exit_code != 0 {
        error make {
            msg: $"dnf5 history ($args | str join ' ') --json: ($result.stderr | str trim)"
        }
    }
    $result.stdout | from json
}

def resolve-baseline [successful: list<any>, override?: int] {
    if $override != null {
        if $override != 0 and $override not-in ($successful | get id) {
            error make {
                msg: $"Invalid baseline ID ($override): use a successful transaction ID from 'dnf5 history list', or 0 to include all history."
            }
        }
        return $override
    }

    # The last Kiwi image transaction marks the end of preinstallation on this machine.
    let baseline = ($successful
        | where {|row| ($row.command_line | default '') =~ `(?:^|[\s=])\S*kiwi_dnf5\.config["']?(?:\s|$)` }
        | get id
        | sort --reverse
        | first)
    if $baseline == null {
        error make {
            msg: "Could not identify the preinstalled baseline. Use --baseline-id with the last preinstalled transaction ID, or 0 to include all history."
        }
    }
    $baseline
}

def read-transaction-details [successful: list<any>] {
    let expected_ids = ($successful
        | where {|row| ($row.command_line | default '') !~ `(?:^|\s)--installroot(?:=|\s+)(?!["']?/["']?(?:\s|$))` }
        | get id
        | sort)
    if ($expected_ids | is-empty) { return [] }

    let first = $expected_ids | first
    let last = $expected_ids | last
    let history = (dnf-history info $"($first)..($last)"
        | where {|row| $row.status == 'Ok' and $row.id in $expected_ids }
        | sort-by id)
    if ($history | get id) != $expected_ids {
        error make {
            msg: 'DNF history details do not match the transaction list. Rerun after any DNF transactions finish.'
        }
    }
    $history
}

# Keep one entry per NEVRA so removing a build leaves other versions and architectures intact.
def apply-package-transaction [previous: record, packages: list<any>, after_baseline: bool] {
    let exported_name_arches = (
        $previous
        | values
        | where export == true
        | get -o name_arch
    )
    let outgoing = $packages | where action in [Remove Replaced]

    # Save replacement information before removing old builds. A replacement keeps an
    # existing name; a removal alone allows a later install of that name to count as new.
    let replaced = ($outgoing | where action == Replaced
        | each {|item| $previous | get -o $item.nevra })
    let replaced_names = $replaced | get -o name | default []
    let exported_replaced_names = $replaced | where export == true | get -o name

    mut installed = $previous
    for item in $outgoing {
        $installed = ($installed | reject -o $item.nevra)
    }
    let remaining_names = (
        $installed
        | values
        | get -o name
        | default []
    )
    let existing_names = $remaining_names | append $replaced_names

    for item in ($packages | where action in [Install Upgrade Downgrade Reinstall]) {
        let parts = ($item.nevra
            | parse --regex `^(?<name>.+)-[^-]+-[^-]+\.(?<arch>[^.]+)$`
            | first)
        let name = $parts.name
        let name_arch = $"($name).($parts.arch)"
        let user_install = ($item.action == 'Install' and $item.reason == 'User')
        let new_addition = ($after_baseline and $user_install and $name not-in $existing_names)

        # Carry export status across versions, or across architectures for a same-name replacement.
        let had_exported_build = ($name_arch in $exported_name_arches or $name in $exported_replaced_names)
        let carries_selection = ($had_exported_build and (
            $item.action in [Upgrade Downgrade Reinstall] or $user_install
        ))
        $installed = ($installed | upsert $item.nevra {
            name: $name
            name_arch: $name_arch
            export: ($new_addition or $carries_selection)
        })
    }
    $installed
}

def main [
    --baseline-id: int # Last preinstalled transaction ID; 0 includes all recorded history.
] {
    $env.LC_ALL = 'C'
    let transactions = dnf-history list
    let successful = $transactions | where status == Ok
    let baseline = resolve-baseline $successful $baseline_id
    let history = read-transaction-details $successful

    # Replay preinstalled packages too, so a new version of one does not count as an addition.
    mut installed = {}
    mut groups = {}
    mut environments = {}
    for transaction in $history {
        let after_baseline = ($transaction.id > $baseline)
        $installed = (
            (apply-package-transaction
                $installed
                $transaction.packages
                $after_baseline
            )
        )

        for item in $transaction.groups {
            if $item.action == 'Remove' {
                $groups = ($groups | reject -o $item.group)
            } else if $after_baseline and $item.action in [Install 'Reason Change'] and $item.reason == 'User' {
                $groups = ($groups | upsert $item.group true)
            }
        }
        for item in $transaction.environments {
            if $item.action == 'Remove' {
                $environments = ($environments | reject -o $item.environment)
            } else if $after_baseline and $item.action in [Install 'Reason Change'] and $item.reason == 'User' {
                $environments = ($environments | upsert $item.environment true)
            }
        }
    }

    let packages = (
        $installed
        | values
        | where export == true
        | get -o name
        | default []
        | uniq
        | sort --ignore-case
    )
    let comps = (($groups | columns) | append ($environments | columns)
        | uniq | sort --ignore-case | each {|id| $"@($id)" })
    let names = $comps | append $packages
    let output = if ($names | is-empty) { '' } else { ($names | str join "\n") + "\n" }
    let latest_transactions = dnf-history list
    if $latest_transactions != $transactions {
        error make {
            msg: 'DNF history changed while building the list. Rerun after DNF finishes.'
        }
    }
    $output | save --force ./dnf.txt
}
