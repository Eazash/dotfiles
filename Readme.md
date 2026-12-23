# Dotfiles Repo managed with chezmoi
This is my personal dotfiles repository that I manage using [chezmoi](https://www.chezmoi.io)

## How it fits together
Three tools share the work here. Nix sets up the Mac itself and my shell, Homebrew installs
the software, and chezmoi puts config files where they belong. chezmoi also delivers the
config that the other two read, so every change starts in this repo.

## The system and shell
Everything in `dot_config/nix` describes the machine: macOS settings, Touch ID for sudo, the
shell, git, and the services a particular host needs. It uses nix-darwin for the system and
home-manager for my user account.

Each file in `modules/` covers one concern, and `flake.nix` combines the shared ones with any
extras for a specific host. Hosts are named after the machine's hostname, so once a machine is
set up, this picks the right one:

```bash
sudo darwin-rebuild switch --flake ~/.config/nix
```

You won't find a `.zshrc` in this repo, because home-manager generates it from
`modules/home.nix`. That's the place to edit aliases, functions, `PATH` and git settings. Run
`chezmoi apply` and then the command above for the change to take effect.

## Packages
`.brew/Brewfile` lists every command-line tool, GUI app and App Store app I want installed.
When it changes, `chezmoi apply` installs whatever is missing. It doesn't upgrade anything, and
taking an entry off the list doesn't uninstall it.

`~/.homebrew/Brewfile` is a link back to that file. This means I can run `brew install` or
`brew uninstall` as usual, and a small wrapper in my shell records the change in this repo.
It still needs a commit afterwards.

## App configs
The rest of `dot_config`, plus the `dot_*` files at the top level, are ordinary config files
for my editor, terminals, prompt and keyboard remapping. chezmoi copies them into my home
directory as they are.

## Agent instructions
My coding agents all read the same global instructions, kept in
`dot_config/nix/dot_agents/AGENTS.md`. home-manager links that one file to the places the
different agents look for it.

The skills in `.agents/skills` are separate. They only help agents working in this repo, and
they don't get installed to my home directory.

## Agent skills
The skills I use everywhere are installed by [skills.sh](https://skills.sh) from
`~/skills-lock.json`, which pins each one to a commit. Some are mine, from `Eazash/skills`, and
the rest are third-party.

skills.sh treats my home directory as the "project". Skills land in `~/.agents/skills`, where
Codex, Cursor, Copilot and most other agents look, and `~/.claude/skills` links to them for
Claude Code. For this to work, always run `skills` from `~` and without `-g`.

When the lock file changes, `chezmoi apply` installs the pinned skills with telemetry off,
using `run_onchange_after_skills-install.sh.tmpl`.

To update skills, push any changes to my own first, then run this and commit the result:

```bash
cd ~ && skills update -p --discover
chezmoi re-add ~/skills-lock.json
```

To add or remove one, run `skills add <source> -s <skill>` or `skills remove <skill>` from `~`,
then re-add the lock file and commit in the same way.

## Setting up a new machine
You'll need to run `chezmoi apply` twice. The first run puts the Nix config in place, then stops
because Homebrew isn't installed yet. The Nix step installs Homebrew, and the second run can
then install the packages and skills:

```bash
chezmoi apply
sudo darwin-rebuild switch --flake ~/.config/nix#<host>
chezmoi apply
```
