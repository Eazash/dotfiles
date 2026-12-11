#!/bin/bash
# Usage: homebrew-bootstrap.sh <prefix> <user>   (as root)
# Clones upstream Homebrew into <prefix>, keeping Cellar, Caskroom and Taps.
# No-op once <prefix> has a checkout and a real bin/brew.
set -euo pipefail

prefix=$1
user=$2
git=${HOMEBREW_BOOTSTRAP_GIT:-git}
as_user() { sudo -u "$user" -H "$@"; }

[[ -d $prefix/.git && -f $prefix/bin/brew && ! -L $prefix/bin/brew ]] && exit 0
rm -rf "$prefix/.git"
mkdir -p "$prefix"
chown "$user:admin" "$prefix"

# Fetch before touching anything, so an offline run leaves the prefix as it was.
if ! as_user "$git" -C "$prefix" -c init.defaultBranch=main init -q ||
  ! as_user "$git" -C "$prefix" remote add origin https://github.com/Homebrew/brew ||
  ! as_user "$git" -C "$prefix" fetch --quiet --force --tags origin ||
  ! as_user "$git" -C "$prefix" remote set-head origin --auto >/dev/null; then
  rm -rf "$prefix/.git"
  echo "homebrew-bootstrap: could not fetch Homebrew" >&2
  exit 1
fi

# nix-homebrew leftovers
rm -f "$prefix/.managed_by_nix_darwin"
rm -rf "$prefix/Library/.homebrew-is-managed-by-nix"
for link in "$prefix/bin/brew" "$prefix/Library/Homebrew"; do
  if [[ -L $link && $(readlink "$link") == /nix/store/* ]]; then rm "$link"; fi
done

as_user "$git" -C "$prefix" reset --quiet --hard origin/HEAD
as_user env HOMEBREW_GIT_PATH="$git" "$prefix/bin/brew" update --force --quiet ||
  echo "homebrew-bootstrap: brew update failed; run it later" >&2
