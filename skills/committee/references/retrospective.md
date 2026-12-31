# Release retrospective

## Before sharing reports

Use the requested window or the last three completed releases if the user left it open.
Pin tags, deployment dates and time zone. Explain proxies when release boundaries are
unclear. Give every auditor the same questions about architecture, quality, delivery
and agent coordination. Each covers all four areas.

Include relevant historical session records and project memory in the evidence inventory.
Review them independently even when a fork is available. Record gaps and avoid exposing
unrelated conversations or credentials.

## Include the project orchestrator as a researcher

Try to fork the identified project session before round one. Use a snapshot from before
the chair shared any findings. Record the cutoff and any known exposure to the discussion.
If the working orchestrator is itself the chair, delegate this research only to a clean
pre-discussion fork. Never count the fork among the independent external models.

Use Orca for supervision and the installed harness for session branching. Check local
help for the installed version. Use an exact source session ID and a separate terminal.
Never guess from the latest session, send input to the live terminal, resume the original
to fork it later, or copy/edit session storage. Start without an investigation prompt.

- [Claude Code](https://code.claude.com/docs/en/cli-reference) supports
  `claude --resume "$SOURCE_ID" --fork-session`. Launch from the dedicated audit worktree.
  The flag gives a new session ID. [Cross-worktree resume](https://code.claude.com/docs/en/sessions)
  can select the source checkout. Verify the actual root before proceeding.
- [Codex](https://developers.openai.com/codex/cli/reference/) supports local
  `codex fork "$SOURCE_ID" --worktree` where available. Let Codex provision the worktree
  in this case. For an existing dedicated Orca worktree, run `codex fork "$SOURCE_ID"`
  there and choose the current directory if prompted.
- [Antigravity](https://antigravity.google/docs/projects/?app=cli) documents
  `/fork <project_id>` inside an active conversation. Do not issue it to the working
  session. Skip unless the installed harness offers a separate isolated launch.

Before assigning research, verify the new ID differs from the source and belongs to
its fork. Check the actual root with `git rev-parse --show-toplevel`, the pinned commit
with `git rev-parse HEAD` and the dedicated checkout with `git worktree list --porcelain`.
Use read-only probes for Git history and a known in-scope Linear issue when Linear is
used. Check provider access in the fork itself. Do not assume a worktree isolates shared
memory, hooks or integrations. Disable automatic writes and inherited tasks for the fork
only. If these could affect the original on startup, skip the launch. If isolation,
identity or revision cannot be verified, skip the fork. Record missing access or an
omitted fork and continue with the independent researchers.

Give the verified fork the same full brief and evidence access as peers. Add this request:

> Investigate the whole question and propose your own hypotheses before seeing other
> reports. Also examine your decisions, recurring friction, surprises, changes of plan,
> blocker criteria and attempted remedies. What would you do differently? Distinguish
> documented events, recollection and retrospective interpretation. Do not resume
> operational duties, manage workers or write to shared memory.

Keep its report separate until cross-review. Include the fork throughout discussion,
follow-up research, proposals and final review. Address questions only to the fork.
If absent, use available records and mark unanswered questions. Never invent testimony.

## Reconstruct the work

- Compare the original plan with what shipped. Use dated issue history, PRs, commits,
  decisions, CI results and permitted session records. A current milestone alone cannot
  establish initial scope. Cite each transition and mark missing baselines unknown.
- Trace added work back to its parent task or discovery event. Record when it surfaced,
  what prompted it, who made it a blocker and why. Distinguish a newly introduced
  regression, a pre-existing defect, a missing requirement, a discovered prerequisite,
  scope expansion, optional improvement, rework and a ticket split. Keep uncertain cases
  explicit. A bug discovered during a fix may predate the fix.
- Per release, show planned, added, removed and shipped scope, elapsed time, reopens,
  review iterations, waits and time after feature completion where supported. Separate
  counts from effort and elapsed time. Avoid double-counting concurrent work. State
  denominators and coverage. Trace delays on the critical path before attributing slippage.
- Check recurring change clusters, implicit invariants, coverage gaps, late integration,
  conflicting agent decisions, context loss, review churn and scope admission rules.
  Look for counterexamples such as a similar change that shipped quickly.

## Discussion and outcome

Ask the fork, when present, to respond to specific evidence and explain constraints known at
the time. Let peers challenge that account. Distinguish causes of new defects, causes of
discovery and reasons a discovery delayed release. Link each conclusion to the timeline
and finding IDs. Show a representative chain from initial work to release delay.

Recommend at most five changes. For each, give the mechanism, supporting evidence, cost,
risk, cheaper alternative and a measurable test over the next one or two releases.
Prefer a small reversible experiment where confidence is low. Include a quality measure
such as escaped regressions alongside speed so deferring defects cannot look like a win.
Leave implementation and ticket creation to a separate human decision.
