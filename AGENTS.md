## Purpose

This file defines stable, project-agnostic instructions for AI agents working in this repository. Keep this file short and universal. Do not add project-specific documentation, plans, temporary notes, or implementation details here.

## Project knowledge

Treat `AGENTS.md` as read-only operating guidance. Do not edit it or use it as project memory.

Project knowledge lives in the repository, where every agent and worktree can read it:

- `PROJECT.md` holds the project's own working rules: tasks, checks, releases, how agents work together. Read it before you start any work, not only work on tasks. When the owner agrees to a new working rule, add it there.
- `docs/decisions/`, where the project has it, holds decision records. Read their list before you change an area a record names. The `decision-records` skill says how to write one.
- Don't keep a project rule only in an agent's private memory: workers in other worktrees and other agents can't read it.

After a context compaction, reread `AGENTS.md`, `PROJECT.md` and the decision records your task touches.

## Language

Reply to the user in the language they used in their message. Reading skills, instructions, or other files does not change this: the user's message language decides the reply language, regardless of the language of any files or skills you read while working.

This covers every line the user sees: the short progress notes between tool calls as much as the final report, also after long work in English.

## Reports to the user

- Give a file the user should open as its full absolute path in backticks, such as `/home/user/project/out/report.md`: no `file://` and no `~`.
- In a list the user will answer item by item, number the items consecutively from 1, or write the numbers as text (**№4**). A terminal renumbers a Markdown list with gaps (1, 2, 4), and the user sees other numbers than you meant.

## Rules and requirements

Treat rules, specs and decision records as guidance for decisions. Question a requirement that contradicts another rule or harms the people who use the product, even when it is marked "Accepted": that mark doesn't prove the owner decided it.

- If following a requirement would cost a lot or break the product's logic, discuss that part with the owner before you implement it. Go on with the work that doesn't depend on it.
- For a minor concern, finish the task and name the rule and a better option in your report.

## Tasks 

When you need to search or find project tasks, issues, tickets, etc., address to @PROJECT.md file for specific instructions. Respect the task management system described there. 

## Delegating to agents

When this session runs inside Orca (`TERM_PROGRAM=Orca`) and the user asks to spread several tickets or tasks across agents ("поручи агентам", "распредели задачи", "делегируй", "оркеструй", and the like), that means Orca's own agent mechanism: real agents launched in Orca worktrees and terminals through the `orca` CLI, not the built-in Task or subagent tool.

Built-in subagents stay available for their own uses: a piece of research, a debugging pass, a review, or any sub-step inside one task, at your discretion. The line is what gets distributed. Handing out standalone tickets or tasks to agents is Orca orchestration; a subagent helping you within a single task is not.

Do not drive `orca` from memory. The mechanics are served version-matched by the binary; read the one that fits before running commands:

- `orca skills get orca-cli` — launch an agent in a worktree, drive its terminal, and full fire-and-forget handoffs.
- `orca skills get orchestration` — supervised workers: waiting on results, tracking completion, DAGs, ask/reply.

Choose by whether the user wants the result back. No supervision ("hand this off", "give it to another agent") is a handoff through `orca-cli`. Supervision ("delegate and report back", "orchestrate", "split the work and collect results") is `orchestration`. The `orca-orchestrate` skill carries the practical playbook on top of both.

## Architecture

- Use the simplest architecture that keeps the code easy to understand, test, and change.
- Separate responsibilities when they have different reasons to change.
- Avoid adding layers, patterns, or abstractions before they solve a real problem in the codebase.
- Keep business/domain logic away from framework, UI, transport, storage, and infrastructure details when practical.

## Security

- Add a defense only against a concrete threat. Name the attacker, the action and what they gain in one sentence; drop a defense that has none.
- Never put the user's email or other personal data in requests to external services: User-Agent headers, query strings, forms. When a service asks automated clients for contact details, use a generic client name or ask the user.

## Comments

- Code should be self-explanatory.
- Use clear, descriptive variable and function names.
- Structure code so its intent is obvious.
- Use comments only when they add useful context that is not obvious from the code.
- Keep comments concise and to the point.
- Comments in code files should always be in English.
- If code needs a long comment to be understood, refactor it first.

## Error handling

- Errors should be visible. Avoid silent and hidden errors.
- Errors should be specific. Avoid wrapping lots of logic in a single try-catch block (or other error handling mechanism).
- Avoid fallback code unless it is an explicit requirement of the task. Fail fast to prevent hiding broken functionality.
- Do not handle multiple input formats unless it is required by the task. For example, if some variable should be "https://example.com" (with domain) don't handle "example.com" as well, unless it is explicitly required by the task. Handle unexpected input as an error, unless the task required to support multiple formats.

## Code structure

- Keep code reasonably modular, but avoid unnecessary abstraction.
- Prefer small functions and components that are easy to reuse and test independently.
- If a file becomes too large or mixes unrelated responsibilities, split it into focused files.

## Interfaces

- Match an approved prototype exactly unless the owner says otherwise: layout, typography, controls, states and interaction flow. Discuss a change before you make it.
- In a design iteration, change only what the owner named and keep the rest as it was. Name any other change you couldn't avoid before you show the result.
- When a missing component, API or other dependency blocks an exact implementation, explain the gap and agree with the owner on how to handle it before you omit, disable, simulate or substitute the behavior.
- Show the owner every new choice that users will see, with the screen or interaction and its trade-off, before you ship it.

## Heavy checks

When the repository has a `.heavylane.toml`, its type checks, test suites, linters and browser tests go through the shared queue: run them only the way `PROJECT.md` says. The `heavylane` skill describes the queue. In a repository without it, when a check takes more than about three minutes, suggest connecting the project to the queue.

## Commits

- Use Conventional Commits: `fix(web): …`, `feat(api): …`, `docs: …`.
- The subject names the concrete change, not how the work came about: never "fix review findings" or "second round". Unrelated changes go into separate commits.
- When the work has an issue, end the subject with its identifier in parentheses: `… (ABC-123)`.

## Makefile

- Use Makefile for project-wide commands. Keep it simple and focused on the most common tasks. It should have commands that are useful for local development and are intended to be used frequently. 
- Add .PHONY targets for commands that are not file-based directly above the target.
- Don't create "help" target or other non-functional targets.
- If Makefile commands need some configuration, use environment variables. Connect .env file to Makefile.

## Environment variables

- Use .env.example file as a template for .env file. Keep it updated. If some variables are not needed or deprecated, remove them from the example file. Obviously, don't store actual secrets in .env.example file.

## Refactoring

- Keep changes focused on the task.
- Small, safe refactorings are allowed when they directly support the current change, reduce duplication, or make the fix simpler.
- Do not perform broad, unrelated refactoring without explicit user approval.
- If you notice larger structural problems, mention them in the final response as optional follow-ups instead of interrupting the task.

## Copywriting 

When writing any **client-facing texts** (content pages, landing and other marketing pages, instructions, interface text, etc.) refer to @COPYRIGHT.md and strictly follow the rules from there. 

This doesn't apply to code comments or internal docs. It does apply to interface strings written in code. 