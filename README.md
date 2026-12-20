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
3. Create the repo with the common files:

   ```powershell
   .\scripts\new-project.ps1 -Name my-app -Stack node -Description "What it does"
   ```

   `-Stack` is one of `dotnet`, `node`, `python`, `go`, `java`, `flutter` or
   `none`, and picks the CI workflow. `node` covers all JavaScript frontends.
   The project is created next to this repo unless you pass `-Path`.

4. Scaffold the app itself with the official generator named in its
   [stack playbook](docs/stacks/), then follow that playbook's local setup,
   testing and deploy sections.
5. Record the project's own choices as ADRs in its `docs/adr/`.

## What is where

| Path | Contents |
|---|---|
| [docs/start-here.md](docs/start-here.md) | Kickoff checklist: classify the project before choosing tools |
| [docs/decision-guide.md](docs/decision-guide.md) | When to use which backend, frontend, mobile, database and hosting |
| [docs/standards/](docs/standards/) | Rules that apply to every stack: git and code review, testing, work tracking, deployment, security |
| [docs/stacks/](docs/stacks/) | One playbook per stack: when to use it, local setup, testing, free and paid deployment |
| [docs/free-tier-catalogue.md](docs/free-tier-catalogue.md) | Free hosting, databases, auth and app-store costs, with their catches |
| [docs/adr/](docs/adr/) | Decisions about this foundation itself |
| [templates/common/](templates/common/) | Files copied into every new repo |
| [templates/ci/](templates/ci/) | CI workflow per stack |
| [scripts/new-project.ps1](scripts/new-project.ps1) | Creates a new repo from `templates/common` |

## Keeping it current

- Free tiers and licences change. Re-check [the catalogue](docs/free-tier-catalogue.md)
  before relying on a limit, and update its "last checked" date.
- When a project teaches something (a tool that hurt, a setup that worked),
  update the relevant playbook here, not only in that project.
- Change a standard by adding an ADR in [docs/adr/](docs/adr/) that says what
  changed and why.
