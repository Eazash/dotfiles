#!/bin/bash
# Link every top-level dir of the skills clone into ~/.agents/skills (Codex,
# Cursor, Copilot) and ~/.claude/skills (Claude Code). One link per skill, so
# skills installed by other tools stay untouched. Runs on every apply so new
# skills from a pull get linked.
set -euo pipefail

src="$HOME/.local/share/skills"
[[ -d "$src" ]] || { echo "link-skills: $src missing, skipping" >&2; exit 0; }

for dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
  mkdir -p "$dir"

  # Drop links into the clone whose skill no longer exists.
  for link in "$dir"/*; do
    [[ -L "$link" && "$(readlink "$link")" == "$src/"* && ! -e "$link" ]] && rm "$link"
  done

  for skill in "$src"/*/; do
    name="$(basename "$skill")"
    want="$src/$name"
    dest="$dir/$name"
    if [[ -L "$dest" ]]; then
      have="$(readlink "$dest")"
      [[ "$have" == "$want" ]] && continue
      # Replace only links this setup owns: old home-manager store links.
      if [[ "$have" != /nix/store/* ]]; then
        echo "link-skills: $dest links to $have, leaving it" >&2
        continue
      fi
      rm "$dest"
    elif [[ -e "$dest" ]]; then
      echo "link-skills: $dest is not a link, leaving it" >&2
      continue
    fi
    ln -s "$want" "$dest"
  done
done
