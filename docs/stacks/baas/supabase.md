# Supabase

Postgres with auth, file storage, realtime, edge functions and an
auto-generated API. Open source, so it can be self-hosted if you outgrow the
cloud plans.

## When to use

- Default backend for MVPs, solo projects and most CRUD-style apps.
- When you want real **Postgres** (SQL, joins, constraints, PostGIS for maps, full-text search).
- Works with any frontend: Next.js, React, Flutter, Astro.
- Add a separate API (.NET, Node) later for complex logic; it can share the same Postgres.

## Core pieces

| Piece | Use |
|---|---|
| Database | Postgres; migrations in `supabase/migrations/` |
| Row Level Security (RLS) | **The security model.** Every table exposed to clients must have RLS enabled with policies |
| Auth | email, magic link, OAuth (Google, Apple, GitHub), phone |
| Storage | files with RLS-style policies |
| Realtime | subscribe to table changes |
| Edge Functions | Deno/TypeScript functions for webhooks and secrets |
| Extensions | PostGIS (location), pg_cron (scheduled jobs), pgvector (AI search) |

## Local setup

```powershell
pnpm add -D supabase            # per project, pinned version; run as "pnpm supabase ..."
pnpm supabase init
pnpm supabase start             # local Postgres, Auth, Storage, Studio in Docker
pnpm supabase migration new create_restaurants
pnpm supabase db reset          # rebuild local DB from migrations + seed.sql
pnpm supabase gen types typescript --local | Out-File -Encoding utf8 src/lib/database.types.ts   # ">" writes UTF-16 in Windows PowerShell
```

`supabase start` prints local URLs and keys; put them in `.env.local`.

## Environments

- Local: `supabase start`.
- Hosted: one Supabase project per environment (free plan allows two active projects: use them for staging and prod, or prod only).
- Deploy schema with `supabase db push` from CI (link with `supabase link`).
- Supabase Branching (paid) creates preview databases per PR.

## Testing

| Level | Tools |
|---|---|
| Database logic and RLS | **pgTAP** (`supabase test db`): test that user A cannot read user B's rows |
| App integration | run the app's tests against the local stack |
| E2E | Playwright with a seeded local stack |

## Free tier and going commercial

- Free plan: small database and storage, generous auth users, two active projects.
- **Free projects pause after about a week of inactivity** and have no automatic backups:
  fine for practice, not for paying customers.
- Pro plan (per-project monthly fee) removes pausing and adds daily backups.
- Exact limits: [free-tier catalogue](../../free-tier-catalogue.md).

## Watch out for

- RLS off = public table. Check in Studio's security advisor before launch.
- The secret key (`sb_secret_...`, formerly "service_role") bypasses RLS: server-side only. Browsers get the publishable key (`sb_publishable_...`, formerly "anon").
- Use the connection pooler (Supavisor) for serverless backends.
