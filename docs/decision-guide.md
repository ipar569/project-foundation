# Decision guide: when to use which

Start from the project's shape (see [start-here](start-here.md)), pick a
recommended combination, then read each part's playbook. Every combination
below has a free path to real users; specific limits are in the
[free-tier catalogue](free-tier-catalogue.md).

## Recommended combinations by project shape

| Project shape | Default combination | Free path to users | Alternatives |
|---|---|---|---|
| **Portfolio, blog, docs, marketing site** | [Astro](stacks/frontend/astro.md), content in Markdown | Cloudflare Pages, Netlify or GitHub Pages | Next.js (static export) |
| **Public web app needing SEO** (listings, reviews, marketplace) | [Next.js](stacks/frontend/nextjs.md) and [Supabase](stacks/baas/supabase.md) | Cloudflare for the app, Supabase free for data and auth (Pro once customers depend on it) | Nuxt or SvelteKit; a separate API when logic grows |
| **Web app, quick MVP, realtime** | [React + Vite](stacks/frontend/react-vite.md) or Next.js with [Supabase](stacks/baas/supabase.md) or [Firebase](stacks/baas/firebase.md) | Firebase Hosting or Cloudflare Pages, and the BaaS free tier (Firebase needs Blaze for functions or file uploads) | [PocketBase](stacks/baas/pocketbase-appwrite.md) on a free VM |
| **Business app with complex rules** (bookings, payments, workflows) | [.NET API](stacks/backend/dotnet.md), [React + Vite](stacks/frontend/react-vite.md), [Postgres](stacks/databases.md) | API on Azure App Service F1 / Container Apps / Cloud Run, Postgres on Neon or Supabase, web on Cloudflare Pages | [Spring Boot](stacks/backend/java-spring.md) or [NestJS](stacks/backend/node-typescript.md) |
| **Large enterprise frontend, big team** | [Angular](stacks/frontend/angular.md) and .NET or Spring | as above | React with strict conventions |
| **API only / integrations / webhooks** | [Node + Hono](stacks/backend/node-typescript.md) or [.NET minimal API](stacks/backend/dotnet.md) | Cloudflare Workers (Hono) or Cloud Run | [Go](stacks/backend/go.md) for very small, fast services |
| **Data, ML, scraping, automation** | [Python + FastAPI](stacks/backend/python.md) | Cloud Run, or GitHub Actions on a schedule for batch jobs | Django when you also want an admin UI |
| **Mobile app (iOS and Android)** | [Flutter](stacks/mobile-desktop/flutter.md) with Supabase or Firebase | Android: Play Store (one-off fee). iOS needs the paid Apple program; test with TestFlight | [React Native + Expo](stacks/mobile-desktop/react-native-expo.md) if the team is React-heavy |
| **Offline-first app** | Flutter with SQLite (Drift), syncing to Supabase | as above | React Native with SQLite |
| **Desktop app** | Flutter (Windows/macOS/Linux) or [Tauri](stacks/mobile-desktop/desktop.md) for web-UI apps | GitHub Releases, Microsoft Store | .NET MAUI / WPF when Windows-only and C# |
| **Internal tool / admin panel** | Supabase or PocketBase with React + Vite | free tiers | Django admin |

## Backend: which language

| Choose | When | Avoid when |
|---|---|---|
| **No custom backend (BaaS)**: [Supabase](stacks/baas/supabase.md), [Firebase](stacks/baas/firebase.md), [PocketBase/Appwrite](stacks/baas/pocketbase-appwrite.md) | CRUD, auth, files, realtime; MVPs; solo projects | Heavy business rules, complex transactions, need for full control. Start here and add an API later if needed |
| **[C# / .NET](stacks/backend/dotnet.md)** | Business logic, long-lived commercial systems, strong typing, enterprise or Microsoft/Azure shops | Tiny scripts or serverless edge functions |
| **[TypeScript / Node](stacks/backend/node-typescript.md)** | One language with the frontend, edge/serverless, small to medium APIs | CPU-heavy work |
| **[Python](stacks/backend/python.md)** | Data, ML/AI, scraping, automation, quick APIs | High-throughput APIs where typing and performance matter most |
| **[Go](stacks/backend/go.md)** | Small fast services, CLIs, infrastructure tools, cheap hosting (tiny memory use) | Rich domain models and complex business logic |
| **[Java / Kotlin + Spring Boot](stacks/backend/java-spring.md)** | Enterprise clients on the JVM, banking and similar | Small solo projects (heavier than needed) |

## Frontend: which framework

| Choose | When |
|---|---|
| **[Astro](stacks/frontend/astro.md)** | Content-first sites: portfolio, blog, docs. Ships almost no JavaScript; add React islands where interactive |
| **[Next.js](stacks/frontend/nextjs.md)** | React apps that need SEO or server rendering; full-stack in one repo |
| **[React + Vite](stacks/frontend/react-vite.md)** | SPA behind a login, dashboards, frontends for a separate API |
| **[Angular](stacks/frontend/angular.md)** | Large enterprise apps, big teams, wanting one opinionated framework |
| **[Vue / Nuxt, SvelteKit](stacks/frontend/vue-svelte.md)** | Simpler mental model than React; Nuxt/SvelteKit for SEO. Smaller job market than React |
| **Blazor** (see [.NET](stacks/backend/dotnet.md)) | Internal tools where the whole team writes C# |

## Database: which one

See [databases.md](stacks/databases.md). Short version:

| Need | Choose |
|---|---|
| Default for anything relational | **PostgreSQL** (local Docker; Supabase or Neon free when hosted) |
| On-device, offline, single user, or tiny site | **SQLite** (Turso or Cloudflare D1 when hosted) |
| Document data with realtime sync to clients | **Firestore** (Firebase) |
| Client or company already standardised on it | SQL Server, MySQL, MongoDB |
| Cache, rate limits, queues | Redis-compatible (Upstash free, Valkey self-hosted) |

## Hosting: which kind

| Kind | Examples | Use for |
|---|---|---|
| Static / edge | Cloudflare Pages, Netlify, GitHub Pages, Firebase Hosting | Astro sites, SPAs, static exports |
| Framework platform | Vercel, Netlify, Cloudflare | Next.js, Nuxt, SvelteKit. Note Vercel Hobby is non-commercial |
| Containers (scale to zero) | Google Cloud Run, Azure Container Apps | Any backend in a Docker image; free monthly allowance |
| Platform as a service | Azure App Service, Render, Koyeb | Long-running APIs; free tiers usually sleep |
| Virtual machine | Oracle Cloud Always Free, any VPS | Self-hosting PocketBase, databases, several services with Docker Compose |
| BaaS | Supabase, Firebase, Appwrite | Data, auth, files, functions without running servers |

## Practice vs commercial: what changes

The stack does not need to change between practice and commercial; **the
hosting tier and rigour level do**. Choose providers whose free tier allows
commercial use and has a paid tier to grow into, so going live is an upgrade,
not a migration. Details per area are in [standards/deployment.md](standards/deployment.md).
