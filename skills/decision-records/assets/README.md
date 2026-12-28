# Decisions

Records of decisions that limit future work, can't be read from the code, and turned down an
alternative that looks attractive. Each says why, what was rejected, and when to revisit. Tasks don't
get records: their reasons are in their issues and pull requests.

## Rules

- The code is the truth about what the product does. A record is about why, and about what was
  turned down. Where a record and the code disagree, the code wins: say so in your report instead of
  following the record.
- Old records aren't edited. A new record replaces an old one or amends part of it, and the old
  record's status becomes `replaced by NNNN` or `amended by NNNN`. Typos and broken links may be
  fixed.
- `accepted` means the owner decided. A record an agent drafts stays `proposed` until the owner
  agrees.
- Where a decision can be checked by a lint rule or a test, that check enforces it, and the record
  names the check under "Enforced by".
- What a piece of code does, and why, goes in a comment where the code does it, not here.
- Before proposing a rejected alternative, bring new evidence and ask the owner.

## Template

```markdown
# NNNN. The decision, as a statement

- Status: accepted YYYY-MM-DD (or: proposed; replaced by NNNN; amended by NNNN)
- Issues: …
- Enforced by: the check (or: nothing)

## Context
## Decision
## Consequences
## Rejected
## Revisit when
```

## Records

| No. | Decision | Status |
| --- | --- | --- |
