$env.config.edit_mode = 'vi'
if (which nvim | is-not-empty) {
  $env.EDITOR = "nvim"
  $env.VISUAL = "nvim"
}

# Keep aliases for the tools you use. Remove ls and du to retain the built-ins.
alias vi = ^nvim
alias vim = ^nvim
alias l = ^eza --icons --grid --group-directories-first
alias ll = ^eza -l
alias ls = ^eza
alias du = ^dust
alias grep = ^rg
alias img = ^chafa

alias j = ^jj
alias ja = ^jj abandon
alias js = ^jj split
alias je = ^jj edit
alias jn = ^jj new
alias jb = ^jj bookmark
alias jw = ^jj workspace
alias jrb = ^jj rebase
alias jst = ^jj status
alias jgf = ^jj git fetch
alias jgp = ^jj git push

# Follow Yazi's last directory only on a successful exit.
def --env y [...args: string] {
  let tmp = (^mktemp ($env.TMPDIR? | default "/tmp" | path join "yazi-cwd.XXXXXXXX"))
  let cwd = try {
    ^yazi ...$args --cwd-file $tmp
    open --raw $tmp | str trim --right --char (char nl)
  } catch { |err|
    rm -f $tmp
    error make $err.raw
  }
  rm -f $tmp
  if ($cwd != "") and ($cwd != $env.PWD) and (($cwd | path type) == "dir") {
    cd $cwd
  }
}
