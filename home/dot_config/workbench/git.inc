[alias]
    co = checkout
    br = branch
    ci = commit
    st = status
    lg = log --oneline --graph --decorate --pretty=format:'%h %d %s [%cr] <%an>'

[core]
    editor = nvim
[color]
    ui = auto
[format]
    pretty = oneline
[pull]
    rebase = true
    ff = only
[push]
    default = current
