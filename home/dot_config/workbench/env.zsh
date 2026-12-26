# ~/.zshenv runs even for scripts. Keep startup quiet and remove duplicate paths.
typeset -gU path PATH
path=(${path:#PATH=*})
for bin_dir in "$HOME/.local/share/mise/shims" "$HOME/.local/bin"; do
  [[ -d "$bin_dir" ]] && path=("$bin_dir" $path)
done
unset bin_dir
export PATH
