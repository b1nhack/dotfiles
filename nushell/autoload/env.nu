use std/util "path add"

# PATH
path add -a "~/.local/bin"
path add -a "~/.local/share/cargo/bin"
path add -a "~/.opencode/bin"

$env.ESCDELAY = 0

$env.EZA_CONFIG_DIR = ("~/.config/eza" | path expand)
$env.RZ_RCFILE = ("~/.config/rizin/rizinrc" | path expand)

$env.RUSTUP_HOME = ("~/.local/share/rustup" | path expand)
$env.CARGO_HOME = ("~/.local/share/cargo" | path expand)
$env.RUSTUP_AUTO_INSTALL = 0

$env.GNUPGHOME = ("~/.local/share/gnupg" | path expand)

$env.EDITOR = "nvim"
$env.VISUAL = "nvim"
$env.MANPAGER = "nvim +Man!"
$env.LESSHISTFILE = "-"

$env.LS_COLORS = (vivid generate tokyonight-night)
