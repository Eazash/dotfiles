---
name: apply-homebrew-changes
description: How Homebrew packages are declared and applied on these machines. Use after editing .brew/Brewfile, when a package is missing or extra, when brew itself is missing, or before changing how Homebrew is set up.
user-invocable: false
---

# Applying Homebrew changes

## Principles

- **The Brewfile is the record.** `.brew/Brewfile` in this repo lists every tap, formula, cask and App Store app. Change packages by changing it, not by installing ad hoc.
- **chezmoi applies it.** `~/.homebrew/Brewfile` is a chezmoi symlink to `.brew/Brewfile`, which is where `brew bundle --global` looks. `run_onchange_after_brew-bundle.sh.tmpl` hashes the Brewfile, so `chezmoi apply` runs `brew bundle install --global --no-upgrade` only when it changed.
- **Never upgrade or clean up as a side effect.** Installs use `--no-upgrade`. Removing an entry does not uninstall it; that's `brew bundle cleanup --global`, only when the user asks.
- **nix only bootstraps Homebrew.** `dot_config/nix/modules/homebrew-bootstrap.nix` installs Homebrew during `darwin-rebuild switch` when `/opt/homebrew` has no working checkout, then Homebrew updates itself. nix does not pin or manage packages.
- **Trust is declared in the Brewfile.** Third-party taps or items get `trusted: true`, so a fresh machine can install them.
- **App Store apps go through mas.** `brew "mas"` is in the Brewfile; `mas "Name", id: <id>` entries need the user signed in to the App Store.

## Apply

```bash
chezmoi apply
```

Read the output: `brew bundle` names each entry it could not install. A failing entry makes the script exit non-zero, so the next `chezmoi apply` retries.

## Interactive installs

In interactive zsh, a `brew` wrapper (`dot_config/nix/modules/brew-wrapper.zsh`) records `brew install` and `brew uninstall` in the Brewfile. Agents should edit the Brewfile instead, keeping entries in their section with a comment.

## Brew is missing

Run `sudo darwin-rebuild switch --flake ~/.config/nix#<host>`, then `chezmoi apply`.
