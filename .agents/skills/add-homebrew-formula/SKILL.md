---
name: add-homebrew-formula
description: How to add a Homebrew formula to the global Brewfile. Use when user wants to install a CLI tool or library via Homebrew, add a brew formula, or says "add X via brew".
user-invocable: false
allowed-tools: Edit(.brew/Brewfile), Bash(brew search *), Bash(brew info *)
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

### 3. Add it under `# Formulae` in `.brew/Brewfile`

Insert a comment and the entry, keeping rough alphabetical order:

```ruby
# Brief description of what the formula does
brew "formula-name"
```

Use the Edit tool to insert the two lines.

If the formula lives in a third-party tap:
- Add `tap "user/repo", trusted: true` under `# Taps` if it isn't there.
- Use the fully-qualified name with trust: `brew "user/repo/formula-name", trusted: true`.

### 4. Apply

Follow the `apply-homebrew-changes` skill.
