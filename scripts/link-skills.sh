#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="$(cd "$(dirname "$0")/.." && pwd)/skills"
TARGET_DIR="${1:-$HOME/.agents/skills}"

mkdir -p "$TARGET_DIR"

for item in "$TARGET_DIR"/*; do
  [ -L "$item" ] || continue
  target="$(readlink "$item")"
  case "$target" in
    "$SKILLS_DIR"/*)
      rm "$item"
      echo "Removed $(basename "$item") -> $target"
      ;;
  esac
done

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
