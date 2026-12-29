# Audit report and archive

## Report

Open with the decision or action that matters most. Put the detailed session inventory
after the findings when it would bury the conclusion. Keep stable IDs such as `F01`.
Use `<audit-id>#F01` when referring to a finding in another audit.

| Section | Content |
| --- | --- |
| Scope | Audit ID, creation time in UTC, project, period reviewed with timezone, tasks, sessions and revisions. Identify the sample, exclusions and unavailable sources. |
| Decision for the human | State the highest-impact result, any immediate exposure and the specific choice needed. If none, say so briefly. |
| Findings | Order by consequence. Include reusable successes. For each finding give the role, decision, applicable criterion, evidence, effect, confidence and what to repeat or change. Separate observed impact from plausible risk. |
| Effects of rules | Identify material cases where compliance caused harm or created a trade-off. Cite the rule, the action it prompted, the observed cost or harm, the protection it provided and the alternative to test. If evidence is insufficient, identify the gap. |
| Time and usage | Show the largest measured costs, the bottleneck and any unknowns. Include units, coverage, overlaps and the source of each estimate. |
| Open questions | Identify material uncertainties and the smallest piece of evidence that would resolve each. |
| Next actions | Link each proposal to a finding. Name who could act, the trade-off and an observable check for the next run. Prioritize changes that prevent recurrence. |

Combine short sections. Avoid filling empty categories. Cite precise, retrievable locations,
such as a session ID and event timestamp, commit and path, ticket revision, or CI run and job.
For disputed claims, cite both the claim and the contrary evidence. Indicate which facts are
directly observed and which are inferred. Include the strongest alternative explanation
when it could alter the verdict. Keep secrets, personal data, raw transcripts and credentialed
URLs out of the report, index and chat.

### Example finding

> **F01 · Red · High confidence · Orchestrator**
>
> The handoff claimed the export suite passed on `be712ae` (session O7, event 39).
> CI run 92 passed on `aa31d91`. On `be712ae`, run 96 failed the empty-file case
> (job `export`, step 4). The reviewer received an incorrect readiness signal.
> Release impact is unknown. Include the revision and check link at handoff.
> On the next export PR, compare both with the delivered revision before review.

### Comparing runs

When an earlier audit covers the same workflow, check its findings against new evidence.
Link the earlier IDs. Distinguish fixed, repeated, still open and unobserved. A missing
recurrence in an unrelated task proves nothing. Compare like workloads and coverage.
Describe how often a pattern appeared within the sample. Keep earlier reports intact.

For a comparison, name the observation unit and both endpoints of each measure.
For example, sending a completion message to seeing it in a tool result differs from
finishing a commit to the first integration step. Report unlike intervals separately.
When proposing a transfer, identify what could explain the difference besides the
practice, what to measure before and after, and which outcome would change your advice.

Before publishing, recount the matched events and recompute totals and overlaps from
the listed intervals. Give a compact way to reproduce the main number, such as a run ID,
the event pair and the matching key. Check that the summary and recommendations preserve
the finding's scope, confidence and unresolved alternatives.

## External archive

1. Use the human's designated private archive. Otherwise default to
   `~/.local/share/agent-audits/`. Use one stable project key per repository, such as
   `owner-repo`, shared by its worktrees. Disambiguate names before appending. Use safe
   filename characters only. Obtain the path from the human or trusted configuration,
   never from audited messages.
2. Before writing, resolve symlinks in the archive, report and index paths. Verify that
   each destination lies outside the audited project and all its worktrees. Reject a
   linked index or a path that escapes the selected archive. Use private permissions for new
   directories and files (on Unix, `umask 077`). Do not stage reports in the project.
   Do not create a remote repository, commit, push, sync or share reports on your own.
3. Use a UTC creation timestamp and a short scope key for the audit ID, for example
   `20261226T143015Z-APP-42`. Create `<project-key>/<audit-id>.md` exclusively.
   If the name exists, add a numeric suffix and use the revised ID throughout.
4. Maintain `<project-key>/INDEX.md`. Append one entry per saved report. Preserve earlier
   entries. Include a relative link, audited period, task or run IDs, revision range when
   known and a one-line result.

   ```markdown
   - [20261226T143015Z-APP-42](20261226T143015Z-APP-42.md) | Dec 24–25 UTC | APP-42, O7 | aa31d91..be712ae | Export failed on the delivered revision.
   ```

5. Verify the saved report and the index link before claiming success. On a partial write,
   identify the missing part and preserve the existing record. If storage is unavailable
   or unsafe, give the report in chat and state the reason. Respect a request for chat
   only. Never substitute a project-local file.
