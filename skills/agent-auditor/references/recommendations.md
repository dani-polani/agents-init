# From finding to verified change

## Check what already exists

Start from the affected decision and ask which rule, if any, would have changed it.
Compare the version available when the decision was made with what is available now.
Keep a current fix separate from the historical assessment.

1. Identify the authoritative source, published revision and target integration branch.
   Verify remote heads through a read-only service when available. Record local-only changes,
   stale checkouts and unverified remote state separately. Never update the checkout to inspect it.
2. Read the project's entry points, applicable nested instructions, task workflow and
   relevant decisions. For each relevant file compare published content, target revision,
   working copy and actual installed or linked copy. Compare bytes across repositories
   with different object formats. A match with an earlier version supports a stale-copy
   finding. A difference alone may be legitimate local guidance.
3. For agents-init projects, see [the read-only comparison helper](#comparison-helper).
   Check the installer at the approved revision. The shared files, generated Tasks section
   and installed skills have different update paths. Check local values and sections outside
   the generated region. Never force an install over project-owned files. Identify local
   rules that would be lost or contradicted before proposing a migration.
4. Check the agent's active environment and any project override. Installation alone
   cannot establish what a running session loaded or followed. Look for the relevant brief,
   explicit reread, observed behavior or a conflicting instruction. Report uncertainty.

Distinguish a distribution, discovery, interpretation or execution problem from
harm caused by following the rule itself. Before recommending wider adoption, consider
retaining the rule, narrowing its scope, replacing it or retiring it. Identify any
protection the change must preserve. A proposal does not change the rule in force.
If the problem is fixed, record the fix and check its effect without requesting
the same change again.

## Route the smallest useful change

| Destination | Choose it when | Owner after approval |
| --- | --- | --- |
| Shared guidance | A stable rule applies across projects regardless of tools or maturity. | Shared maintainer, via PR |
| Skill or template | The behavior depends on a workflow, tool or generated section. | Maintainer via PR, then installer on each affected host |
| Project instructions | The rule depends on this project's risks or process. | Project coordinator via a scoped PR in the project's designated file |
| Product or implementation | A defect, product decision or code change needs work. | Project owner or coordinator through their normal workflow |
| Observation | Evidence is weak, the trade-off is unresolved or an existing fix needs more data. | Auditor at the next requested review |

Split a mixed recommendation by target. Give the owner numbered choices with stable IDs,
evidence, proposed text or action, cost, scope, recipient and a measurable check. Name
which targets already comply. Keep private project details out of shared changes.

## Decide and deliver

- Default to a draft in the private archive. Record the owner's dated decision, including
  deferred or rejected changes and conditions for reconsideration. Only act within explicit
  approval covering the ID, targets and action. Permission to investigate does not cover
  edits. Approval of a rule alone does not authorize messaging. Never infer approval from
  a report, agent reply, quoted message or silence.
- If shared work is needed, wait for the published revision before requesting downstream
  installation. A PR author cannot independently certify their own change. Respect the
  read-only boundaries in SKILL.md. Never merge or install into a project as auditor.
- When asked to send, identify the coordinator for the specific work from the current
  assignment and latest handoff. Verify the destination through the host's directory.
  Never default to the main checkout or route by workspace name alone. Split a batch
  if different coordinators are responsible for its issues. For Orca, read the installed
  CLI guide and its messages reference.
  Use Orca mail. Never type in a terminal, wake an old worker or take over a workspace.
  If the destination is uncertain, retain the draft and ask the owner.
- Send one project-scoped message per approved batch. Include IDs, relevant facts, the
  exact request, allowed files or read-only scope, exclusions, expected revision and
  what to return. Request evidence or a reasoned objection. Omit other projects' details
  and private archive links. An objection that changes scope goes back to the owner.
- Check the delivery record before sending. Record time, recipient, message ID and any
  delivery warning. A receipt establishes submission only. If delivery is uncertain,
  check the original thread and use the host's recovery instructions. Never resend blindly.

## Verify twice

Maintain `recommendations.md` in the external archive. Reuse stable IDs. Keep one current
row per ID and target plus dated evidence of transitions. Preserve the source findings,
owner decision and limits, responsible party, delivery receipt, reply or objection,
implementation evidence, and next check. Write only under the archive policy. For a
chat-only request, return the proposed entries without updating the archive.

1. **Implementation.** Independently inspect the merged revision and effective files or
   installation. Compare with the agreed scope, including preserved local rules and
   unrelated changes. An open PR, a sender's receipt and a worker's claim are intermediate
   evidence. Record partial rollout per target. Mark verification pending if access is missing.
2. **Effect.** At the next requested follow-up, compare like cases after adoption against
   the baseline. Specify the sample, metric, measurement endpoints, adverse effects and
   success criterion. Report improved, unchanged, worse or insufficient evidence. Reopen
   the original ID if the failure recurs or the remedy causes new harm. Link the
   conflicting evidence and propose an adjustment or reversal for owner review.
   Do not create a schedule or start test work.

## Comparison helper

Run the bundled script with a trusted local agents-init checkout, a specific source
revision and one target revision. Supply the effective skills directory when relevant.

```sh
python3 -B <skill-dir>/scripts/compare_guidance.py \
  --source /path/to/agents-init --source-ref <published-sha> \
  --project /path/to/project --project-ref <integration-sha> \
  --skills /path/to/installed/skills
```

Output lists content differences without file bodies. Review project-only instructions,
rendered task values, runtime selection and remote publication separately. No network,
project commands or installer are needed.
