---
name: orca-orchestrate
description: >-
  Delegate work to real agents running inside Orca — launched in Orca worktrees and terminals
  through the `orca` CLI, not the built-in Task/subagent tool. Use when the session runs inside Orca
  (TERM_PROGRAM=Orca) and the user asks to delegate, hand off, distribute, split, or orchestrate work
  across agents. Triggers: "поручи агентам", "распредели задачи", "делегируй", "оркеструй",
  "запусти агента", "hand off", "handoff", "give this to another agent", "delegate", "orchestrate",
  "run agents in parallel", "split across agents". Routes to Orca's version-matched orca-cli and
  orchestration skills and adds the coordinator's playbook on top: briefs, roles, review and cleanup.
---

# Orca orchestration playbook

When you run inside Orca (`TERM_PROGRAM=Orca` is set) and are asked to spread several tickets or
tasks across agents, you drive **real agents in Orca worktrees and terminals** through the `orca`
CLI, not the built-in Task/subagent tool.

Built-in subagents stay yours to use within a single task — a piece of research, a debugging pass, a
review, any sub-step — at your discretion. The distinction is what gets handed out: distributing
standalone tickets or tasks is Orca orchestration; a subagent assisting you inside one task is not.

This skill is the routing layer and the coordinator's playbook. The command surface lives in the
binary, matched to its version, not here:

- `orca skills get orca-cli` — launching an agent in a worktree, driving its terminal, full handoffs.
- `orca skills get orchestration` — supervised workers: starting them, being woken by their reports,
  follow-ups, DAGs, ask/reply, release.

Read the one that fits before running commands. Do not guess `orca` flags from memory; they change
between releases.

## Resolve the CLI once

Below, `ORCA` is the executable you resolve, in this order: the value of `ORCA_CLI_COMMAND` when it
is set; `orca-dev` in a dev checkout with `ORCA_DEV_REPO_ROOT`; `orca-ide` on Linux **outside** an
Orca terminal, where bare `orca` is the GNOME screen reader and starts speech on the user's machine;
otherwise `orca`.

## Parsing `orca --json` output

The `orca.AppImage installed…` notice is intermittent. It prints only when the AppImage re-extracts,
so `tail -n +2` sometimes strips the real opening `{`. Strip the notice by content, not by position:

```bash
ORCA worktree list --json | sed '/^orca\.AppImage/d' | jq .
```

## Pick the mode

| The user wants | Mode | Guide |
|---|---|---|
| Fire and forget: "hand this off", "give it to another agent", "start an agent on X" | Handoff | `orca-cli` |
| Results back: "delegate and report", "orchestrate", "split across agents and collect", supervise, track completion, coordinate a DAG | Supervised | `orchestration` |

Model or effort choice alone does not make a handoff supervised. When unsure which mode, ask.

A handoff is done once the brief is delivered and you have reported the worktree id and the agent's
handle. Do not wait for the other agent, and do not create an orchestration Run, Task or Dispatch
for it.

In supervised mode, start the independent workers together, then end your turn: Orca wakes you when
a worker reports, asks or stops. Never poll or run a watch loop (`check --wait` included); it takes
the mail Orca would wake you with. Steer a worker with `orchestration send` and read its output with
`orchestration worker-read`, not through its terminal. A finished worker takes follow-up work through
`send`; start a second worker only for independent or parallel work, or a blind review.

## Briefs

A brief is short because the repository carries the rest: it links `AGENTS.md`, `PROJECT.md` and
the docs that matter instead of retyping them. A rule you find yourself repeating in every brief
belongs in `PROJECT.md`, where every agent reads it.

A brief names, in a few lines each:

- **Mode.** Implementation, research only, review or design. Research and review briefs forbid
  edits.
- **Base.** The commit the worktree must contain: "verify `<sha>` is an ancestor before editing,
  otherwise ask".
- **Reading.** `AGENTS.md`, `PROJECT.md` and the product docs and decision records this task touches.
- **Outcome.** What the user will see or be able to do, and the decisions already agreed. Leave the
  implementation to the worker. A constraint known up front goes in with how it will be measured
  ("a write that runs every second re-reads nothing; count the route renders").
- **Ownership.** The files or packages the worker may change. With parallel workers, the shared
  contract between them (API shapes, routes, names) and what each of the others owns.
- **Boundaries.** What the worker must not touch: pushes, deploys, production data, secrets, other
  repositories, running previews, further agents. For Linear work, name the coordinator
  receiving the report and make the worker's read-only role explicit.
- **Checks.** The targeted checks to run, the way `PROJECT.md` says. The coordinator runs the full
  suite after integration.
- **Questions.** Ask the coordinator before omitting, disabling, simulating or substituting anything
  the outcome needs.
- **Report.** Commit SHAs, changed files, the checks actually run and their results, assumptions,
  gaps and blockers.

A round sent back on a suspicion starts with a short, timeboxed reproduction and fixes only what
reproduced.

## Roles

- The coordinator plans with the owner, writes briefs, reviews code and architecture, integrates and
  verifies the delivery. Small quick fixes are fine to do yourself.
- Every new task gets a fresh worker. Return to a worker only for corrections on its own task.
- Only the coordinator responsible for the specific issue writes to Linear, including
  In Progress, comments and follow-ups. Identify them by who accepts the result and
  reports it to the user. Workspace names and the repository hierarchy can be misleading.
  A solo agent handling the entire task fills this role. Delegating implementation
  leaves responsibility with the coordinator. On a handoff, agree who takes over.
- Workers report results, checks, gaps and proposed follow-ups to that coordinator.
  After verification and integration where applicable, consolidate their reports into
  one completion comment per issue per review round. Confirm publication before moving
  to In Review. Count writes made by your automation to avoid duplicates.
- The coordinator also handles pushes to shared branches, merges, deploys, production
  data, other external services and worktree cleanup within the user's authorization.
- Visual design gets its own round: a design-only agent builds an interactive prototype with every
  state of each new element, a different agent (another model when possible) reviews the user
  journeys, the owner approves, and a third worker implements it.
- An independent review gets only the entry point, test access and boundaries: no sources, specs
  or earlier reports. Before the owner tests a working product, give it to a fresh agent this way
  for a first-use review.

## Review and reporting

- Before landing a worker's branch, read how it solved the problem, not only whether checks pass.
  Send it back when it chose a workaround with a running cost (a per-request proxy, an extra read on
  every view, a global override) and ask for the cause to be fixed.
- Report to the owner completed stages, decisions they need to make and failures. Don't relay every
  worker update.
- At the end of a stage, write a handoff note to a file: what is deployed, what runs where (previews
  and their ports), open decisions, what may be removed. After a context compaction, read it together
  with `AGENTS.md` and `PROJECT.md`.

## Lifecycle and cleanup

- A worktree id is `<repoId>::<worktreePath>`; use it whole in `worktree show`, `worktree set`,
  `worktree rm`. `ORCA worktree ps --json` is the fleet overview.
- Release settled workers once their results are reviewed and saved. Check for finished workspaces at
  every handoff, without waiting for the owner to ask.
- Remove a worker's worktree only after confirming its commits are in the remote integration branch
  and it holds no unsaved work. Skip a worktree with an active session or unclear ownership.
- `ORCA worktree rm --worktree "id:<repoId>::<worktreePath>" --json` keeps the branch; it deletes a
  merged branch only with `--delete-branch`. Add `--force` only when the owner agrees to lose
  uncommitted work: it discards that work and continues even when Orca can't prove the worktree's
  sessions stopped.
- To pause a fleet that should resume later, use Orca workspace Sleep, not terminal close.
