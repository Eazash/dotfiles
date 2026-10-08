---
name: add-homebrew-cask
description: How to add a Homebrew cask to the nix-darwin config.
user-invocable: false
allowed-tools: Edit(modules/homebrew.nix), Bash(brew info --cask *)
---

# Adding a Homebrew Cask

Before adding a cask to `~/.config/nix/modules/homebrew.nix`, check whether it auto-updates:

```bash
brew info --cask <cask_name> | grep "Auto-updates"
```

## Choosing the format

**`Auto-updates: Yes`** → use object form with `greedy = true`:
```nix
# Brief description
{
  name = "cask-name";
  greedy = true;
}
```

**No auto-updates (or field absent)** → use string shorthand:
```nix
# Brief description
"cask-name"
```

## Rules

- Insert into the `casks = [ ... ]` list in `homebrew.nix`, keeping rough alphabetical order.
- Always add a short comment above the entry describing what the app does.
- If the cask lives in a third-party tap, add the tap to `taps = [ ... ]` first.
- Never set `greedy = true` without confirming `Auto-updates: Yes` from `brew info`.
