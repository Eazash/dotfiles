# Dotfiles Repo managed with chezmoi
This is my personal dotfiles repository that I manage using [chezmoi](https://www.chezmoi.io)

## Managed Files 
- .zshrc
- .zshrc.d
- .zshrc.d/aliases.sh
- .zshrc.d/completions.sh
- .zshrc.d/custom_functions.sh
- .zshrc.d/path_config.sh
- .zshrc.d/variables.sh

## Agent skills
Skills are installed by [skills.sh](https://skills.sh) from `~/skills-lock.json`, which
pins every skill (mine from `Eazash/skills`, plus third-party ones) to a commit.

- **Where they go:** home is the skills.sh "project", so skills land in `~/.agents/skills`
  (Codex, Cursor, Copilot and most agents) with links from `~/.claude/skills` (Claude Code).
  Always run `skills` from `~` without `-g`.
- **Install:** `chezmoi apply` runs `run_onchange_after_skills-install.sh.tmpl` whenever
  the lock changes. It runs `skills install` with telemetry off.
- **Update:** push skill changes first, then
  `cd ~ && skills update -p --discover`, `chezmoi re-add ~/skills-lock.json`, commit.
- **Add or remove:** `cd ~ && skills add <source> -s <skill>` or `skills remove <skill>`,
  then re-add the lock and commit.
