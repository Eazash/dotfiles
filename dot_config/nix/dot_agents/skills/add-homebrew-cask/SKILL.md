---
name: add-homebrew-cask
description: How to add a Homebrew cask to the nix-darwin config.
user-invocable: false
allowed-tools: Edit(modules/homebrew.nix), Bash(brew info --cask *)
---

# Adding a Homebrew Cask

Add casks to the `casks = [ ... ]` list in `~/.config/nix/modules/homebrew.nix` using the string shorthand:

```nix
# Brief description
"cask-name"
```

## Greedy casks

`greedy = true` makes `brew bundle` upgrade a cask even when it is `auto_updates true` or `version :latest`. Homebrew judges "outdated" from its own install record, not the app's real version, so on a self-updating app greedy reinstalls the version the app already has, or an older one, and quits the app if it is running. The app's own updater is usually ahead of the cask.

Set greedy only when the user says the app should be strictly managed by Homebrew (its in-app updater is off or unwanted):

```nix
# Brief description
{
  name = "cask-name";
  greedy = true;
}
```

## Rules

- Keep rough alphabetical order.
- Always add a short comment above the entry describing what the app does.
- If the cask lives in a third-party tap, add the tap to `taps = [ ... ]` first.
- Never set `greedy = true` on your own judgment, including because `brew info` shows `Auto-updates: Yes`. Only on the user's explicit request.
