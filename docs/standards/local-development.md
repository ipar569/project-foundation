# Local development

## Goals

- A new machine goes from `git clone` to a running app with **at most three commands**,
  written at the top of the project's README.
- Local matches production in engine and major version (Postgres 17 locally if
  production is Postgres 17).
- Nothing in the repo depends on one person's machine paths.

## Machine setup (Windows)

| Tool | Install | Purpose |
|---|---|---|
| Git | `winget install Git.Git` | version control |
| GitHub CLI | `winget install GitHub.cli` | PRs, issues and Actions from the terminal |
| Docker Desktop (or Podman Desktop) | `winget install Docker.DockerDesktop` | databases and services in containers. Docker Desktop is free for personal use and small businesses; check its licence for larger companies |
| VS Code | `winget install Microsoft.VisualStudioCode` | default editor; Dev Containers extension |
| mise (optional) | `winget install jdx.mise` | one tool to install pinned versions of Node, Python, Go, Java |
| Claude Code | per Anthropic docs | AI pairing and review |

Stack-specific SDKs (the .NET SDK, Flutter, JDK, Python) are listed in each
[stack playbook](../stacks/).

## Services: Docker Compose

Every project that needs a database or other service has a `compose.yaml` at
the root:

```yaml
services:
  db:
    image: postgres:17
    environment:
      POSTGRES_USER: app
      POSTGRES_PASSWORD: app        # local only, never reused elsewhere
      POSTGRES_DB: app
    ports: ["5432:5432"]
    volumes: [db-data:/var/lib/postgresql/data]
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U app"]
      interval: 5s
volumes:
  db-data:
```

Run `docker compose up -d`; reset with `docker compose down -v`.

BaaS projects use the provider's local stack instead:
- Supabase: `supabase start` (runs Postgres, Auth, Storage and Studio in Docker).
- Firebase: `firebase emulators:start`.
- PocketBase: run the single binary.

## Configuration and secrets

- Settings come from environment variables (or the stack's config system),
  never hard-coded.
- Commit `.env.example` with every variable and a safe placeholder; real `.env`
  files are gitignored.
- Validate configuration at startup and fail fast with a clear message.
- .NET uses `dotnet user-secrets` for local secrets.

## Dev containers (optional)

For projects with many tools, add `.devcontainer/devcontainer.json` so VS Code
or GitHub Codespaces opens a ready environment. Codespaces has a free monthly
allowance, which also lets you work from any machine.

## Seed data

- A seed script creates realistic fake data (`dotnet run --project tools/Seed`,
  `npm run seed`, `supabase db reset` runs `supabase/seed.sql`).
- Never copy production data to local machines.
