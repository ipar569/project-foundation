# Tracking work

## Which tool

| Situation | Tool | Why |
|---|---|---|
| Practice or solo | **GitHub Issues + GitHub Projects** | Free, next to the code, issues close automatically from PRs |
| Team or commercial, GitHub-based | GitHub Projects with iterations and custom fields | Still free; enough for small teams |
| Company or client already on Atlassian | **Jira** (and Confluence for longer docs) | Fit in with their process. Jira has a free plan for small teams |
| Want a lighter dedicated tool | Linear (free plan) | Fast, opinionated, GitHub integration |

Pick one per project and record it in the project's README.

## Structure

- **Milestone or epic**: a deliverable a user would notice ("Users can review a restaurant").
- **Issue**: one change that fits in one PR, ideally under two days of work.
- Each issue has:
  - **Why**: the user problem.
  - **Acceptance criteria**: checkable statements ("Given ..., when ..., then ...").
  - **Out of scope**: if anything is likely to be assumed.
- Labels: `type:feature`, `type:bug`, `type:chore`, `priority:high|medium|low`, `area:<part>`.
- Board columns: **Backlog → Ready → In progress → In review → Done**.
  "Ready" means acceptance criteria are written.

## Flow

1. Write or pick an issue from **Ready**.
2. Branch named after it (`feat/42-restaurant-reviews`).
3. PR with `Closes #42`; the issue moves to Done when it merges.
4. Bugs found in review or testing become new issues unless trivial.

## Decisions and documentation

- **Architecture Decision Records (ADRs)** in `docs/adr/` for any choice that
  is hard to reverse: stack, database, hosting, auth, major libraries. Template
  in [templates/common/docs/adr/0000-template.md](../../templates/common/docs/adr/0000-template.md).
- `README.md`: what the project is, how to run it, how to deploy it.
- `AGENTS.md`: rules and commands for AI assistants (and new humans).
- `CHANGELOG.md`: generated from Conventional Commits by release tooling.

## Using Claude with the tracker

- Give Claude the issue link or number; it can read GitHub issues with `gh`
  and Jira issues through the Atlassian connector.
- Ask Claude to draft acceptance criteria and break an epic into issues, then
  review them before creating them.
