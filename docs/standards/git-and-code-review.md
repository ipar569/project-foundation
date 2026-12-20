# Git and code review

## Git

- `main` is protected and always deployable. Work on short-lived branches: `feat/42-short-name`, `fix/...`, `chore/...`.
  Full rules, releases and hotfixes: [branching strategy](branching.md).
- [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `docs:`, `chore:`; `!` for breaking). Squash-merge PRs.
- Pin tool versions in the repo (`global.json`, `.nvmrc`, `.python-version`, `.flutter-version`) and commit lockfiles.

## Pull requests

- Every change goes through a PR, even solo. Keep it under ~400 changed lines.
- Description: what, why, `Closes #42`, how it was tested; screenshots for UI.
  Template: [PULL_REQUEST_TEMPLATE.md](../../templates/common/.github/PULL_REQUEST_TEMPLATE.md).

## Required before merge

| Check | Practice | Personal | Commercial |
|---|---|---|---|
| Build, unit and integration tests | yes | yes | yes |
| Format and lint | optional | yes | yes |
| E2E on key journeys | no | optional | yes |
| AI review (Claude Code `/code-review`) | optional | yes | yes |
| Human approval | no | no | 1 (CODEOWNERS) |
| Dependabot and secret scanning | no | yes | yes |

## How to review

In order, stopping early if something big is wrong: **solves the issue → design
→ correctness (edge cases, errors, time zones) → security (validation,
authorisation, secrets) → tests → readability → nits** (marked `nit:`,
non-blocking). Approve when it is better than `main`, not when it is perfect.

## Free automation

GitHub Actions (CI), Dependabot (updates), gitleaks (secrets, in
`templates/common`), CodeQL (free on public repos), Claude Code `/code-review`.
Pin third-party actions to commit SHAs in commercial repos.
