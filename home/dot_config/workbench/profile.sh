# Shared login defaults for ~/.profile.
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
if command -v nvim >/dev/null 2>&1; then
  export EDITOR="${EDITOR:-nvim}"
  export VISUAL="${VISUAL:-nvim}"
fi

for bin_dir in "$HOME/.cargo/bin" "$HOME/.pub-cache/bin" "$HOME/flutter/bin"; do
  [ -d "$bin_dir" ] || continue
  case ":$PATH:" in
    *":$bin_dir:"*) ;;
    *) PATH="$bin_dir:$PATH" ;;
  esac
done
unset bin_dir
export PATH
