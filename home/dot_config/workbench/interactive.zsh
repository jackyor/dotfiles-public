[[ -o interactive ]] || return 0

# Homebrew completions on Apple silicon, before the shell runs compinit.
if [[ -d /opt/homebrew/share/zsh/site-functions ]]; then
  typeset -gU fpath
  fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
fi

bindkey -v
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi
if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi
if (( $+commands[nvim] )); then
  export EDITOR=nvim VISUAL=nvim
fi

# Let Yazi tell this shell where the session ended.
y() {
  local tmp cwd result
  tmp=$(mktemp "${TMPDIR:-/tmp}/yazi-cwd.XXXXXXXX") || return 1
  {
    command yazi "$@" --cwd-file="$tmp"
    result=$?
    if (( result == 0 )) && [[ -s $tmp ]]; then
      cwd=$(<"$tmp")
      if [[ -d $cwd && $cwd != "$PWD" ]]; then
        builtin cd -- "$cwd" || return 1
      fi
    fi
    return $result
  } always {
    command rm -f -- "$tmp"
  }
}
