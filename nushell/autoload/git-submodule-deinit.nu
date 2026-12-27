def "git submodule deinit" [submodule: path] {
    ^git submodule deinit -f $submodule | ignore
    git rm -f $submodule | ignore
    rm -rf $".git/modules/($submodule)"
    print $"($submodule) deleted."
}
