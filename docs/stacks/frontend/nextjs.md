# Next.js

## When to use

- React apps that need **SEO** or fast first load: listings, reviews, marketplaces, e-commerce.
- Full-stack TypeScript in one repo (server components, route handlers, server actions).
- Avoid for: pure content sites (Astro is simpler); SPAs behind a login that talk to a separate API (React + Vite is simpler).

## Core tools

| Need | Choice |
|---|---|
| Framework | Next.js (latest), App Router, TypeScript strict |
| Styling | Tailwind CSS + shadcn/ui (components copied into your repo, so no lock-in) |
| Data fetching | Server components for reads; TanStack Query for client-side interactive data |
| Forms | React Hook Form + Zod, or server actions with Zod |
| Data and auth | Supabase (`@supabase/ssr`), or Drizzle + Better Auth / Auth.js against Postgres |
| i18n and multi-country | next-intl; route by locale/country (`/nz/...`, `/jp/...`) |
| Images | `next/image` with the platform's image optimiser (counts against free quotas) |
| Lint/format | ESLint (`eslint-config-next`) + Prettier, or Biome |

## Project structure

```
src/
  app/                 # routes: (marketing)/, (app)/, api/
  components/ui/       # shadcn/ui
  features/<name>/     # components, server actions, queries per feature
  lib/                 # clients (supabase, db), utils
tests/e2e/             # Playwright
```

## Local setup

```powershell
pnpm create next-app@latest my-app --ts --tailwind --eslint --app --src-dir
cd my-app; pnpm dlx shadcn@latest init
supabase init; supabase start      # if using Supabase (needs Docker)
pnpm dev
```

## Testing

| Level | Tools |
|---|---|
| Unit / component | Vitest + Testing Library (async server components are best covered by E2E) |
| Integration | Vitest + MSW; Supabase local stack for data access |
| E2E | Playwright against `pnpm build && pnpm start` |

## Deploy

| | Free | Paid / commercial |
|---|---|---|
| **Cloudflare** (via the OpenNext Cloudflare adapter) | Workers free plan; free tier allows commercial use | Workers Paid |
| **Netlify** | credit-based free plan; pauses when credits run out | Netlify Pro |
| **Vercel** | Hobby: **personal, non-commercial only** | Vercel Pro (needed for anything commercial) |
| Container | Cloud Run or Azure Container Apps free allowance (`output: "standalone"`) | same, paid |
| Static export | any static host (`output: "export"`), loses server features | |

## Watch out for

- Caching rules change between major versions; read the upgrade guide before upgrading.
- Secrets must not use the `NEXT_PUBLIC_` prefix (that ships them to browsers).
- Image optimisation and server functions are the usual free-tier quota drains.
