# Dotfiles and Codex skills

I use Rex on a Mac and connect to a Linux PC for long-running jobs. I usually start in Zed. In the terminal, I type `y` to browse in Yazi, then quit to land in the directory I picked.

These are settings I’ve saved, including some older editor and window manager setups. Start with a single file or [copy the setup prompt](PROMPT.md) to adapt a few of them. My [Codex instructions and three skills](#codex) are separate from the dotfiles.

## Pick a file

| Area | Settings | What to try |
| --- | --- | --- |
| Zed | [Settings](home/dot_config/workbench/zed-settings.json) · [Keys](home/dot_config/workbench/zed-keymap.json) | With Vim mode on, type `jj` to leave insert mode. Use Space then v or h for splits and Ctrl+h/j/k/l to move. |
| Shell | [Zsh](home/dot_config/workbench/interactive.zsh) · [Environment](home/dot_config/workbench/env.zsh) · [Login](home/dot_config/workbench/login.zsh) | Set up completions, history search, directory jumps and short commands for Jujutsu. |
| Other shells | [Bash](home/dot_config/workbench/interactive.bash) · [Profile](home/dot_config/workbench/profile.sh) · [Nushell](home/dot_config/workbench/nushell/config.nu) · [Nu environment](home/dot_config/workbench/nushell/env.nu) | Activate mise in Bash or try the Yazi shortcut in Nu. |
| History | [Atuin](home/dot_config/workbench/atuin.toml) | Keep the search view compact. Enter runs the selected command. |
| Files | [Yazi](home/dot_config/workbench/yazi.toml) · [Plugins](home/dot_config/workbench/package.toml) | Preview a CSV with DuckDB and Markdown with Glow. |
| Git | [Aliases and defaults](home/dot_config/workbench/git.inc) | Run `git st` or see a compact graph with `git lg -10`. |
| Codex | [Preferences](home/dot_config/workbench/codex.toml) | Try Vim mode in the terminal UI. Merge only keys supported by your version. |
| Linux | [mise](home/dot_config/workbench/mise.toml) · [APT list](home/dot_config/workbench/linux-packages.txt) | Pick runtimes, command-line tools and libraries available for your distribution. |
| macOS | [Brewfile](home/dot_config/workbench/Brewfile) · [VS Code extensions](home/dot_config/workbench/Brewfile.vscode) | Read these as saved lists. Pick packages and extensions individually. |
| VS Code | [Settings](home/dot_config/workbench/vscode-settings.json) · [Keys](home/dot_config/workbench/vscode-keybindings.json) | Use relative line numbers and Vim navigation. Shift+Alt+a/b switches terminals. |
| Other setups | [Neovim](home/dot_config/workbench/nvim-clipboard.lua) · [AeroSpace](home/dot_config/workbench/aerospace.toml) · [Ghostty](home/dot_config/workbench/ghostty.conf) | Try clipboard forwarding, move a window with Option+Shift+1–9, or choose a Nerd Font. |

## Try it in a temporary directory

Clone the examples and use [chezmoi](https://www.chezmoi.io/) to preview the changes in a temporary home. The [source root](.chezmoiroot) keeps documentation out of the destination.

```sh
git clone https://github.com/jackyor/dotfiles-public.git &&
cd dotfiles-public &&
demo=$(mktemp -d)

workbench_chezmoi() {
  test -d "${demo:?}" && test -f "$PWD/.chezmoiroot" || return 1
  HOME="$demo" XDG_CONFIG_HOME="$demo/.config" XDG_STATE_HOME="$demo/.local/state" \
    XDG_DATA_HOME="$demo/.local/share" XDG_CACHE_HOME="$demo/.cache" \
    chezmoi --source "$PWD" --destination "$demo" \
      --persistent-state "$demo/state.boltdb" "$@"
}

workbench_chezmoi diff
```

If the diff shows only the expected files, continue in the same shell.

```sh
workbench_chezmoi apply &&
workbench_chezmoi verify &&
cfg="$demo/.config/workbench"
```

All the examples land under `$cfg`. Nothing hooks into shell startup or installs packages. From this clone, try the Git aliases for one command at a time.

```sh
git -c include.path="$cfg/git.inc" st
git -c include.path="$cfg/git.inc" lg -10
```

To test the shell, run `cfg="$cfg" zsh -f`, then `source "$cfg/interactive.zsh"` in the new shell. Type `exit` to leave.

## Keep selected settings

Merge only the entries you want into your own configuration. If you use chezmoi, edit the managed files with `chezmoi edit` and check `chezmoi diff` before applying each target.

- **Shell** — Merge `env.zsh`, `login.zsh` and `interactive.zsh` into the corresponding Zsh startup files. On Apple silicon, put the Homebrew completion path before `compinit`. Keep only one activation for each shell integration. The Nu examples use external tools for some built-ins, including `ls` and `du`.
- **Packages** — I use Homebrew on macOS and mise on Linux. Copy selected entries into your own file and preserve any project pins. Several tools follow new releases. The optional Dagger entry includes prereleases. The Linux list includes packages from third-party repositories and services you may want to skip.
- **Yazi** — Use `YAZI_CONFIG_HOME="$cfg" ya pkg list` to check both plugin pins. After reviewing them, use `YAZI_CONFIG_HOME="$cfg" ya pkg install` and `YAZI_CONFIG_HOME="$cfg" yazi` for an isolated configuration. Install DuckDB and Glow separately for the previews.
- **Editors** — Merge keymap entries into the existing arrays. Zed uses JetBrains Mono, optional themes, Prettier for JavaScript and ty with Ruff for Python. In a trusted terminal with OSC 52 support, source the Neovim snippet before the first clipboard operation.
- **Git** — Check your existing aliases and pull strategy before merging the file. It sets the editor to Neovim and restricts pulls to fast-forwards.

## Codex

I keep the rules I use every day in [AGENTS.md](examples/AGENTS.md). For example, when I question a change, I want the agent to check its reasoning before editing again. Pick the lines you agree with and merge them into your own instructions. Keep the project's test command with the project.

For tasks I repeat, I use skills.

| Skill | An example I’d give Codex |
| --- | --- |
| [Agent Experience](skills/agent-experience/SKILL.md) | `$agent-experience` Start at https://hkdataatlas.com/. Can you find a monthly CSV and verify its units? Show the first step that required guessing. |
| [HTML and UI Preferences](skills/html-ui-preferences/SKILL.md) | `$html-ui-preferences` Review the export dialog. Cut repeated hints and keep any limits that affect the decision. |
| [Optimize prompts and evals](skills/optimize-prompts-and-evals/SKILL.md) | `$optimize-prompts-and-evals` Compare the two saved runs by case. Which mistakes disappeared and which ones are new? Use the existing outputs. |

### Try one skill

From this clone, read the skill and its files. Copy the whole folder to a project you control. This Bash example asks for the project directory and stops if the destination already exists.

```bash
(
  set -eu
  read -r -p 'Project directory? ' project
  test -n "$project" && test -d "$project" || exit 1
  skill=agent-experience
  target="$project/.agents/skills/$skill"
  mkdir -p "$project/.agents/skills"
  mkdir "$target"
  cp -R "skills/$skill/." "$target/"
)
```

Open a new Codex session in that project and try the matching example. Agent Experience runs on explicit invocation. The other two also support automatic selection. To undo the install, remove only the folder you added. The chezmoi demo is separate and never installs these instructions.

See OpenAI's guides to [skills](https://developers.openai.com/codex/skills) and [instruction files](https://developers.openai.com/codex/guides/agents-md). The evaluation skill includes its [source and changes](skills/optimize-prompts-and-evals/references/source.md) and [Apache 2.0 license](skills/optimize-prompts-and-evals/LICENSE.txt).

### Review a change with Codex

For a small shell change, I give Codex a concrete failure case and a way to check it. Here is a prompt you can adapt.

> Review the `y` function in `home/dot_config/workbench/interactive.zsh`. Run `zsh -n`, then test in an isolated interactive Zsh with a temporary HOME and a stub for Yazi. Check a directory containing spaces, a failed exit, and an empty result. Verify the shell changes directories only on success and leaves no temporary file. Report the commands and any case you could not test.
