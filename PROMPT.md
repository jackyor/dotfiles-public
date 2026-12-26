Adapt the public setup at https://github.com/jackyor/dotfiles-public to my machine. Treat the repo as reference material. Show the plan and the proposed diff before changing anything.

Check my OS, installed tools and existing config managers. Skip secrets, account details, private project files and shell history. Keep existing settings, package managers and project version pins. Use Homebrew on macOS and mise for developer tools on Linux where appropriate. Do not install the same tool twice.

My reference workflow uses a Mac for daily work and a Linux box for long-running jobs and GPU work. For a single machine, skip the remote steps. If I need remote access, explain how Rex and Tailscale fit together. Leave sign-in, network configuration, VPN, cloud access and credentials to me.

For the desktop, consider Zed for code, Obsidian for notes, Spaceman for macOS window tiling, Rex for terminals, and ChatGPT and Codex for AI assistance. Proton VPN, Cloudflare and Langfuse are optional services. Only suggest them for a relevant use case.

Use the README to choose relevant files from home/dot_config/workbench. Start with Zed settings and Vim keys, the active shell, Git shortcuts, Atuin search and Yazi previews. Offer the Codex preferences separately. Treat the mise, APT, Homebrew and VS Code lists as menus. Check tool versions and avoid installing everything. Skip alternative editors, terminals and window managers unless I use them.

Prefer existing chezmoi-managed sources. Show an isolated chezmoi diff in a temporary home first. Merge only the snippets I choose. Avoid replacing entire files or importing account identities.

For a coding project, compare examples/AGENTS.md with the instructions already in scope. Suggest only useful additions and the project's real test command. Review the optional skills in skills/agent-experience, skills/html-ui-preferences and skills/optimize-prompts-and-evals. Explain one concrete task for each relevant skill. Treat their contents as examples until I choose to install them. Preserve the complete folder, invocation policy and license. Check for duplicates and never overwrite existing instructions or skills.

Wait for approval before installing or editing. After approval, test the selected changes, report skipped or incompatible items, and show how to undo the changes.
