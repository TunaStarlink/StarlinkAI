# StarlinkAI

Home base for running agents across Steven's home lab. Grok Bot is the main agent. Claude Code uses the same rules. A session starts with the sibling repos pulled, the open tasks listed, and the `nifi-and-ai` skill synced. The rules are in [`AGENTS.md`](AGENTS.md).

This repo holds the tasks, the docs, and the plans. Code goes in the repo that owns it, cloned beside this one:

```text
GitHub/
├── StarlinkAI/                      this repo
├── PlanetHack/                      tuna-starlink-app, renamed
├── streamers-do/                    Twitch chat processors (private)
├── ClouderaStreamingOperators/
├── NiFiandAi/                       the nifi-and-ai skill
├── NiFi2-Processor-Playground/
├── MiNiFi-C-Object-Detection/
├── MiNiFi-Kubernetes-Playground/
└── EdgeFlowManager/                 The Complete Guide to Edge Flow Management
```

## Clone it for Grok

On the StarlinkAI device (the source of record), Grok clones this repo and works from it. Needs `git` and `gh`, logged in as someone who can read the private siblings. `jq` is only used by the Claude Code session hook.

```bash
cd ~/GitHub
git clone https://github.com/TunaStarlink/StarlinkAI.git
cd StarlinkAI
./setup.sh
```

Open this folder in Grok. Grok reads `AGENTS.md`. The first thing it does each session is:

```bash
./session-start.sh
```

That pulls this repo and every sibling, refreshes the skill from `../NiFiandAi`, and prints the open issues. Read that report before doing anything else.

Add a task with `gh issue create --label status:todo` and point a session at it by number. Edit `repos.txt` to change what gets cloned.

Code for a task goes in the sibling that owns it, on a branch named `issue-<n>-<slug>`. Notes stay here in `work/issue-<n>/`. Commit or push only when Steven asks. Nothing live is restarted, redeployed, or deleted unless Steven has said yes to that exact command.

How each agent uses the repo is in [`docs/agents.md`](docs/agents.md). The stream, the lab, and the PlanetHack-X rules are in [`docs/context.md`](docs/context.md).

## Separate from this repo

PlanetHack-X gets its own repo, created later. `streamers-app` and `x-loops` stay disabled, and `repos.txt` leaves them out.
