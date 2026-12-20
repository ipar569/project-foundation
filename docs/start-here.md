# Start here: project kickoff

Answer these before choosing any tool. The answers drive every choice in the
[decision guide](decision-guide.md).

## 1. Classify the project

| Question | Options | Why it matters |
|---|---|---|
| **Purpose** | Practice / Personal / Commercial (paying users or a client) | Decides how strict testing, environments and backups must be, and which free tiers are allowed (some forbid commercial use) |
| **Shape** | Content site / Web app / API only / Mobile app / Desktop app / Data or automation | Decides frontend and hosting |
| **Users** | Just me / Small group / Public | Decides auth, scaling and monitoring |
| **Data** | None / Simple CRUD / Relational and reporting / Offline-first / Realtime | Decides database and whether a BaaS fits |
| **SEO** | Needed / Not needed | Server rendering (Next.js, Astro, Nuxt, SvelteKit) or a plain SPA |
| **Team** | Solo / Team | Code review and tracking rules |
| **Lifetime** | Throwaway / Months / Years | How much structure is worth it |

## 2. Pick a rigour level

| | Practice | Personal / side project | Commercial |
|---|---|---|---|
| Environments | local only, or local and one hosted | local and prod | local, dev/staging and prod |
| CI | build and test | build, lint and test | build, lint, test, security scans, required to merge |
| Tests | where you are learning | unit and some integration | unit, integration, e2e on key journeys |
| Code review | optional | AI review on every PR | AI review and one human approval |
| Backups | none | provider defaults | tested restore, point-in-time recovery |
| Monitoring | none | error tracking | error tracking, uptime, logs, alerts |
| Hosting | any free tier | free tier that allows your use | paid or free tier that explicitly allows commercial use, with an upgrade path |
| Tracking | GitHub Issues or none | GitHub Issues and Projects | GitHub Projects or Jira, with acceptance criteria |

## 3. Kickoff checklist

- [ ] Classified the project (section 1) and chose a rigour level (section 2).
- [ ] Chose a stack with the [decision guide](decision-guide.md) and read its playbook in [stacks/](stacks/).
- [ ] Checked the free tiers you plan to use in the [catalogue](free-tier-catalogue.md), including whether they allow commercial use.
- [ ] Created the repo with `scripts/new-project.ps1` (common files, CI, templates).
- [ ] Scaffolded the app with the official generator from the playbook.
- [ ] Filled in the project's `AGENTS.md` (commands, structure, rules).
- [ ] Wrote ADR 0001 in the project recording the stack choice and why.
- [ ] CI is green on the first PR.
- [ ] A hosted environment deploys from `main` (even for practice; deploying early finds problems early).
- [ ] Created the backlog: issues for the first milestone.
