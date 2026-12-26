# My setup

I write code in Zed on a Mac. I use Spaceman to tile windows and Rex to connect to my Linux PC over Tailscale.

## Config

| Tool | Files |
| --- | --- |
| Zed | [Settings](config/zed/settings.json) · [Vim keys](config/zed/keymap.json) · [Extensions](config/zed/extensions.json) |
| Spaceman | [Window layout and shortcuts](config/spaceman/config.toml) |
| Zsh | [.zshrc](config/shell/.zshrc) · [.zshenv](config/shell/.zshenv) · [.zprofile](config/shell/.zprofile) |
| Bash | [.bashrc](config/shell/.bashrc) · [.profile](config/shell/.profile) |
| Git | [.gitconfig](config/.gitconfig) |
| Atuin | [History search](config/atuin.toml) |
| Yazi | [File previews](config/yazi/yazi.toml) · [Plugins](config/yazi/package.toml) |
| Neovim | [Rex clipboard](config/nvim/options.lua) · [StyLua](config/nvim/stylua.toml) |
| Linux | [mise](config/mise.toml) · [APT](config/linux-packages.txt) |
| Mac | [Brewfile](config/Brewfile) |
| Codex | [Preferences](config/codex/config.toml) · [AGENTS.md](config/codex/AGENTS.md) |

In Spaceman I use Option + H/J/K/L to focus a window and add Shift to move it. Option + 1–9 switches workspaces. On macOS, merge the settings you want into `~/Library/Application Support/Spaceman/config.toml` and keep your own window rules.

I manage my own dotfiles with chezmoi. These are public extracts. Copy the settings you want or [use the setup prompt](PROMPT.md) to review a diff first. The Zed extensions list is separate because merging that key enables automatic installs.
