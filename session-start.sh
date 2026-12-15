#!/usr/bin/env bash
# Preload a session with where things stand.
#   - pull StarlinkAI and every repo in repos.txt (fast-forward only)
#   - refresh the nifi-and-ai skill from ../NiFiandAi
#   - list the open tasks (GitHub issues) and their status labels
# Fails open: a missing tool, no network, or a diverged repo never blocks the session.
# Plain text on stdout. Claude Code sets STARLINK_HOOK=claude and gets hook JSON.
set -u
here="$(cd "$(dirname "$0")" && pwd)"
parent="$(dirname "$here")"
cd "$here" 2>/dev/null || exit 0
out=""

if pull_err="$(git pull --ff-only -q 2>&1)"; then
  pull="up to date"
else
  pull="pull failed: $(printf '%s' "$pull_err" | head -n 1)"
fi
branch="$(git branch --show-current 2>/dev/null || true)"
out+="== StarlinkAI (${branch:-detached}): $pull"$'\n'
out+="== repos in $parent"$'\n'

while read -r name url; do
  [ -n "$name" ] || continue
  if [ -z "$url" ]; then
    out+="  $name: no url in repos.txt"$'\n'
    continue
  fi
  d="$parent/$name"
  if [ ! -d "$d/.git" ]; then
    out+="  $name: not cloned (run ./setup.sh)"$'\n'
    continue
  fi
  br="$(git -C "$d" branch --show-current 2>/dev/null || true)"
  if [ -n "$(git -C "$d" status --porcelain 2>/dev/null || true)" ]; then
    out+="  $name (${br:-detached}): uncommitted changes, not pulled"$'\n'
  elif git -C "$d" pull --ff-only -q >/dev/null 2>&1; then
    out+="  $name (${br:-detached}): up to date"$'\n'
  else
    out+="  $name (${br:-detached}): pull failed (diverged, no upstream, or offline)"$'\n'
  fi
done < <(grep -vE '^[[:space:]]*(#|$)' repos.txt || true)

if bash "$here/sync-skill.sh" >/dev/null 2>&1; then
  out+="== skill: nifi-and-ai refreshed from ../NiFiandAi"$'\n'
else
  out+="== skill: nifi-and-ai missing (run ./setup.sh)"$'\n'
fi

if command -v gh >/dev/null 2>&1; then
  if tasks="$(gh issue list --state open --limit 50 \
    --json number,title,labels \
    --template '{{range .}}  #{{.number}} {{.title}} [{{range .labels}}{{.name}} {{end}}]{{"\n"}}{{end}}' 2>&1)"; then
    out+="== open tasks"$'\n'"${tasks:-  none}"$'\n'
  else
    err="$(printf '%s' "$tasks" | head -n 1)"
    out+="== open tasks: gh failed: ${err:-unknown}"$'\n'
  fi
else
  out+="== open tasks: gh is not on PATH"$'\n'
fi

hook="${STARLINK_HOOK:-}"
if [ "$hook" = "claude" ] && command -v jq >/dev/null 2>&1; then
  jq -nc --arg c "$out" '{systemMessage:$c, hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:$c}}'
else
  printf '%s' "$out"
fi
exit 0
