# ~/.zprofile runs for login shells after the system sets its PATH.
# If you share a ~/.profile with Bash, source it before this block.
typeset -gU path PATH
for bin_dir in /opt/homebrew/sbin /opt/homebrew/bin "$HOME/.local/bin" "$HOME/.local/share/mise/shims"; do
  [[ -d "$bin_dir" ]] && path=("$bin_dir" $path)
done
unset bin_dir
export PATH
