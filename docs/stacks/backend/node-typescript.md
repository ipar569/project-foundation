# Node.js / TypeScript backend

## When to use

- One language across frontend and backend; shared types and Zod schemas.
- Small to medium APIs, webhooks, integrations, serverless and edge functions.
- Avoid for: CPU-heavy processing; very large domain models (consider .NET or Spring).

## Core tools

| Need | Choice | Notes |
|---|---|---|
| Runtime | Node.js **LTS** (even-numbered), pinned in `.nvmrc` | Bun and Deno are fine for experiments; Node for commercial |
| Package manager | pnpm | fast, strict, good monorepo support |
| Framework (small/edge) | **Hono** | runs on Node, Cloudflare Workers, Bun, Deno, AWS Lambda |
| Framework (large, structured) | **NestJS** | modules and DI, Angular-like; good for teams |
| Framework (classic) | Fastify | fast, plugin-based; prefer over Express for new projects |
| Validation | Zod | share schemas with the frontend |
| Database | Drizzle ORM (SQL-like, light) or Prisma (schema-first) | both support Postgres, MySQL, SQLite |
| Auth | Better Auth (library), or a provider (Supabase, Clerk, Auth0) | |
| API docs | OpenAPI via `@hono/zod-openapi` or `@nestjs/swagger` | lets clients generate typed SDKs |
| Monorepo | pnpm workspaces, Turborepo | when frontend and backend share packages |
| Logging | pino | structured JSON logs |

## Project structure

```
src/
  routes/          # HTTP layer, one file per resource
  services/        # business logic
  db/              # schema, migrations, client
  lib/             # shared helpers
  index.ts
test/
compose.yaml
.env.example
```

For full-stack TypeScript, use a monorepo: `apps/web`, `apps/api`, `packages/shared`.

## Local setup

```powershell
winget install Schniz.fnm            # or use mise; then: fnm install --lts
corepack enable                      # provides pnpm
pnpm create hono@latest my-api       # or: pnpm dlx @nestjs/cli new my-api
docker compose up -d
pnpm drizzle-kit generate; pnpm drizzle-kit migrate
pnpm dev
```

## Quality

- `tsconfig` with `"strict": true`, `"noUncheckedIndexedAccess": true`.
- ESLint (typescript-eslint) + Prettier, or **Biome** (one fast tool for both).
- `pnpm typecheck` (`tsc --noEmit`) in CI as its own step.

## Testing

| Level | Tools |
|---|---|
| Unit | Vitest |
| Integration | Vitest + Hono `app.request()` or Supertest, with Testcontainers Postgres |
| E2E | Playwright |

## Deploy

| | Free | Paid / commercial |
|---|---|---|
| Edge (Hono) | **Cloudflare Workers** free plan | Workers Paid |
| Container | Cloud Run, Azure Container Apps free allowance; Koyeb/Render free (sleeps) | same, paid |
| Serverless functions | Netlify / Vercel functions (Vercel Hobby is non-commercial) | Vercel Pro, Netlify Pro, AWS Lambda |
| Database | Neon, Supabase, Turso, Cloudflare D1 | managed Postgres |

## Watch out for

- Node is single-threaded: never block the event loop with heavy sync work.
- Cloudflare Workers are not full Node: check library compatibility (`nodejs_compat` flag).
- Don't share one ORM client per request in serverless; follow the provider's pooling guide (Neon serverless driver, Supabase pooler).
