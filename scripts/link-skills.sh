#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="$(cd "$(dirname "$0")/.." && pwd)/skills"
CLAUDE_CODE_DIR="$HOME/.claude/skills"

usage() {
  cat <<EOF
Usage: $(basename "$0") [options] [target_dir]

Symlink every skill in $SKILLS_DIR into one or more target directories.

Arguments:
  target_dir        Primary directory to link into (default: \$HOME/.agents/skills)

Options:
  -c, --claude-code Also symlink into Claude Code's global skills directory
                    ($CLAUDE_CODE_DIR)
  -h, --help        Show this help and exit
EOF
}

TARGET_DIR=""
LINK_CLAUDE_CODE=false

while [ $# -gt 0 ]; do
  case "$1" in
    -c|--claude-code)
      LINK_CLAUDE_CODE=true
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      break
      ;;
    -*)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
    *)
      if [ -n "$TARGET_DIR" ]; then
        echo "Unexpected extra argument: $1" >&2
        usage >&2
        exit 1
      fi
      TARGET_DIR="$1"
      ;;
  esac
  shift
done

TARGET_DIR="${TARGET_DIR:-$HOME/.agents/skills}"

# Collect the directories to link into, de-duplicated.
TARGETS=("$TARGET_DIR")
if [ "$LINK_CLAUDE_CODE" = true ] && [ "$CLAUDE_CODE_DIR" != "$TARGET_DIR" ]; then
  TARGETS+=("$CLAUDE_CODE_DIR")
fi

link_into() {
  local target_dir="$1"

  mkdir -p "$target_dir"

  # Remove stale symlinks that point back into this repo's skills dir.
  for item in "$target_dir"/*; do
    [ -L "$item" ] || continue
    local target
    target="$(readlink "$item")"
    case "$target" in
      "$SKILLS_DIR"/*)
        rm "$item"
        echo "Removed $(basename "$item") -> $target"
        ;;
    esac
  done

  # (Re)link each skill.
  for dir in "$SKILLS_DIR"/*/; do
    [ -f "$dir/SKILL.md" ] || continue
    local src name dest
    src="${dir%/}"
    name="$(basename "$src")"
    dest="$target_dir/$name"

    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
      echo "Skipping $name ($dest exists and is not a symlink)"
      continue
    fi

    ln -sfn "$src" "$dest"
    echo "Linked $name -> $src"
  done
}

for target in "${TARGETS[@]}"; do
  echo "== Linking into $target =="
  link_into "$target"
done
