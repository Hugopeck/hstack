#!/usr/bin/env bash
# hstack setup — install or update, then symlink all skills into Claude Code
set -e

HSTACK_DIR="$HOME/.hstack"
SKILLS_DIR="$HOME/.claude/skills"

# Install or update
if [ -d "$HSTACK_DIR" ]; then
  echo "Updating hstack..."
  git -C "$HSTACK_DIR" pull --ff-only
else
  echo "Installing hstack..."
  git clone --depth 1 https://github.com/hugopeck/hstack.git "$HSTACK_DIR"
fi

# Symlink skills
mkdir -p "$SKILLS_DIR"

# Link each skill directory (contains SKILL.md)
for skill in "$HSTACK_DIR"/skills/*/SKILL.md; do
  dir="$(dirname "$skill")"
  name="$(basename "$dir")"
  ln -sfn "$dir" "$SKILLS_DIR/$name"
  echo "  linked $name"
done

# Link ETHOS.md
ln -sfn "$HSTACK_DIR/skills/ETHOS.md" "$SKILLS_DIR/ETHOS.md"
echo "  linked ETHOS.md"

# Clean stale symlinks pointing into ~/.hstack
for link in "$SKILLS_DIR"/*; do
  [ -L "$link" ] || continue
  target="$(readlink "$link")"
  case "$target" in "$HSTACK_DIR"*)
    [ -e "$link" ] || { echo "  removed stale $link"; rm "$link"; }
  ;; esac
done

echo "Done. Start a new Claude Code session to activate skills."
