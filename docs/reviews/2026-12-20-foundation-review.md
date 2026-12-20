# Foundation review, 2026-12-20

Independent review of `project-foundation` at commit `a163ccf`. Method: read every
file; ran `scripts/new-project.ps1` under Windows PowerShell 5.1 into a temp folder
(stacks `node` and `none`, a non-ASCII description, and a re-run on an existing
folder); ran `actionlint` on all workflows; ran the current Vite, Next.js, Astro
and Hono generators and compared their output with `templates/ci/node.yml`; ran
the Python playbook commands and the `python.yml` steps in a `uv` container;
ran the gitleaks image used by `secret-scan.yml`; web-checked the riskiest facts.
Not run locally (no SDK installed): .NET and Flutter. Findings for those come from
reading the commands and official template behaviour and are marked *(not run)*.

## Summary verdict

The **decisions** are good and the docs are pleasantly compact: the stack choices
are sensible and current, free-tier facts are mostly right (Firebase Storage,
Oracle's halved Arm allowance, AWS credits, Neon, Microsoft Store all check out),
and the licence warnings for .NET are accurate. The structure (one catalogue for
limits, ADRs for changes) is sound.

The **harness** does not work yet. The happy path described in the README breaks
twice before the first green build:

1. The script creates a non-empty folder, and the Next.js and Vite generators
   **refuse to scaffold into it** (tested).
2. **Every CI template fails on a freshly generated app** for its stack: the Node
   workflow calls scripts and files no generator creates, the Python workflow
   uses `--cov` without `pytest-cov` and fails on zero tests, the Flutter and
   .NET workflows require version files nobody is told to create.

So the kickoff checklist item "CI is green on the first PR" cannot be met by
following the docs. Fix that (it is mostly small edits plus a self-test), make the
standards reachable from generated projects, and this becomes a genuinely useful
harness. Most "great harness" extras are not worth their maintenance here; four are.

## Errors to fix

Severity: **High** = blocks the golden path or gives false safety; **Medium** = wrong
or outdated advice that will cost time; **Low** = polish.

### High

| # | Where | What is wrong | Suggested fix |
|---|---|---|---|
| H1 | `README.md:16-28`, `docs/start-here.md:36-37`, `scripts/new-project.ps1:80` | Order is "run script, then generator", but the script leaves `AGENTS.md`, `CLAUDE.md`, `README.md`, `.github/` in the folder. Tested: `create-next-app .` aborts listing `AGENTS.md CLAUDE.md README.md` as conflicts; `create vite .` cancels on a non-empty folder. Next.js and Astro generators now also write their **own `AGENTS.md`**, which clashes with ours. | Reverse the order: generate the app first, then run the script with `-Path` on the existing folder and let it **merge** (skip files that exist, append our rules to an existing `AGENTS.md`). Or document "generate into `apps/web`" for monorepos. Update the "Next" text the script prints. |
| H2 | `templates/ci/node.yml:13` | `pnpm/action-setup@v4` with no `version` needs `"packageManager"` in `package.json`; none of Vite, Next, Astro or Hono generators add it (checked). Step fails. | Add `with: { version: 10 }` or have the script/playbook run `pnpm pkg set packageManager=pnpm@<ver>` (or `corepack use pnpm@latest`). |
| H3 | `templates/ci/node.yml:16,31` | `node-version-file: .nvmrc`; no generator creates `.nvmrc`. Step fails. | Script writes `.nvmrc` (`26`) for `-Stack node`, or use `node-version: lts/*`. |
| H4 | `templates/ci/node.yml:19-22,35` | Calls `pnpm typecheck`, `pnpm test`, `pnpm test:e2e` (none exist in any generator's `package.json`) and `pnpm lint` (missing in Astro and Hono). Fresh scripts found: Vite `dev/build/lint(oxlint)/preview`; Next `dev/build/start/lint`; Astro `dev/build/preview`; Hono `dev/build/start`. | Use `pnpm run --if-present lint` etc., and list in each playbook the exact `package.json` scripts to add (`typecheck: tsc --noEmit`, `test: vitest run`, `test:e2e: playwright test`). |
| H5 | `templates/ci/node.yml:23-40` | The `e2e` job is unconditional but `node` also covers Node backends (`README.md:22-23`, `ci/README.md:12`) with no Playwright. It also assumes a `webServer` in `playwright.config`. | Make e2e opt-in: guard with `if: hashFiles('playwright.config.*') != ''`, or move it to a separate `e2e.yml` copied only for web frontends. |
| H6 | `templates/ci/python.yml:18`, `docs/stacks/backend/python.md:45` | `pytest --cov` needs `pytest-cov`, which the playbook never installs. Tested: `error: unrecognized arguments: --cov`, exit 4. Without `--cov`, a fresh project with no tests exits **5** (tested), which also fails CI. | Add `pytest-cov` to the `uv add --dev` line; scaffold one `tests/test_smoke.py` (or document it). |
| H7 | `docs/stacks/backend/python.md:44,48` | `uv run fastapi dev` needs `fastapi[standard]` (fastapi-cli). Tested: prints `pip install "fastapi[standard]"` and fails. | `uv add "fastapi[standard]" ...` (also drop `uvicorn[standard]`, which it includes). |
| H8 | `templates/ci/flutter.yml:15` | `flutter-version-file: pubspec.yaml` requires an exact `flutter: x.y.z` under `environment:`; `flutter create` writes only `sdk:`. The comment notes it but no playbook step says to add it. Step fails *(not run; documented action behaviour)*. | Add the line to the Flutter playbook's setup, or use `channel: stable` plus `.flutter-version`/FVM consistently with `git-and-code-review.md:7`. |
| H9 | `templates/ci/dotnet.yml:15`, `docs/stacks/backend/dotnet.md:68-77` | CI needs `global.json`; the setup never creates it. `dotnet new sln` is created but projects are **never added** (`dotnet sln add` missing), so root-level `dotnet build/test` sees an empty solution or errors on multiple project files *(not run)*. | Add `dotnet new globaljson --sdk-version <ver> --roll-forward latestFeature` and `dotnet sln add (Get-ChildItem -Recurse *.csproj)` to the setup block. |
| H10 | `templates/common/.gitattributes:2-3` | Git attribute patterns do **not** support `{a,b}` braces. Tested with `git check-attr`: `x.ps1` gets `eol: lf` and `y.png` gets no `binary`. So `.ps1` files get LF (contradicting `.editorconfig:20-21`) and binary marking is a no-op (saved only by `text=auto` detection). | One pattern per line: `*.ps1 text eol=crlf`, `*.cmd ...`, `*.png binary`, ... |
| H11 | `templates/common/AGENTS.md:8-9` | "Follow the project-foundation standards" points at a local, unpushed repo. An agent or contributor in the generated repo cannot find or read them. | Push the foundation to a private GitHub repo and link it by URL **and** copy a short `docs/standards.md` digest (the 15 rules that matter) into each project. See Missing piece 2. |

### Medium

| # | Where | What is wrong | Suggested fix |
|---|---|---|---|
| M1 | `docs/stacks/backend/node-typescript.md:13,45` | "Node LTS" plus `corepack enable`. Node 26 became LTS on 2026-10-28 and **Node 25+ no longer ships Corepack**, so this command fails on the current LTS. Also Node moves to one major per year from 27. | `npm install -g pnpm@latest` (or `npm i -g corepack` first). Say "Node 26 LTS" with the annual cadence. |
| M2 | `docs/stacks/frontend/react-vite.md:37` | `pnpm create vite@latest my-app -- --template react-ts`: the `--` is npm syntax; with pnpm it is forwarded and the template flag is not applied. Vite's own docs use `pnpm create vite my-app --template react-ts`. Also the Vite template now ships **oxlint**, not ESLint (`react-vite.md:20` lists ESLint/Biome). | Drop the `--`; mention oxlint as the generated default. |
| M3 | `react-vite.md:39`, `nextjs.md:37` | `shadcn init` on a fresh Vite app needs Tailwind and the `@/` path alias configured first; following the steps as written stops with an error. | Link shadcn's Vite guide, or list the two prerequisites. |
| M4 | Cloudflare Pages everywhere: `decision-guide.md:11,13-14`, `free-tier-catalogue.md:16-17,39`, `astro.md:54`, `react-vite.md:59` | Cloudflare now recommends **Workers with static assets** for new projects; Pages is supported but gets no new features. | Say "Cloudflare Workers (static assets)" as the default; keep Pages as acceptable. One deploy target (Workers) then serves static sites, SPAs, Next.js and Hono. |
| M5 | `docs/stacks/frontend/nextjs.md:54`, catalogue rows 17 and 39 | Next.js on Cloudflare free has a **3 MiB compressed Worker size limit** (OpenNext docs); real Next apps often exceed it, so "free Next.js on Cloudflare" is not reliable. | Add the catch to the catalogue; name Cloud Run (`output: "standalone"`) as the fallback. |
| M6 | `docs/standards/security.md:8,10`, `docs/stacks/baas/supabase.md:65` | Uses Supabase "anon" / "service-role" keys. Supabase replaced them with **publishable** (`sb_publishable_…`) and **secret** (`sb_secret_…`) keys; legacy keys are being retired around end-2026/early-2027. | Use the new names (legacy in brackets). |
| M7 | `docs/stacks/baas/supabase.md:29` | `scoop install supabase` fails until the bucket is added (`scoop bucket add supabase https://github.com/supabase/scoop-bucket.git`); Scoop itself is not in the machine setup. | Prefer `pnpm add -D supabase` (works per project, pins the version) and make Scoop the alternative. |
| M8 | `docs/stacks/baas/supabase.md:34` | `> file.ts` in Windows PowerShell 5.1 writes **UTF-16**; the docs' own PowerShell blocks run there by default. | `... | Out-File -Encoding utf8 src/lib/database.types.ts`, or say "PowerShell 7". |
| M9 | `docs/stacks/backend/dotnet.md:75` | `dotnet ef migrations add` on a fresh `webapi` fails: no `DbContext` and no `Microsoft.EntityFrameworkCore.Design` package *(not run)*. | Move it after "add EF Core + DbContext", listing `dotnet add package Npgsql.EntityFrameworkCore.PostgreSQL` and `...Design`. |
| M10 | `docs/stacks/backend/dotnet.md:53-63` | `TreatWarningsAsErrors` + `AnalysisLevel latest-recommended` + `EnforceCodeStyleInBuild` on generated templates is likely to break the first build on analyzer warnings *(not run; verify)*. | Verify once with .NET 10 templates; if it fails, start with `latest-minimum` or add the known suppressions. |
| M11 | `docs/stacks/backend/node-typescript.md:44,48` | `fnm` needs `fnm env --use-on-cd | Out-String | Invoke-Expression` in the PowerShell profile or `node` is not found. `pnpm drizzle-kit ...` runs before Drizzle is installed or configured. | Add the profile line; move Drizzle commands after "add Drizzle" (`pnpm add drizzle-orm postgres; pnpm add -D drizzle-kit` + `drizzle.config.ts`). |
| M12 | `free-tier-catalogue.md:46`, `dotnet.md:101` | App Service F1 is described as "no TLS on custom domains". On Free (F1) custom domains are not supported at all (needs Shared/Basic). *(Verify on Microsoft's page.)* | "no custom domains". |
| M13 | `docs/standards/deployment.md:8,23` vs `templates/` | Standards require "deploy from CI" and release-please, but there is no deploy or release workflow anywhere, so every project re-invents it. | See Missing piece 3. |
| M14 | `templates/common/.github/workflows/secret-scan.yml:22` | Uses `gitleaks:latest` (unpinned, against `ci/README.md:6-7`). Also observed: when gitleaks' git call fails (wrong mount, not a repo), it logs an error, scans **0 commits and exits 0**: a silent green. (Checked: normal runner checkouts do scan correctly.) | Pin the image to a version tag and digest (Dependabot `docker` can't update a `run:` line, so note it in the update checklist); add `--exit-code 1` (default) and fail if the log says `0 commits scanned`, or use `gitleaks/gitleaks-action` (free for personal accounts). |
| M15 | `docs/standards/local-development.md:23,26` | `postgres:17` with a volume at `/var/lib/postgresql/data`. Fine today, but the official **postgres 18+** image moved `PGDATA` and expects the mount at `/var/lib/postgresql`; whoever bumps to 18 "to match production" gets a startup error. | Add a comment: "for 18+, mount at `/var/lib/postgresql`". |
| M16 | `templates/ci/*.yml` | Action majors are a generation behind (`checkout@v4`, `setup-node@v4`, `upload-artifact@v4`, `setup-dotnet@v4`, `setup-uv@v6`); v4 actions run on the deprecated Node 20 runtime. Dependabot will bump them, but every new repo starts with update PRs. | Bump to current majors when fixing H2-H9. |

### Low

| # | Where | What is wrong | Suggested fix |
|---|---|---|---|
| L1 | `templates/common/.github/dependabot.yml:21-27`, `templates/common/.editorconfig:11-15` | Leftovers from the trimmed stacks (gomod, gradle, Go/Java/Kotlin). | Delete. Better: let the script write only the stack's ecosystem (Missing piece 1). |
| L2 | `docs/start-here.md:14` | SEO row names Nuxt and SvelteKit, which the decision guide lists as not covered. | Say "(Next.js, Astro)". |
| L3 | `docs/standards/testing.md:17` vs `react-vite.md:51`, `nextjs.md:47` | "Integration tests ... never in-memory fakes" vs frontend "Integration: Vitest + MSW" (a network fake). | Define it once: for frontends, MSW tests are component/integration of the UI; real-backend coverage comes from E2E. |
| L4 | `scripts/new-project.ps1:31-33` | Copies dotfiles twice (`*` already matches dotfiles on Windows). Harmless (tested: no nested `.github`). | Use one `Copy-Item ... -Recurse` of the folder's contents with `-Force`. |
| L5 | `scripts/new-project.ps1:18` | `-StackLabel` exists but is not in the README; with `-Stack node` the AGENTS.md says "Stack: node" for a Next.js app (tested). | Document it, or replace with `-Framework next|vite|astro|hono` that also drives setup (Missing piece 1). |
| L6 | `scripts/new-project.ps1:76` | No initial commit, no `gh repo create`, no branch protection, although the checklist requires all three. | Optional `-Publish` switch: commit, `gh repo create --private --source . --push`, and a `gh api` ruleset for `main`. |
| L7 | Foundation repo root | No `.gitattributes`; with `core.autocrlf=true`, `templates/ci/README.md` is CRLF while all others are LF. | Add the corrected `.gitattributes` at the root as well. |
| L8 | `docs/stacks/mobile-desktop/flutter.md:6` | Mentions DoUrStuff with no link. | Link the repo or drop the name. |
| L9 | `docs/stacks/frontend/nextjs.md:36` | `create-next-app` flags still leave prompts (Turbopack, import alias, React Compiler) unless `--yes` is passed. | Add `--yes`. |

## Usability problems

Could someone start a real project in under an hour? **No, not today.** Realistic
time for the first project is 2-4 hours, most of it debugging the template, not the app.

Where people get stuck, in the order they would hit it:

1. **Toolchains.** Machine setup installs Git, gh, VS Code and Docker only. pnpm via
   Corepack fails on Node 26; `fnm` needs a profile line; `uv`, the .NET SDK and
   Flutter are scattered across playbooks. No `doctor` check tells you what is missing.
2. **Script vs generator conflict** (H1). The very next step after the script fails
   for Next.js and Vite.
3. **First CI run is red** for every stack (H2-H9), and fixing it requires knowing
   the reasons above.
4. **Multi-part apps.** The flagship "Business app" combination is .NET API + React +
   Vite, but `-Stack` takes one value and the docs never say how to lay out or CI a
   two-stack repo (`apps/api` + `apps/web`, path-filtered workflows).
5. **Manual chores the script could do**: uncomment the right Dependabot block, add
   the stack's `.gitignore` entries, write `.nvmrc`/`global.json`, commit, create the
   GitHub repo, protect `main`.
6. **Deploying.** The checklist demands "a hosted environment deploys from `main`" in
   week one, but the only help is a table of provider names. This is the step
   most likely to be skipped.
7. **Too many choices at the leaf.** The Node playbook offers Hono, NestJS and Fastify;
   Next.js offers Supabase or Drizzle + Better Auth or Auth.js. For a solo developer
   a single default with "alternatives: ..." is faster.
8. **Three overlapping rigour tables** (`start-here.md` section 2,
   `deployment.md` Environments, `git-and-code-review.md` Required before merge) that
   must be read together and kept in sync.

## Missing pieces (ranked by value per unit of maintenance)

1. **A golden path that is tested: per-stack bootstrap plus a foundation self-test.**
   *Value: very high. Cost: low-medium.* This is the answer to "starter apps vs
   generator-only": keep generators (the ADR is right), but **prove** they work with
   the templates.
   - Script gains `-Framework` (`next`, `vite`, `astro`, `hono`, `fastapi`, `dotnet-api`, `flutter`): runs the generator itself (non-interactive flags), then merges the common files, writes `.nvmrc` / `global.json` / `packageManager`, adds the missing `package.json` scripts and a smoke test, enables the matching Dependabot ecosystem and appends `.gitignore` entries. Roughly 100 lines of PowerShell.
   - A **monthly scheduled workflow in the foundation** (`.github/workflows/golden-path.yml`, matrix per framework, Windows runner for the script) that generates each app and runs its CI steps. When a generator changes (as Vite did with oxlint, Next and Astro did with `AGENTS.md`), you find out from a red badge, not at kickoff. This needs the foundation pushed to GitHub (private is fine; it costs ~10 minutes of Actions per run).

2. **Make the standards reachable and keep projects linked to the foundation.**
   *Value: high. Cost: low.* Push the foundation to a private GitHub repo. Generated
   `AGENTS.md` links to it by URL and records the foundation commit it came from
   (`Foundation: <url>@<sha>`). Copy a one-page `docs/standards.md` digest (git,
   review, testing, security rules) into each project so agents can apply them
   offline. Updating old projects then becomes "diff the templates between two SHAs"
   (a documented `git diff <old>..<new> -- templates/` in the README), with no sync tool.

3. **Two deploy workflows and one release workflow.** *Value: high. Cost: medium.*
   Only the targets the catalogue already recommends:
   - `deploy-cloudflare.yml`: `wrangler deploy` for static sites, SPAs, Astro, Next via OpenNext and Hono (API token secret).
   - `deploy-cloud-run.yml`: build image (Dockerfile or `dotnet publish -t:PublishContainer`), push, deploy with **Workload Identity Federation** (no JSON keys), migrations step before traffic switch.
   - `release-please.yml`: the standards already mandate it; it is ~15 lines.
   Skip Azure, Firebase, Netlify and store-publishing workflows until a project needs one.

4. **Claude Code project setup in `templates/common`.** *Value: medium-high. Cost: low.*
   You already rely on Claude for review; make generated repos safe and fast for it:
   - `.claude/settings.json`: `deny` for `Read(./.env*)`, `Read(**/*.pem)`, `Read(**/*.key)`; `allow` for the stack's read-only and test commands (filled by the script per framework). Keep `settings.local.json` gitignored.
   - One project skill or command in the **foundation** itself: `/new-project`, which runs the kickoff questions, picks the stack with the decision guide, runs the script and fills ADR 0001 and AGENTS.md. This turns the docs into an executable path.
   - Skip hooks for now; a format-on-edit hook is per-stack and duplicates CI. Add later if wanted.

5. **`compose.yaml` and a Dockerfile per container stack.** *Value: medium. Cost: low.*
   The standard says every repo has a `compose.yaml`, yet it only exists as a doc
   snippet. Ship `templates/compose/postgres.yaml` and minimal multi-stage
   Dockerfiles for Node and Python (.NET uses `PublishContainer`). The Cloud Run
   workflow needs these anyway.

6. **One merged rigour matrix + a "before launch" checklist as an issue template.**
   *Value: medium. Cost: negative (removes text).* Put all rigour rules in one table in
   `start-here.md`; ship `ISSUE_TEMPLATE/launch-checklist.md` from the
   "Before real customers" list so it is tracked in the project, not forgotten in the foundation.

7. **Repo setup automation via `gh`** (create repo, ruleset requiring CI and PRs on
   `main`, labels from `work-tracking.md`). *Value: medium. Cost: low.* Part of
   the script behind `-Publish` (L6).

8. **Observability baseline.** *Value: low-medium. Cost: low if kept to text.* Two lines
   per playbook: health endpoint path and Sentry SDK package. No templates.

Considered and **not recommended** (cost exceeds value for a compact, solo, Windows foundation):

- **Maintained working starter apps.** The self-test in piece 1 gets most of the value without owning app code.
- **Devcontainers.** You develop natively on Windows with Docker Desktop; a devcontainer adds a second environment to keep working.
- **Pre-commit hooks (lefthook, husky, pre-commit).** CI and Claude already enforce format and lint; hooks add per-stack config and Windows friction.
- **Performance and accessibility budgets as templates.** Mention Lighthouse CI / axe in the web playbooks (Astro already does); no config files.
- **API contract tooling templates.** The React + Vite playbook's orval / openapi-typescript advice is enough; add the "regenerate and diff in CI" snippet to that playbook only.
- **A template-sync tool** (copier, cruft). The SHA-diff note in piece 2 is enough at this scale.

## Things to remove or simplify

- **Duplicated "by project shape" tables**: `decision-guide.md:9-17` and `free-tier-catalogue.md:12-22` say nearly the same thing. Keep the decision guide's table and add a "Free hosting" column; the catalogue keeps only limits.
- **Three rigour tables** → one (see piece 6).
- **Catalogue rows that nothing recommends** (Render, AWS, Netlify, Azure Static Web Apps, GitHub Pages, Vercel): collapse into one "Avoid for commercial / avoid because it sleeps or expires" list with links. Fewer limits to re-check every time.
- **Node backend frameworks**: default Hono; mention NestJS for large teams; drop Fastify.
- **`.editorconfig` and `dependabot.yml` leftovers** for removed stacks (L1).
- **Double copy loop** in the script (L4).
- **Leaf-level "or" choices** (Riverpod or Bloc, TanStack Router or React Router, ESLint+Prettier or Biome): pick one default each, keep the alternative in a "Notes" cell. This shortens playbooks and makes the generated setup scriptable.

## Sources for the web-checked facts

- Corepack no longer shipped from Node 25: [Node.js corepack docs](https://nodejs.org/download/release/v25.8.0/docs/api/corepack.html), [Socket: TSC vote](https://socket.dev/blog/node-js-tsc-votes-to-stop-distributing-corepack)
- Node 26 LTS on 2026-10-28, annual majors from 27: [Node.js announcement](https://nodejs.org/en/blog/announcements/evolving-the-nodejs-release-schedule), [Node.js releases](https://nodejs.org/about/releases/)
- Cloudflare recommends Workers for new projects: [Migrate from Pages](https://developers.cloudflare.com/workers/static-assets/migrate-from-pages/), [compatibility matrix](https://developers.cloudflare.com/workers/static-assets/compatibility-matrix)
- 3 MiB Worker size limit on free plan: [OpenNext Cloudflare](https://opennext.js.org/cloudflare), [troubleshooting](https://opennext.js.org/cloudflare/troubleshooting)
- Supabase publishable and secret keys: [API keys](https://supabase.com/docs/guides/api/api-keys), [migration guide](https://supabase.com/docs/guides/getting-started/migrating-to-new-api-keys)
- Firebase Storage requires Blaze from 2026-02-03 (catalogue is correct): [Firebase FAQ](https://firebase.google.com/docs/storage/faqs-storage-changes-announced-sept-2024)
- Oracle Arm allowance halved to 2 OCPU / 12 GB (catalogue is correct): [Oracle Always Free resources](https://docs.oracle.com/iaas/Content/FreeTier/resourceref.htm), [InfoQ](https://infoq.com/news/2026/07/oracle-cloud-free-tier-limits/)
