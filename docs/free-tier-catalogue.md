# Free-tier catalogue

**Last checked: 2026-12-20**, against providers' own pricing and docs pages where
reachable. Free tiers change often: re-check the source link before relying on
a limit, and update this date when you do. "Unconfirmed" means the official
page did not settle it.

Columns: **Commercial?** = whether the free tier's terms allow commercial use
("no ban found" means none was seen, not a guarantee). **Catches** = sleeping,
pausing, expiry, card requirements.

## Recommended free stacks that can ship to real customers

| App type | Free stack | Why these |
|---|---|---|
| Static site / portfolio | Astro on **Cloudflare Workers** (static assets) | unlimited static requests, no commercial ban found |
| Web app with data | Next.js or SPA on **Cloudflare**, data and auth on **Supabase** | both usable commercially; upgrade Supabase to Pro (no pausing, backups) when customers arrive |
| Custom API | Container on **Google Cloud Run** or **Azure Container Apps**, Postgres on **Neon** or Supabase | generous monthly allowances that allow commercial use; card needed for the clouds |
| Edge API | Hono on **Cloudflare Workers** with **D1** | no card; daily caps |
| Mobile app | Flutter with **Supabase**, or **Firebase** (Blaze with a budget alert) | Android store fee is one-off; iOS needs the paid Apple program |
| SQL Server app | .NET API on **Azure Container Apps** with the **Azure SQL free offer** | traditional SQL Server, free monthly allowance |
| Self-hosted everything | **Oracle Cloud Always Free** VM running Docker Compose (Postgres, APIs) | most free compute available; idle VMs can be reclaimed |

## Databases and BaaS

