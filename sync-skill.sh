#!/usr/bin/env bash
# Copy the nifi-and-ai skill from the ../NiFiandAi clone into skills/nifi-and-ai.
# The copy is gitignored. The clone is the source, so pulling NiFiandAi and
# re-running this is the whole update. A symlink at .claude/skills/nifi-and-ai
# lets Claude Code's skill loader see the same files.
set -u
here="$(cd "$(dirname "$0")" && pwd)"
src="$(dirname "$here")/NiFiandAi"
dst="$here/skills/nifi-and-ai"
if [ ! -f "$src/SKILL.md" ]; then
  echo "  no skill: $src/SKILL.md is missing (run ./setup.sh)" >&2
  exit 1
fi
rm -rf "$dst"
mkdir -p "$dst"
for p in SKILL.md references scripts; do
  if [ -e "$src/$p" ]; then
    cp -R "$src/$p" "$dst/"
  fi
done
mkdir -p "$here/.claude/skills"
ln -sfn ../../skills/nifi-and-ai "$here/.claude/skills/nifi-and-ai"
exit 0
