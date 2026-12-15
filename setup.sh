#!/usr/bin/env bash
# One-time setup. Safe to re-run: it never touches a repo that is already
# cloned or a label that already exists.
#   1. clone every repo in repos.txt into the parent folder
#   2. install the nifi-and-ai skill from ../NiFiandAi into skills/
#   3. create the status:* labels on this repo's GitHub issues
# Usage: ./setup.sh
set -u
here="$(cd "$(dirname "$0")" && pwd)"
parent="$(dirname "$here")"
cd "$here" || exit 1

echo "== repos -> $parent"
while read -r name url; do
  [ -n "$name" ] || continue
  if [ -z "$url" ]; then
    echo "  skip   $name (no url)"
    continue
  fi
  if [ -d "$parent/$name/.git" ]; then
    echo "  have   $name"
  elif git clone -q "$url" "$parent/$name"; then
    echo "  cloned $name"
  else
    echo "  FAILED $name ($url)"
  fi
done < <(grep -vE '^[[:space:]]*(#|$)' repos.txt || true)

echo "== skill"
if bash "$here/sync-skill.sh"; then
  echo "  nifi-and-ai -> skills/nifi-and-ai"
fi

echo "== labels"
if command -v gh >/dev/null 2>&1 && gh repo view >/dev/null 2>&1; then
  while IFS='|' read -r n c d; do
    if gh label create "$n" --color "$c" --description "$d" >/dev/null 2>&1; then
      echo "  made   $n"
    else
      echo "  have   $n"
    fi
  done <<'EOF'
status:todo|ededed|Filed, not picked up
status:in-progress|fbca04|A session is working it
status:review|0e8a16|Done, waiting on the owner
EOF
else
  echo "  skipped: gh is missing, not logged in, or origin is not on GitHub"
fi

echo "== done. Read AGENTS.md, then run ./session-start.sh"