| Service | Free tier | Catches | Commercial? | Source |
|---|---|---|---|---|
| **Supabase** | 2 active projects; 500 MB DB; 1 GB storage; 5 GB egress; 50k MAU; 500k Edge Function calls | **Pauses after 1 week inactive**; no automatic backups; 1-day logs | no ban found | [pricing](https://supabase.com/pricing) |
| **Firebase Spark** | Firestore 1 GiB, 50k reads / 20k writes per day; Hosting 10 GB; no card | **Cloud Functions and (since Feb 2026) Cloud Storage need Blaze**. Blaze keeps no-cost quotas | no ban found | [plans](https://firebase.google.com/docs/projects/billing/firebase-pricing-plans) |
| **Neon** | up to 100 projects; 100 compute-hours per project per month; ~0.5 GB storage per project; no card | scales to zero (cold start) | no ban found | [pricing](https://neon.com/pricing) |
| **Cloudflare D1** | 5 GB total, 500 MB per DB, 10 DBs; 5M rows read / 100k written per day | stops at daily cap until reset | no ban found | [pricing](https://developers.cloudflare.com/d1/platform/pricing/) |
| **Upstash Redis** | 1 DB; 256 MB; 500k commands/month; no card | | no ban found | [pricing](https://upstash.com/pricing/redis) |
| **Azure SQL Database free offer** | up to 10 DBs; each 100k vCore-seconds + 32 GB per month | auto-pauses or bills when exhausted; Azure subscription (card) | yes | [docs](https://learn.microsoft.com/azure/azure-sql/database/free-offer) |

## Hosting and compute

| Service | Free tier | Catches | Commercial? | Source |
|---|---|---|---|---|
| **Cloudflare Workers (static assets) / R2** | static asset requests free and unlimited; Workers 100k requests/day, 10 ms CPU each; R2 10 GB, **zero egress fees** | daily cap on Workers; **3 MiB compressed Worker size** on free (large Next.js apps exceed it). Pages still works but Cloudflare recommends Workers for new projects | no ban found | [Workers pricing](https://developers.cloudflare.com/workers/platform/pricing/) |
| **Vercel Hobby** | generous for personal projects | | **No: personal, non-commercial only** (Pro needed) | [fair use](https://vercel.com/docs/limits/fair-use-guidelines) |
| **Netlify Free** | 300 credits/month (~20 production deploys or ~15 GB bandwidth); preview deploys free | **site pauses** when credits run out | unconfirmed under the credit plan | [pricing](https://www.netlify.com/pricing/) |
| **GitHub Pages** | 1 GB site, ~100 GB/month bandwidth | public repos on free plan | **No** for online businesses, e-commerce or SaaS | [limits](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits) |
| **Firebase Hosting** | 10 GB storage on Spark | | no ban found | [plans](https://firebase.google.com/docs/projects/billing/firebase-pricing-plans) |
| **Google Cloud Run** | 180k vCPU-s, 360k GiB-s, 2M requests per month (request-based billing) | billing account (card) needed | yes | [pricing](https://cloud.google.com/run/pricing) |
| **Azure Container Apps** | 180k vCPU-s, 360k GiB-s, 2M requests per month (Consumption plan) | Azure subscription (card) | yes | [pricing](https://azure.microsoft.com/pricing/details/container-apps/) |
| **Azure App Service F1** | 60 CPU-minutes/day, 1 GB RAM | no custom domains; not supported for production | not for production | [pricing](https://azure.microsoft.com/pricing/details/app-service/) |
| **Azure Static Web Apps Free** | 100 GB bandwidth; 10 apps | hard caps; no SLA | "hobby/personal" positioning | [quotas](https://learn.microsoft.com/azure/static-web-apps/quotas) |
| **Render Free** | 750 instance-hours/month; Postgres 1 GB | **sleeps after 15 min idle**; **free Postgres expires after 30 days** | no ban found | [docs](https://render.com/docs/free) |
| **Oracle Cloud Always Free** | Arm VMs totalling **2 OCPU / 12 GB RAM**, 2 small AMD VMs, 200 GB block storage, 2 Autonomous DBs | idle VMs reclaimed (all usage under 20% for 7 days); card for sign-up | yes | [resources](https://docs.oracle.com/iaas/Content/FreeTier/resourceref.htm) |
| **AWS** | new accounts (since Jul 2025): free plan with up to **US$200 credits**, ends after **6 months** or when credits run out; some always-free services | the old 12-month free tier is gone | yes | [free tier](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/free-tier.html) |
| **GitHub Actions** | public repos: unlimited standard runners; private: 2,000 min/month (Free plan) | private overage billed | yes | [docs](https://docs.github.com/en/billing/concepts/product-billing/github-actions) |

## Auth and operations

| Service | Free tier | Catches | Source |
|---|---|---|---|
| **Supabase Auth / Firebase Auth** | included in their free tiers (Supabase: 50k MAU) | | see above |
| **Sentry** (Developer) | 1 user; ~5k errors/month (unconfirmed) | single user | [pricing](https://sentry.io/pricing/) |
| **Grafana Cloud** | 10k metric series, 50 GB logs, 50 GB traces, 14-day retention | community support | [pricing](https://grafana.com/pricing/) |

## Mobile and desktop delivery

| Item | Cost / free allowance | Source |
|---|---|---|
| **Google Play** developer account | US$25 one-time (from secondary sources) | Play Console sign-up |
| **Apple Developer Program** | US$99/year (needed for App Store, TestFlight, macOS notarisation) | [enrolment](https://developer.apple.com/support/enrollment/) |
| **Microsoft Store** | **free for individual developers** (since Sep 2025); company accounts pay a one-time fee | [announcement](https://blogs.windows.com/windowsdeveloper/2025/09/10/free-developer-registration-for-individual-developers-on-microsoft-store/) |
| **Codemagic** | 500 macOS minutes/month on personal accounts (useful for iOS builds without a Mac) | [pricing](https://docs.codemagic.io/billing/pricing/) |

## Rules of thumb

1. **Commercial use:** avoid Vercel Hobby, GitHub Pages and Azure free web tiers
   for anything you sell. Cloudflare, Supabase, Neon, Cloud Run, Azure Container
   Apps and Firebase (Blaze within quotas) are the safest free starts.
2. **Inactivity:** Supabase pauses, Render sleeps, Oracle reclaims idle VMs. A scheduled GitHub Action ping keeps practice
   projects alive, but paying customers deserve a paid tier.
3. **Expiry:** Render free Postgres is deleted after 30 days; AWS free credits end after 6 months.
4. **Card-backed clouds** (Google Cloud, Azure, AWS, Firebase Blaze, Oracle):
   set **budget alerts** on day one.
5. **Custom domain from the start** so you can move hosts freely.
