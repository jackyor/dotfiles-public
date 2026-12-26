[[ -o interactive ]] || return 0

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export NU_CONFIG_DIR="$XDG_CONFIG_HOME/nushell"

typeset -gU path PATH
for bin_dir in /opt/homebrew/sbin /opt/homebrew/bin "$HOME/.local/bin" "$HOME/.local/share/mise/shims"; do
  [[ -d "$bin_dir" ]] && path=("$bin_dir" $path)
done
for bin_dir in /opt/podman/bin /opt/homebrew/opt/ruby/bin "$HOME/.pub-cache/bin" \
  "$HOME/.foundry/bin" "$HOME/.cargo/bin" "$HOME/.bun/bin" "$HOME/.pixi/bin" "$HOME/go/bin"; do
  [[ -d "$bin_dir" ]] && path+=("$bin_dir")
done
unset bin_dir
export PATH

# Homebrew completions on Apple silicon, before the shell runs compinit.
if [[ -d /opt/homebrew/share/zsh/site-functions ]]; then
  typeset -gU fpath
  fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
fi

# For Oh My Zsh, set these before loading the framework:
# ZSH_THEME="robbyrussell"
# plugins=(git docker)

bindkey -v
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi
if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi
if (( $+commands[atuin] )); then
  eval "$(atuin init zsh)"
fi
if (( $+commands[nvim] )); then
  export EDITOR=nvim VISUAL=nvim
  alias vi=nvim vim=nvim
fi
if (( $+commands[eza] )); then
  alias l='eza --icons --grid --group-directories-first'
  alias ll='eza -l' ls=eza
fi
if (( $+commands[jj] )); then
  alias j=jj ja='jj abandon' js='jj split' je='jj edit' jn='jj new'
  alias jb='jj bookmark' jw='jj workspace' jrb='jj rebase' jst='jj status'
  alias jgf='jj git fetch' jgp='jj git push'
fi
if (( $+commands[chafa] )); then
  alias img=chafa
fi

# Let Yazi tell this shell where the session ended.
y() {
  emulate -L zsh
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
