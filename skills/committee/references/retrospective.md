# Release retrospective

## Before sharing reports

Use the requested window or the last three completed releases if the user left it open.
Pin tags, deployment dates and time zone. Explain proxies when release boundaries are
unclear. Give every auditor the same questions about architecture, quality, delivery
and agent coordination. Each covers all four areas.

In parallel, invite the existing project orchestrator to give a separate account if
accessible and authorized. Ask for original goals, changes of plan, repeated work,
surprises, decisions about blockers, missing context and attempted remedies. Ask which
claims come from records, recollection or interpretation. Keep this account separate
until cross-review. If unavailable, record the gap and work from primary sources.
Never invent testimony. If the orchestrator chairs, disclose the overlap and capture
its account before reading peer reports.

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

Ask the orchestrator to respond to specific evidence and explain constraints known at
the time. Let peers challenge that account. Distinguish causes of new defects, causes of
discovery and reasons a discovery delayed release. Link each conclusion to the timeline
and finding IDs. Show a representative chain from initial work to release delay.

Recommend at most five changes. For each, give the mechanism, supporting evidence, cost,
risk, cheaper alternative and a measurable test over the next one or two releases.
Prefer a small reversible experiment where confidence is low. Include a quality measure
such as escaped regressions alongside speed so deferring defects cannot look like a win.
Leave implementation and ticket creation to a separate human decision.
