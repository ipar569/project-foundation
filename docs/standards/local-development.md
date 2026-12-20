# Local development

- `git clone` to running app in **three commands or fewer**, written at the top of the README.
- Local uses the same database engine and major version as production.
- Nothing depends on one person's machine paths.

## Machine setup (Windows)

```powershell
winget install Git.Git GitHub.cli Microsoft.VisualStudioCode Docker.DockerDesktop
```

Docker Desktop is free for personal use and small businesses. Stack SDKs are in
each [playbook](../stacks/).

## Services

Databases run from a `compose.yaml` at the repo root:

```yaml
services:
  db:
    image: postgres:17          # match production
    environment: { POSTGRES_USER: app, POSTGRES_PASSWORD: app, POSTGRES_DB: app }   # local only
    ports: ["5432:5432"]
    volumes: [db-data:/var/lib/postgresql/data]   # postgres 18+: mount at /var/lib/postgresql instead
volumes:
  db-data:
```

`docker compose up -d` to start, `docker compose down -v` to reset. BaaS
projects use `supabase start` or `firebase emulators:start` instead.

## Config and seed data

- Settings come from environment variables; commit `.env.example`, never `.env`.
  .NET uses `dotnet user-secrets`.
- Validate config at startup and fail fast.
- A seed script creates fake data; never copy production data locally.
