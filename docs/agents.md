# How agents use this repo

One rules file, [`AGENTS.md`](../AGENTS.md). Two agents. The scripts are plain shell, so a person can run them too.

## Grok Bot

Grok Bot is the primary agent. On the StarlinkAI device, clone this repo and run `./setup.sh` as the [README](../README.md) describes, then open this folder.

Grok has no session hook here. The first action of every session is `./session-start.sh`. Read the report, then read the GitHub issue for the task.

Before NiFi, MiNiFi, or EFM work, read `skills/nifi-and-ai/SKILL.md`. If that file is missing, run `./sync-skill.sh`. If `../NiFiandAi` is missing too, run `./setup.sh`.

Grok commits and pushes only when Steven asks. Grok does not restart, redeploy, or delete anything live unless Steven has said yes to that exact command.

## Claude Code

[`CLAUDE.md`](../CLAUDE.md) points at `AGENTS.md` and imports it. [`.claude/settings.json`](../.claude/settings.json) runs `./session-start.sh` on SessionStart. It sets `STARLINK_HOOK=claude`, and the script returns the same report as hook JSON so Claude injects it into the session.

`./sync-skill.sh` writes the skill to `skills/nifi-and-ai/` and symlinks `.claude/skills/nifi-and-ai` there, so Claude Code's skill loader finds `SKILL.md`. Both paths are gitignored. The source is the `../NiFiandAi` clone.

The shared scripts resolve their own directory. `CLAUDE_PROJECT_DIR` appears only in the hook command in `.claude/settings.json`, which is how Claude Code passes the project path.

## Either agent, or a person

`./setup.sh` and `./session-start.sh` are safe to re-run. Neither one commits, pushes, restarts, or deletes a live service. `./session-start.sh` fast-forwards only, and it leaves a repo with uncommitted changes unpulled.
