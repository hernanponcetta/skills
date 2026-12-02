#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="$(cd "$(dirname "$0")/.." && pwd)/skills"
TARGET_DIR="${1:-$HOME/.agents/skills}"

mkdir -p "$TARGET_DIR"

for dir in "$SKILLS_DIR"/*/; do
  [ -f "$dir/SKILL.md" ] || continue
  src="${dir%/}"
  name="$(basename "$src")"
  dest="$TARGET_DIR/$name"

  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "Skipping $name ($dest exists and is not a symlink)"
    continue
  fi

  ln -sfn "$src" "$dest"
  echo "Linked $name -> $src"
done
