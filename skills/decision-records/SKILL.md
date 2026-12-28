---
name: decision-records
description: Write and keep decision records in a repository's docs/decisions/. Use when the owner makes or changes a decision that limits later work (architecture, product direction, process), when a change touches an area a record names, or when asked to set up decision records in a repository.
---

# Decision records

A decision record keeps a decision that limits later work, can't be read from the code, and turned
down an alternative that looks attractive. It says why, what was rejected and when to revisit.
Tasks don't get records: their reasons are in their issues and pull requests.

When the repository already has `docs/decisions/README.md`, follow it. The rules below are the
default for repositories that don't.

## Rules

- The code is the truth about what the product does. A record is about why, and about what was
  turned down. Where a record and the code disagree, the code wins: say so in your report instead of
  following the record.
- Old records aren't edited. A new record replaces an old one or amends part of it, and the old
  record's status becomes `replaced by NNNN` or `amended by NNNN`. Typos and broken links may be
  fixed.
- `accepted` means the owner decided. A record an agent drafts stays `proposed` until the owner
  agrees.
- Where a lint rule or a test can check a decision, add that check and name it under "Enforced by".
- How a piece of code works, and why, goes in a comment where the code does it, not in a record.
- Before proposing an alternative a record rejected, bring new evidence and ask the owner.
- When the owner makes a decision of this kind, record it in the same pull request as the work or in
  a small docs change of its own. Process and product-direction decisions count too.

## Write a record

1. Take the next free number in `docs/decisions/`.
2. Name the file `NNNN-short-slug.md` and fill in the template from the README.
3. Add a row to the README's table. When the record replaces or amends another, update that record's
   status and its row.

## Set up decision records in a repository

Copy [assets/README.md](assets/README.md) to `docs/decisions/README.md`. Projects with the shared
`AGENTS.md` already point agents to `docs/decisions/`.
