---
name: orca-orchestrate
description: >-
  Delegate work to real agents running inside Orca — launched in Orca worktrees and terminals
  through the `orca` CLI, not the built-in Task/subagent tool. Use when the session runs inside Orca
  (TERM_PROGRAM=Orca) and the user asks to delegate, hand off, distribute, split, or orchestrate work
  across agents. Triggers: "поручи агентам", "распредели задачи", "делегируй", "оркеструй",
  "запусти агента", "hand off", "handoff", "give this to another agent", "delegate", "orchestrate",
  "run agents in parallel", "split across agents". Routes to Orca's version-matched orca-cli and
  orchestration skills and adds the practical launch, monitor, and lifecycle playbook on top.
---

# Orca orchestration playbook

When you run inside Orca (`TERM_PROGRAM=Orca` is set) and are asked to spread several tickets or
tasks across agents, you drive **real agents in Orca worktrees and terminals** through the `orca`
CLI, not the built-in Task/subagent tool.

Built-in subagents stay yours to use within a single task — a piece of research, a debugging pass, a
review, any sub-step — at your discretion. The distinction is what gets handed out: distributing
standalone tickets or tasks is Orca orchestration; a subagent assisting you inside one task is not.

This skill is the routing and gotchas layer. The full, version-matched command surface lives in the
binary, not here:

- `orca skills get orca-cli` — launching an agent in a worktree, driving its terminal, full handoffs.
- `orca skills get orchestration` — supervised workers: waiting on results, DAGs, ask/reply, release.

Read the one that fits before running commands. Do not guess `orca` flags from memory; they change
between releases.

## Resolve the CLI once

Below, `ORCA` is the executable you resolve. Inside an Orca terminal (`TERM_PROGRAM=Orca`), bare
`orca` is correct. On Linux **outside** an Orca terminal, use `orca-ide`: bare `orca` there is the
GNOME screen reader and starts speech on the user's machine. If `ORCA_CLI_COMMAND` is set, use its
value; in a dev checkout with `ORCA_DEV_REPO_ROOT`, use `orca-dev`.

Confirm the runtime before anything else:

```bash
ORCA status --json
```

## Parsing `orca --json` output (read this first)

Three traps make a successful call look like a failure. All three were observed on a real launch.

1. **The `orca.AppImage installed…` notice is intermittent.** It prints only when the AppImage
   re-extracts, so `tail -n +2` sometimes strips the real opening `{`. Strip the notice by content,
   not by position:

   ```bash
   ORCA worktree list --json | sed '/^orca\.AppImage/d' | jq .
   ```

2. **`terminal wait` reports under `.result.wait.satisfied`**, not `.result.satisfied`. A wrong path
   returns `null`, which reads as "not ready" even when the TUI is ready. A timed-out wait still
   prints a normal result, so read the leaf, not the fact that something printed.

3. **`terminal read` returns the screen under `.result.terminal.tail`** (an array of lines), not
   `.content` or `.text`. Cursor fields (`latestCursor`, `nextCursor`, `oldestCursor`, `limited`)
   sit next to it for paging long output.

## Pick the mode

| The user wants | Mode | Skill |
|---|---|---|
| Fire and forget: "hand this off", "give it to another agent", "start an agent on X" | Handoff | `orca-cli` |
| Results back: "delegate and report", "orchestrate", "split across agents and collect", supervise, track completion, coordinate a DAG | Supervised | `orchestration` |

Model or effort choice alone does not make a handoff supervised. When unsure which mode, ask.

## Handoff (fire and forget)

Launch an agent in the first terminal of a new worktree and deliver the brief in one call. The
built-in launcher puts the agent in the first terminal with no extra fallback shell:

```bash
ORCA worktree create --name <task-name> --no-parent --agent codex \
  --prompt "<self-contained task brief>" --json | sed '/^orca\.AppImage/d' > create.json
```

- `--agent` accepts installed TUI agents: `codex`, `claude`, and others in the account list.
- `--no-parent` and no `--base-branch` for independent top-level work; put current-branch context in
  the prompt instead of stacking on it.
- The result's `worktree.id` is the full `<repoId>::<worktreePath>` address — copy it whole, a bare
  repo id is not a worktree id.
- The agent handle is `startupTerminal.handle`, which equals `agentTerminalHandle`. Address the
  agent through that one handle. `--agent` already owns the first terminal, so never `terminal
  create` the same agent again.

A handoff is done once you have reported the worktree id and agent handle. Do not wait for the
receiving agent to finish, and do not create any orchestration Run, Task, or Dispatch for it.

## Monitor a launched agent

`--prompt` on create already delivers the brief. When you launch without a prompt, or need to send
follow-up input, wait for the TUI to be ready first — a prompt typed into a starting TUI is lost:

```bash
ORCA terminal wait --terminal <handle> --for tui-idle --timeout-ms 120000 --json \
  | sed '/^orca\.AppImage/d' | jq -r '.result.wait.satisfied'
```

Send only when that prints `true`. On `false`, retry the wait once with a larger `--timeout-ms`;
if still false, report the launch as not started rather than sending blind.

```bash
ORCA terminal send --terminal <handle> --text "<follow-up>" --enter --json
ORCA terminal read --terminal <handle> --json \
  | sed '/^orca\.AppImage/d' | jq -r '.result.terminal.tail[]'
```

`terminal send` returns `accepted: true` on input acceptance, which is not proof the agent started a
turn; pass `--wait-submit <seconds>` when you need submission proof, and never resend on silence.

## Supervised orchestration

When the user wants results tracked, use the supervised loop instead of raw terminal commands. Read
`orca skills get orchestration` for the full contract; the shape is: bind one Run, start the whole
independent wave, then wait on settlements.

```bash
ORCA orchestration run-create --objective "<objective>" --json
ORCA orchestration worker-start --spec "<self-contained task spec>" --worktree current --agent codex --json
ORCA orchestration check --wait --types "worker_done,escalation,question" --timeout-ms 900000 --json
```

`worker-start --spec` creates the Task and its attempt in one call. Every task spec must be
self-contained: target, concrete change, constraints and do-not-touch boundaries, ownership, and the
observable acceptance that proves completion. A timeout or empty wait is a checkpoint, not a
failure — keep waiting; only positive proof settles or stops a worker. After a worker reports done,
reuse, retain, or release its terminal explicitly; do not leave settled terminals dangling.

## Lifecycle and cleanup

- A worktree id is `<repoId>::<worktreePath>`; use it whole in `worktree show`, `worktree set`,
  `worktree rm`.
- `ORCA worktree ps --json` is the fleet overview; terminal counts can lag a fresh launch by a
  moment.
- To retire a handoff worktree once its work is merged or abandoned:
  `ORCA worktree rm --worktree "id:<repoId>::<worktreePath>" --force --json` — this also removes its
  branch. Confirm the work is captured first; `--force` discards an unmerged worktree.
- To pause a fleet that should resume later, use Orca workspace Sleep, not terminal close.
