# Git and code review

Applies to every stack.

## Branches and commits

- `main` is always deployable and protected: no direct pushes, no force pushes.
- One short-lived branch per task: `feat/<issue>-short-name`, `fix/...`, `chore/...`.
- Commits follow [Conventional Commits](https://www.conventionalcommits.org/):
  `feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`, with `!` for breaking changes.
  This lets release tooling write changelogs and pick version numbers.
- Squash-merge PRs so `main` has one commit per change.
- Pin tool versions in the repo (`global.json`, `.nvmrc`, `.python-version`,
  `.tool-versions`, `.flutter-version`) and commit lockfiles.

## Pull requests

- Every change goes through a PR, even solo. The PR is where CI, AI review and
  the change description live.
- Small PRs: aim for under ~400 changed lines excluding generated files.
- The PR description says *what* and *why*, links the issue (`Closes #12`), and
  lists how it was tested. The template is in
  [templates/common/.github/PULL_REQUEST_TEMPLATE.md](../../templates/common/.github/PULL_REQUEST_TEMPLATE.md).
- Screenshots or a short recording for UI changes.

## Required checks before merge

| Check | Practice | Personal | Commercial |
|---|---|---|---|
| Build | yes | yes | yes |
| Format and lint | optional | yes | yes |
| Unit and integration tests | yes | yes | yes |
| E2E tests on key journeys | no | optional | yes |
| AI code review (Claude Code `/code-review`) | optional | yes | yes |
| Human approval | no | no | 1 reviewer (CODEOWNERS) |
| Dependency and secret scanning | no | yes | yes |

Set these with GitHub branch protection or rulesets: "Require a pull request",
"Require status checks to pass", and for teams "Require approvals".

## How to review

Review in this order, and stop early if something big is wrong:

1. **Does it solve the issue?** Read the issue, then the PR description.
2. **Design**: right place in the codebase, no unnecessary abstraction, follows the stack playbook.
3. **Correctness**: edge cases, error handling, null/empty input, concurrency, time zones.
4. **Security**: input validation, authorisation on every endpoint, no secrets, no sensitive data in logs.
5. **Tests**: new logic has tests; bug fixes have a test that failed before the fix.
6. **Readability**: names, small functions, comments explaining *why*.
7. **Nits** last, and marked as non-blocking (`nit:`).

Comment on the code, not the person. Approve when it is better than `main`,
not when it is perfect.

## Automation (free)

| Tool | Purpose | Notes |
|---|---|---|
| GitHub Actions | CI | Free minutes for private repos; unlimited for public. Pin third-party actions to commit SHAs |
| Dependabot or Renovate | Dependency update PRs | Template in `templates/common/.github/dependabot.yml` |
| GitHub secret scanning and push protection | Blocks committed secrets | Free for public repos; check availability for private repos on your plan |
| gitleaks | Secret scanning in CI or pre-commit | Free, works on any repo |
| CodeQL | Static security analysis | Free for public repos; private repos need GitHub Advanced Security |
| Claude Code `/code-review` | AI review of the diff | Run before asking for human review |
| pre-commit / Husky / lefthook | Format and lint before commit | Keeps CI failures rare |
