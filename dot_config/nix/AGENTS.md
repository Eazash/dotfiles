## Chezmoi

This directory is a chezmoi target, not a git repo. Its source and git history live at `~/.local/share/chezmoi/dot_config/nix`; commits happen there.

After editing a file here:

1. Sync it to source: `chezmoi re-add <path>` for a tracked file, `chezmoi add <path>` for a new one (`--encrypt` for private files). `re-add` keeps `encrypted_` attributes, so `modules/claude-private.nix` stays age-encrypted in source.
2. Commit in source: `git -C ~/.local/share/chezmoi ...`.

`chezmoi apply` overwrites this directory from source, so sync edits first. `chezmoi status` lists files that differ between the two.
