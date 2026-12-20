# Project Foundation

My base for every new project: the **decisions** (what to use, when, and why) and
the **templates** (files to copy so a project starts with CI, reviews, tests and
tracking already in place).

It covers several stacks on purpose. No project is forced into one language;
the [decision guide](docs/decision-guide.md) picks the stack per project.
**Every stack has a free path** from local development to real users; see the
[free-tier catalogue](docs/free-tier-catalogue.md).

## Start a new project

1. Read [docs/start-here.md](docs/start-here.md) and answer its kickoff questions.
2. Pick a stack with [docs/decision-guide.md](docs/decision-guide.md).
3. Generate the app with the official generator from its
   [stack playbook](docs/stacks/) (generators refuse non-empty folders, so this comes first).
4. Add the foundation files to that folder:

   ```powershell
   D:\Projects\project-foundation\scripts\new-project.ps1 -Path D:\Projects\my-app -Stack node -StackLabel "Next.js + Supabase" -Description "What it does"
   ```

   - `-Stack` (`dotnet`, `node`, `python`, `flutter`, `none`) picks the CI workflow
     and Dependabot ecosystem. `node` covers all JavaScript frontends.
   - `-StackLabel` is the readable name written into `AGENTS.md` and ADR 0001.
   - Existing files are never overwritten: `AGENTS.md` and `.gitignore` get the
     foundation's rules appended, `CLAUDE.md` gets an `@AGENTS.md` import.
   - It also creates the version files CI needs (`.nvmrc` and `packageManager`,
     `global.json`, the Flutter version in `pubspec.yaml`) and records the
     foundation commit in `AGENTS.md`.
   - `-Stack none` creates the folder if it doesn't exist (docs-only repos).
5. Follow the playbook's remaining setup, testing and deploy sections, then
   record the project's choices as ADRs in its `docs/adr/`.

## Updating an older project

`AGENTS.md` records the foundation commit a project started from. To see what
changed since: `git -C D:\Projects\project-foundation diff <that-sha>..main -- templates/`.

## What is where

| Path | Contents |
|---|---|
| [docs/start-here.md](docs/start-here.md) | Kickoff checklist: classify the project before choosing tools |
| [docs/decision-guide.md](docs/decision-guide.md) | When to use which backend, frontend, mobile, database and hosting |
| [docs/standards/](docs/standards/) | Rules that apply to every stack: branching, git and code review, testing, work tracking, deployment, security |
| [docs/stacks/](docs/stacks/) | One playbook per stack: when to use it, local setup, testing, free and paid deployment |
| [docs/free-tier-catalogue.md](docs/free-tier-catalogue.md) | Free hosting, databases, auth and app-store costs, with their catches |
| [docs/adr/](docs/adr/) | Decisions about this foundation itself |
| [templates/common/](templates/common/) | Files copied into every new repo |
| [templates/ci/](templates/ci/) | CI workflow per stack |
| [templates/github/](templates/github/) | GitHub ruleset protecting `main` (see [branching](docs/standards/branching.md#protecting-main)) |
| [scripts/new-project.ps1](scripts/new-project.ps1) | Creates a new repo from `templates/common` |

## Keeping it current

- Free tiers and licences change. Re-check [the catalogue](docs/free-tier-catalogue.md)
  before relying on a limit, and update its "last checked" date.
- When a project teaches something (a tool that hurt, a setup that worked),
  update the relevant playbook here, not only in that project.
- Change a standard by adding an ADR in [docs/adr/](docs/adr/) that says what
  changed and why.
