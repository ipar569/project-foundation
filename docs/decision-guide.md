# Decision guide: when to use which

Start from the project's shape (see [start-here](start-here.md)), pick a
combination, then read each part's playbook. Every combination has a free path
to real users; limits are in the [free-tier catalogue](free-tier-catalogue.md).

## By project shape

| Project | Default combination | Free path to users |
|---|---|---|
| **Portfolio, blog, docs** | [Astro](stacks/frontend/astro.md) | Cloudflare Workers (static assets) |
| **Public web app needing SEO** (listings, reviews) | [Next.js](stacks/frontend/nextjs.md) + [Supabase](stacks/baas/supabase.md) | Cloudflare Workers for the app (or Cloud Run if it exceeds the free 3 MiB Worker size), Supabase free (Pro once customers depend on it) |
| **Quick MVP, internal tool, realtime** | [React + Vite](stacks/frontend/react-vite.md) + [Supabase](stacks/baas/supabase.md) or [Firebase](stacks/baas/firebase.md) | Cloudflare Workers (static assets) or Firebase Hosting |
| **Business app with complex rules** | [.NET API](stacks/backend/dotnet.md) + [React + Vite](stacks/frontend/react-vite.md) + [PostgreSQL or SQL Server](stacks/databases.md) | API on Cloud Run / Azure Container Apps, Postgres on Neon or Supabase (or the Azure SQL free offer), web on Cloudflare Workers (static assets) |
| **API only, webhooks, integrations** | [Node + Hono](stacks/backend/node-typescript.md) or [.NET minimal API](stacks/backend/dotnet.md) | Cloudflare Workers or Cloud Run |
| **Data, AI, scraping, automation** | [Python + FastAPI](stacks/backend/python.md) | Cloud Run, or scheduled GitHub Actions |
| **Mobile or offline-first app** | [Flutter](stacks/mobile-desktop/flutter.md) + Supabase or Firebase (SQLite on device) | Android direct or Play Store; iOS needs the paid Apple program |

## Backend

| Choose | When |
|---|---|
| **No custom backend** ([Supabase](stacks/baas/supabase.md) / [Firebase](stacks/baas/firebase.md)) | CRUD, auth, files, realtime, MVPs. Add an API later only when logic outgrows it |
| **[C# / .NET](stacks/backend/dotnet.md)** | Business rules, long-lived or commercial systems, Microsoft/Azure shops |
| **[TypeScript / Node](stacks/backend/node-typescript.md)** | Same language as the frontend, small APIs, edge/serverless |
| **[Python](stacks/backend/python.md)** | Data, ML/AI, scraping, automation |

## Frontend

| Choose | When |
|---|---|
| **[Astro](stacks/frontend/astro.md)** | Content sites; almost no JavaScript shipped |
| **[Next.js](stacks/frontend/nextjs.md)** | React apps needing SEO or server rendering |
| **[React + Vite](stacks/frontend/react-vite.md)** | Apps behind a login; frontends for a separate API |
| **[Flutter](stacks/mobile-desktop/flutter.md)** | Mobile and desktop from one codebase |

## Database

**Relational SQL is the default.** See [databases](stacks/databases.md).

| Choose | When |
|---|---|
| **PostgreSQL** | Default for everything relational: free everywhere (Docker, Supabase, Neon) and enterprise-grade |
| **SQL Server** | Traditional Microsoft/.NET environments, or a client already on it (Azure SQL free offer, Express locally) |
| **SQLite** | On-device and offline apps, tiny single-server sites |
| **Firestore** | Only with Firebase, for document data synced to clients |

## Not covered here (use only with a reason)

Go, Java/Spring, Angular, Vue/Nuxt, SvelteKit, React Native, Tauri/Electron,
PocketBase, MongoDB. Valid choices: if a project needs one, write an ADR and
add a playbook following [the stack index](stacks/README.md).

## Practice vs commercial

The stack stays the same; **the hosting tier and rigour level change**
(see [deployment](standards/deployment.md)). Pick providers whose free tier
allows commercial use and has a paid tier to grow into.
