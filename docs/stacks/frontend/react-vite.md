# React + Vite (single-page app)

## When to use

- Apps behind a login: dashboards, admin panels, internal tools.
- A frontend for a separate API (.NET, FastAPI) or a BaaS.
- Avoid for: pages that must rank in search engines (use Next.js or Astro).

## Core tools

| Need | Choice |
|---|---|
| Build | Vite, React, TypeScript strict |
| Routing | TanStack Router (type-safe) or React Router |
| Server state | TanStack Query |
| Client state | React state/context; Zustand when it grows |
| Forms | React Hook Form + Zod |
| Styling | Tailwind CSS + shadcn/ui |
| API client | Generated from the backend's OpenAPI: **orval** (generates TanStack Query hooks) or openapi-typescript + openapi-fetch |
| Lint/format | oxlint (the Vite template default) + Prettier |

## Project structure

```
src/
  routes/            # pages
  features/<name>/   # components, hooks, api calls per feature
  components/ui/     # shared UI (shadcn)
  api/generated/     # OpenAPI client output; do not edit
  lib/
tests/e2e/
```

## Local setup

```powershell
pnpm create vite my-app --template react-ts
cd my-app; pnpm install
..\project-foundation\scripts\new-project.ps1 -Path . -Stack node -StackLabel "React + Vite"   # adds CI, AGENTS.md, ADR; run after the generator
pnpm add -D vitest @testing-library/react jsdom @playwright/test
npm pkg set scripts.typecheck="tsc -b" scripts.test="vitest run --passWithNoTests" scripts.test:e2e="playwright test"
# shadcn/ui needs Tailwind and the "@/" path alias first: follow https://ui.shadcn.com/docs/installation/vite
pnpm dev
```

Point the dev server at the local API with Vite's `server.proxy`, so the
browser sees one origin and you avoid CORS setup locally.

## Testing

| Level | Tools |
|---|---|
| Unit / component | Vitest + Testing Library + `@testing-library/user-event` |
| Integration | Vitest + **MSW** (mock API responses at the network level, reusable in Storybook and dev) |
| E2E | Playwright against the real backend (docker compose) |
| Components in isolation (optional) | Storybook |

## Deploy

| | Free | Paid / commercial |
|---|---|---|
| Static hosting | **Cloudflare Workers** static assets (commercial use allowed), Firebase Hosting, Netlify (credit-based) | same, paid tiers |
| With a .NET API on Azure | Azure Static Web Apps Free (intended for personal/hobby use) | Static Web Apps Standard |

SPAs need a fallback rule so deep links serve `index.html` (`not_found_handling = "single-page-application"` in
`wrangler.jsonc` on Cloudflare, `_redirects` on Netlify, `rewrites` in `firebase.json`).

## Watch out for

- Everything in the bundle is public: no secrets, ever.
- Set `VITE_API_URL` per environment at build time.
- Regenerate the API client in CI and fail if it differs from the committed one.
