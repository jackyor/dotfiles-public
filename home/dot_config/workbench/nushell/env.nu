# Merge into env.nu. Preserve the inherited PATH on machines without these tools.
$env.XDG_CONFIG_HOME = ($env.XDG_CONFIG_HOME? | default ($env.HOME | path join ".config"))
let bins = [
  "/opt/homebrew/bin"
  "/opt/homebrew/sbin"
  "/opt/podman/bin"
  "/opt/homebrew/opt/ruby/bin"
  "/usr/local/bin"
  "/usr/bin"
  "~/flutter/bin"
  "~/.pub-cache/bin"
  "~/.foundry/bin"
  "~/.local/bin"
  "~/.cargo/bin"
  "~/.bun/bin"
  "~/.pixi/bin"
  "/nix/var/nix/profiles/default/bin"
  "/run/current-system/sw/bin"
]
let inherited = if ($env.PATH | describe) == "string" {
  $env.PATH | split row (char esep)
} else {
  $env.PATH
}
$env.PATH = (
  $bins
  | each { path expand }
  | where { |dir| ($dir | path type) == "dir" }
  | append $inherited
  | uniq
)

# Bridge shell completions when using Carapace.
$env.CARAPACE_BRIDGES = 'zsh,fish,bash,inshellisense'
