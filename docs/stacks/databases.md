# Databases

## Choosing

| Database | Use when | Free hosted options | Commercial options |
|---|---|---|---|
| **PostgreSQL** (default) | Any relational data; reporting; geo (PostGIS); full-text search; JSON columns | Supabase, Neon (scales to zero), Azure free-tier credits | Supabase Pro, Neon paid, Azure Database for PostgreSQL, AWS RDS/Aurora, Google Cloud SQL |
| **SQLite** | On-device apps, single-server apps, small sites, tests | Turso, Cloudflare D1 (with Workers), a file on a free VM | Turso paid, D1 paid |
| **SQL Server** | Client/employer already uses it; heavy .NET shops | Azure SQL Database free offer; SQL Server Express/Developer locally | Azure SQL, SQL Server licensed |
| **MySQL / MariaDB** | Existing PHP/WordPress/Laravel ecosystems | limited free options | PlanetScale, AWS RDS, Azure |
| **MongoDB** | Truly document-shaped data with varying structure | MongoDB Atlas free cluster (small; idle clusters may be removed) | Atlas paid |
| **Firestore** | Mobile/web realtime sync, offline clients | Firebase Spark/Blaze free quotas | Blaze |
| **Redis-compatible** | Cache, rate limiting, sessions, queues | Upstash free | Upstash, Azure Cache, Valkey self-hosted |
| **Vector search** | AI similarity search | pgvector in Postgres (Supabase, Neon) | same, or a dedicated vector DB at scale |

**Rule:** start with Postgres unless a row above clearly fits better. It covers
relational, JSON, search, geo and vectors, and every cloud hosts it, so you can
move providers.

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
| Go | goose, golang-migrate |
| Java | Flyway, Liquibase |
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
