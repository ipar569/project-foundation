# Branching strategy

## Default: trunk-based with short-lived branches

Every project starts with this (also known as GitHub Flow):

```
main ──●────●────●────●────●──▶   always deployable, protected
        \  /      \  /
         ●●        ●●              feat/42-reviews, fix/57-login (hours to ~2 days)
```

1. `main` is the only long-lived branch. It is always deployable and protected
   (see [Protecting main](#protecting-main)).
2. Branch from the latest `main`, one branch per issue.
3. Keep branches short: aim to merge within two days. Update from `main` daily
   (`git pull --rebase origin main`) so conflicts stay small.
4. Open a PR early (as a draft if unfinished); CI runs on every push.
5. Squash-merge, then delete the branch (turn on "Automatically delete head
   branches" in the repo settings).
6. Work that takes longer than a few days lands in small PRs behind a
   **feature flag** (a config value or env var), not on a long-running branch.

### Branch names

`<type>/<issue>-<short-description>`, lowercase with hyphens:

| Type | For |
|---|---|
| `feat/` | new behaviour (`feat/42-restaurant-reviews`) |
| `fix/` | bug fixes |
| `hotfix/` | urgent production fixes (see below) |
| `chore/`, `docs/`, `refactor/`, `test/` | everything else, matching the Conventional Commit type |
| `release/` | release branches, only when the project uses them |

Leave out the issue number only when there is no issue (`docs/branching-strategy`).

## Releases

| App type | How a release happens | Release branches? |
|---|---|---|
| Web app, API, static site | Merge to `main` deploys (staging, then production on a tag for commercial projects) | No |
| Library or package | Tag `vX.Y.Z` on `main` publishes it | Only to patch an old major version |
| Mobile or desktop app (store review, users on old versions) | Cut `release/X.Y` from `main` at feature freeze; build and submit from it; tag `vX.Y.Z` on it | Yes |
| Client project with scheduled release dates | As mobile | Yes, if the client tests a fixed build |

Rules for release branches:

- Only fixes go into `release/X.Y`, never features.
- Fix on `main` first (normal PR), then cherry-pick to the release branch
  (`git cherry-pick -x <sha>`). That way no fix is lost in the next release.
- Delete a release branch once that version no longer gets fixes; the tags remain.
- Version numbers and changelogs come from release-please (see [deployment](deployment.md)).

## Hotfixes

| Situation | Steps |
|---|---|
| Continuously deployed app (web, API) | `hotfix/<issue>-...` from `main` → PR → merge → normal deploy. Same as any fix, just prioritised |
| Released version with a release branch (mobile, desktop) | Fix on `main` via PR, cherry-pick to `release/X.Y`, tag `vX.Y.(Z+1)`, ship from the release branch |
| Released version without a release branch | Create `release/X.Y` from the tag `vX.Y.Z`, then as above |

## Environments map to deploys, not branches

- PRs → preview environments (where the host supports them).
- `main` → staging (or production for practice and personal projects).
- Tags → production for commercial projects (approval in a GitHub Environment).

Don't create `develop`, `staging` or `production` branches: they drift apart
and turn every release into a merge exercise.

## Not used: GitFlow

GitFlow (`develop` plus `feature/`, `release/` and `hotfix/` branches merged
in both directions) suits infrequent, scheduled releases of versioned software.
For continuously deployed apps it slows integration and causes merge conflicts.
Use the release-branch rules above only for the app types that need them.

## Rigour levels

| | Practice | Personal | Commercial |
|---|---|---|---|
| Work directly on `main` | allowed | no: branch and PR | no: branch and PR |
| `main` protection | optional | PR required, no force-push | PR + required CI checks; 1 approval in teams |
| Feature flags | not needed | for work that spans several PRs | for anything not ready for users |
| Release branches | no | only for store apps | per the release table |

## Protecting main

Apply the ruleset in [templates/github/ruleset-main.json](../../templates/github/ruleset-main.json)
once the repo exists on GitHub:

```powershell
gh api -X POST repos/<owner>/<repo>/rulesets --input D:\Projects\project-foundation\templates\github\ruleset-main.json
```

It requires a PR to `main` (squash merge), blocks force-pushes and deletion,
and requires the `build-test` and `gitleaks` checks from the CI templates.
For a repo without `ci.yml` (`-Stack none`), remove `build-test` from the file first.
Commercial team projects should raise `required_approving_review_count` to 1.

GitHub Free enforces rulesets only on **public** repos; private repos need
GitHub Pro (or a team plan).

## Working with Claude and parallel work

- One branch per Claude session or task, named by the same rules.
- For several tasks at once, use separate git worktrees (Claude Code can
  create them) so sessions don't edit the same checkout.
