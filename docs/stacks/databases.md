# Databases

## Choosing

| Database | Use when | Free hosted options | Commercial options |
|---|---|---|---|
| **PostgreSQL** (default) | Any relational data; reporting; geo (PostGIS); full-text search; JSON columns | Supabase, Neon (scales to zero), Azure free-tier credits | Supabase Pro, Neon paid, Azure Database for PostgreSQL, AWS RDS/Aurora, Google Cloud SQL |
| **SQLite** | On-device apps, single-server apps, small sites, tests | Turso, Cloudflare D1 (with Workers), a file on a free VM | Turso paid, D1 paid |
| **SQL Server** | Client/employer already uses it; heavy .NET shops | Azure SQL Database free offer; SQL Server Express/Developer locally | Azure SQL, SQL Server licensed |
| **Firestore** | Only with Firebase: realtime sync, offline clients | Firebase Spark/Blaze free quotas | Blaze |
| **Redis-compatible** | Cache, rate limiting, sessions | Upstash free | Upstash, Azure Cache |

**Rule:** start with relational SQL, and with Postgres unless SQL Server is
clearly the better fit. Postgres covers relational, JSON, search, geo (PostGIS)
and vectors (pgvector), and every cloud hosts it, so you can move providers.

## PostgreSQL or SQL Server?

Both are full relational SQL databases; EF Core, Dapper and migrations work
the same way with either.

| | PostgreSQL | SQL Server |
|---|---|---|
| Licence | Free and open source, any use | Express (free, size-limited) and Developer (free, non-production); production needs a paid licence or Azure SQL |
| Free hosting | Supabase, Neon, any Docker host | Azure SQL Database free offer (10 small DBs per subscription) |
| Paid hosting | Every cloud; cheapest options | Azure SQL, AWS RDS; usually more expensive |
| Strengths | Extensions (PostGIS, pgvector, full-text), BaaS options (Supabase) | Microsoft tooling (SSMS, SSIS, SSRS, Power BI), familiar in enterprise .NET teams |
| Choose when | Default for new projects | The client or employer runs it, or you want practice for Microsoft-shop jobs |

Avoid by default (use only with a reason and an ADR): MySQL/MariaDB (PHP
ecosystems), MongoDB (truly schemaless data).

## Local

- Run the same engine and major version as production in Docker (see
  [local development](../standards/local-development.md)).
- Tests use Testcontainers so each test run gets a clean real database.

## Migrations

| Stack | Tool |
|---|---|
| .NET | EF Core migrations (bundles in CI) |
| Node | Drizzle Kit or Prisma Migrate |
| Python | Alembic, Django migrations |
| Supabase | `supabase migration` (plain SQL) |
| Flutter (local) | Drift schema versions |

Rules: migrations are committed, reviewed, run by CI, never edited after
reaching a shared environment, and backward compatible with the running version.

## Data practices

- Store times as UTC (`timestamptz`); convert at the edges.
- Money as integer cents or `numeric`, never floating point.
- Use UUIDs (v7 for ordering) or bigint identities for keys; don't expose sequential IDs publicly if they leak business info.
- Every foreign key indexed; add indexes for real query patterns, checked with `EXPLAIN`.
- Soft delete only where history matters; otherwise delete and keep audit logs.
- Multi-country apps: store country/region and currency explicitly from the start.

## Backups

| Level | Practice |
|---|---|
| Practice | none needed |
| Personal | provider's automatic backups if the free tier has them; otherwise a scheduled `pg_dump` (GitHub Actions) to cloud storage such as Cloudflare R2 |
| Commercial | point-in-time recovery on a paid tier, and a **tested restore** every quarter |
