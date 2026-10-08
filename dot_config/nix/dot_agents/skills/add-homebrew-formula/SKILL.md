---
name: add-homebrew-formula
description: How to add a Homebrew formula to the nix-darwin config. Use when user wants to install a CLI tool or library via Homebrew, add a brew formula, or says "add X via brew".
user-invocable: false
allowed-tools: Edit(modules/homebrew.nix), Bash(brew search *), Bash(brew info *)
---

# Adding a Homebrew Formula

## Workflow

### 1. Search for the formula

```bash
brew search <name>
```

### 2. Confirm it is a formula

```bash
brew info <name>
```

- If "From:" URL contains `homebrew-cask` or "Artifacts" shows a `.app` → it's a **cask** → use the `add-homebrew-cask` skill instead
- Otherwise → it's a formula → continue below

### 3. Add to `brews` in `~/.config/nix/modules/homebrew.nix`

Insert a string entry, keeping rough alphabetical order:

```nix
brews = [
  # Brief description of what the formula does
  "formula-name"
];
```

Use the Edit tool to insert the two lines (comment + entry).

If the formula lives in a third-party tap, add the tap to `taps = [ ... ]` first.

### 4. Suggest a darwin rebuild

```bash
sudo darwin-rebuild switch --flake ~/.config/nix#m5
```
