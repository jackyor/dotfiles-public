# Dotfiles and Codex skills

I use a Mac for everyday work and a Linux PC for long-running jobs. I keep a few habits the same on both machines, from moving between panes to reviewing a change with Codex. Here are six settings files, [three skills and my working agreement](#codex) to try one at a time.

I use Homebrew on macOS and mise for developer tools on Linux. If you use a coding assistant, [copy the setup prompt](PROMPT.md) to plan a version for your machine.

| File | What to try |
| --- | --- |
| [Zsh](home/dot_config/workbench/interactive.zsh) | Run `y`, browse in Yazi and quit with `q`. Your shell follows the final directory. |
| [Yazi](home/dot_config/workbench/yazi.toml) | Show dotfiles and preview Markdown at the width of the preview pane. |
| [Zed](home/dot_config/workbench/zed-keymap.json) | In Vim normal mode, move between panes with Ctrl+h/j/k/l. Shift+h/l switches tabs. |
| [tmux](home/dot_config/workbench/tmux.conf) | Use the prefix followed by h/j/k/l to move. In copy mode, select with v and copy with y. |
| [Git](home/dot_config/workbench/git.inc) | Check status with `git st` and read a compact branch graph with `git lg -10`. |
| [mise](home/dot_config/workbench/mise.toml) | Pick from Node 24, Python 3.14, uv, stable Rust, and a few terminal tools. |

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

All six files land under `$cfg`. Nothing hooks into shell startup or installs packages. From this clone, try the Git aliases for one command at a time.

```sh
git -c include.path="$cfg/git.inc" st
git -c include.path="$cfg/git.inc" lg -10
```

To test the shell, run `cfg="$cfg" zsh -f`, then `source "$cfg/interactive.zsh"` in the new shell. Type `exit` to leave. For tmux, use a fresh server with `tmux -L workbench-demo -f "$cfg/tmux.conf" new-session`. Its default prefix is Ctrl+b.

## Keep selected settings

Merge only the entries you want into your own configuration. If you use chezmoi, edit the managed files with `chezmoi edit` and check `chezmoi diff` before applying each target.

- **Shell** — The snippet turns on vi editing, chooses Neovim when available and initializes mise and zoxide when installed. Skip lines your shell already runs. On Apple silicon, put the Homebrew completion path before `compinit`. Linux skips that block when the directory is absent.
- **Tools** — Copy selected entries into the `[tools]` table in `~/.config/mise/config.toml`. Check them with `mise ls --current` and install only what you need, for example `mise install node@24`. Use exact versions for repeatable builds. The sample tracks moving releases.
- **File previews** — For Markdown, install [Glow](https://github.com/charmbracelet/glow) and [Piper](https://github.com/yazi-rs/plugins/tree/main/piper.yazi). To keep the plugin in the demo, run `YAZI_CONFIG_HOME="$cfg" ya pkg add yazi-rs/plugins:piper`, then `YAZI_CONFIG_HOME="$cfg" yazi`. Skip the previewer block if you only want hidden files.
- **Keys and aliases** — Merge the Zed objects into your keymap array with Vim mode enabled. Check for existing bindings before adding lines to `~/.tmux.conf` or aliases to `~/.gitconfig`.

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
