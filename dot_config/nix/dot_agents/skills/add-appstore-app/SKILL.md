---
name: add-appstore-app
description: Add a Mac App Store app to the Nix darwin config using mas. Use when user wants to install an App Store app, add an app to masApps, or says "add X from the App Store".
user-invocable: false
allowed-tools: Edit(modules/homebrew.nix), Bash(mas info *), Bash(mas search *)
---

# Adding an App Store App

## Workflow

### 1. Look up or search for the app

**If you know the canonical Mac App Store ID for this app from training knowledge** (e.g. Xcode = 497799835), run `mas info <id>` to confirm the app name matches. If it matches, use that ID and skip to step 3.

**Otherwise:** search the Mac App Store. This command requires network access — if the agent/runtime restricts it, request permission and retry.

```bash
mas search "<app-name>"
```

### 2. Select the right result

- If `mas info` confirmed a known ID → proceed with that ID
- If searching: if the first result is an exact match (case-insensitive) → confirm with the user and proceed
- If no exact match → show the top 5 results and ask the user which one to install

### 3. Add to `masApps` in `~/.config/nix/modules/homebrew.nix`

Insert a new entry, keeping alphabetical order:

```nix
masApps = {
  "Existing App" = 123456789;
  "New App Name" = <ID>;
};
```

Use the Edit tool to insert the line.

### 4. Suggest a darwin rebuild

```bash
sudo darwin-rebuild switch --flake ~/.config/nix#m5
```

<!-- TODO: detect the correct selector (m1/m5) from hostname automatically -->
