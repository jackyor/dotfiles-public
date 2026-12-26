# My setup

I write code in Zed on a Mac. I use Spaceman to tile windows and Rex to connect to my Linux PC over Tailscale.

## Config

| Tool | Files |
| --- | --- |
| Zed | [Settings](config/zed/settings.json) · [Vim keys](config/zed/keymap.json) · [Extensions](config/zed/extensions.json) |
| Zsh | [.zshrc](config/shell/.zshrc) · [.zshenv](config/shell/.zshenv) · [.zprofile](config/shell/.zprofile) |
| Bash | [.bashrc](config/shell/.bashrc) · [.profile](config/shell/.profile) |
| Git | [.gitconfig](config/.gitconfig) |
| Atuin | [History search](config/atuin.toml) |
| Yazi | [File previews](config/yazi/yazi.toml) · [Plugins](config/yazi/package.toml) |
| Neovim | [Rex clipboard](config/nvim/options.lua) · [StyLua](config/nvim/stylua.toml) |
| Linux | [mise](config/mise.toml) · [APT](config/linux-packages.txt) |
| Mac | [Brewfile](config/Brewfile) |
| Codex | [Preferences](config/codex/config.toml) · [AGENTS.md](config/codex/AGENTS.md) |

I manage my own dotfiles with chezmoi. These are public extracts. Copy the settings you want or [use the setup prompt](PROMPT.md) to review a diff first. The Zed extensions list is separate because merging that key enables automatic installs.

## Codex skills

- [Agent Experience](skills/agent-experience/SKILL.md) checks whether an agent can find a dataset and verify its source.
- [HTML & UI](skills/html-ui-preferences/SKILL.md) reviews interface copy, icons and links.
- [Prompt evals](skills/optimize-prompts-and-evals/SKILL.md) compares prompt changes case by case. [Source](skills/optimize-prompts-and-evals/references/source.md) · [License](skills/optimize-prompts-and-evals/LICENSE.txt)

I chose these three from my local skills and edited them for sharing. To try one, review its folder and copy the whole folder into your project’s `.agents/skills/`. Start a new session and invoke the skill by name, such as `$agent-experience`.
