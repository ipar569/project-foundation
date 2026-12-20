# Tracking work

## Tool

- **Practice, solo, small team:** GitHub Issues + GitHub Projects (free, linked to PRs).
- **Company or client on Atlassian:** Jira.

## Structure

- **Milestone / epic:** something a user would notice.
- **Issue:** one PR's worth of work (under ~2 days), with:
  - **Why** (the user problem),
  - **Acceptance criteria** ("Given ..., when ..., then ..."),
  - **Out of scope** if it could be assumed.
- Labels: `type:feature|bug|chore`, `priority:high|medium|low`.
- Board: **Backlog → Ready → In progress → In review → Done** ("Ready" = criteria written).
- Branch per issue; the PR says `Closes #42`, so the issue closes on merge.

## Decisions and docs

- **ADRs** in `docs/adr/` for hard-to-reverse choices (stack, database, hosting, auth).
  Template: [0000-template.md](../../templates/common/docs/adr/0000-template.md).
- `README.md` (run, test, deploy), `AGENTS.md` (rules for AI and new people),
  `CHANGELOG.md` (generated from commits).
- Claude can read GitHub issues with `gh` and Jira through the Atlassian
  connector, and draft acceptance criteria or split epics for you to review.
