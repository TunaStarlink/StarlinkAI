# StarlinkAI

Home base for the home lab. Grok Bot is the main agent. Claude Code follows the same rules. This repo holds the tasks, the docs, and the plans. The code lives in the repos cloned beside it (`repos.txt`).

At the start of a session, read the report from `./session-start.sh` before anything else. Claude Code runs that script from its SessionStart hook. Grok Bot runs it itself.

Load the `nifi-and-ai` skill before any NiFi, MiNiFi, or EFM work. Read `skills/nifi-and-ai/SKILL.md`, then the reference file the task needs. If `SKILL.md` is missing, run `./sync-skill.sh`.

Before any work on PlanetHack, Twitch clips, or posting to X, read `docs/context.md`. The posting rules there are hard rules. PlanetHack-X waits for its own repo.

## How we operate

- **A task is a GitHub issue on this repo.** Its label carries its state: `status:todo` → `status:in-progress` → `status:review`. Starting one flips it to `status:in-progress`. Read the issue yourself; it is the spec.
- **Code goes in the repo it belongs to.** `cd ../<repo>`, follow that repo's own agent rules and README, and branch there as `issue-<n>-<slug>`. Notes, plans, and scratch for a task go in `work/issue-<n>/` here.
- **Commit and push only when Steven asks.** To finish a task, commit and push in every repo it touched, comment on the issue with what changed and how it was checked, and set `status:review`. Closing the issue is Steven's call.
- **Live state outranks docs.** Check the running cluster, the flow, or the endpoint before acting on what a doc says. Nothing live is restarted, redeployed, or deleted without Steven's explicit yes to that exact command.
- **A repo missing from the parent folder** means `./setup.sh` has not run. Run it.

## Spend the session where it pays

- **The main session does the thinking:** reading the task, the plan, the judgment calls, and the final review.
- **Hand off work that would dump files into the main context.** Use a fast helper for search, file sweeps, log reads, and mechanical edits. Use a capable helper for a scoped implementation or a test run with a clear done-condition. Use the strongest model available only for design or an adversarial review. Search directly when you already know the file.
- **Read narrow.** Grep, then read the lines you need. Independent calls go out together. A long wait runs in the background. Never re-read a file you just wrote.
- **Plan before a change that touches more than a few files.** Write the plan in `work/issue-<n>/` before editing. Before reporting done, run the tests and review the diff, or have a second agent try to refute the change. Fix what it finds before reporting done.

## Writing

- **A task is concise and complete.** What to do, where, and what done looks like, with the exact names, paths, and versions. No background essay.
- **The issue comment is where the detail goes.** The commands run, what they returned, the reasoning, and the dead ends belong there, and only there.
- **A `.md` file holds the facts someone needs next time,** not the story of how they were found. No work logs, and no restating what the code or git history already says.
- **Everything that ships reads like a person wrote it:** READMEs, docs, commit messages, and replies. Plain sentences, specific names and numbers, no filler and no hype.
- **A reply is the result, the next step, and what needs Steven,** in a few lines.
