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
| Static site / portfolio | Astro on **Cloudflare Pages** | unlimited static requests, no commercial ban found |
| Web app with data | Next.js or SPA on **Cloudflare**, data and auth on **Supabase** | both usable commercially; upgrade Supabase to Pro (no pausing, backups) when customers arrive |
| Custom API | Container on **Google Cloud Run** or **Azure Container Apps**, Postgres on **Neon** or Supabase | generous monthly allowances that allow commercial use; card needed for the clouds |
| Edge API | Hono on **Cloudflare Workers** with **D1** | no card; daily caps |
| Mobile app | Flutter or Expo, Supabase or Firebase (Blaze with budget alert) | Android store fee is one-off; iOS needs the paid Apple program |
| Self-hosted everything | **Oracle Cloud Always Free** VM running Docker Compose (PocketBase, Postgres, APIs) | most free compute available; idle VMs can be reclaimed |

## Databases and BaaS

| Service | Free tier | Catches | Commercial? | Source |
|---|---|---|---|---|
| **Supabase** | 2 active projects; 500 MB DB; 1 GB storage; 5 GB egress; 50k MAU; 500k Edge Function calls | **Pauses after 1 week inactive**; no automatic backups; 1-day logs | no ban found | [pricing](https://supabase.com/pricing) |
| **Firebase Spark** | Firestore 1 GiB, 50k reads / 20k writes per day; Hosting 10 GB; no card | **Cloud Functions and (since Feb 2026) Cloud Storage need Blaze**. Blaze keeps no-cost quotas | no ban found | [plans](https://firebase.google.com/docs/projects/billing/firebase-pricing-plans) |
| **Neon** | up to 100 projects; 100 compute-hours per project per month; ~0.5 GB storage per project; no card | scales to zero (cold start) | no ban found | [pricing](https://neon.com/pricing) |
| **Turso** | 100 DBs; ~5 GB; large read/write quotas (unconfirmed) | announced it is joining Supabase; expect changes | unconfirmed | [pricing](https://turso.tech/pricing) |
| **Cloudflare D1** | 5 GB total, 500 MB per DB, 10 DBs; 5M rows read / 100k written per day | stops at daily cap until reset | no ban found | [pricing](https://developers.cloudflare.com/d1/platform/pricing/) |
| **MongoDB Atlas M0** | 512 MB; shared; 100 ops/sec | idle free clusters may be terminated | no ban found | [limits](https://www.mongodb.com/docs/atlas/reference/free-shared-limitations/) |
| **Upstash Redis** | 1 DB; 256 MB; 500k commands/month; no card | | no ban found | [pricing](https://upstash.com/pricing/redis) |
| **Convex** | 1M function calls/month; 0.5 GB DB; 1 GB files | hard caps | unconfirmed | [limits](https://docs.convex.dev/production/state/limits) |
| **Appwrite Cloud** | 2 projects; ~75k MAU; ~2 GB storage (unconfirmed figures) | **paused after 7 days without activity; deleted after 90 days paused** | unconfirmed | [free plan](https://appwrite.io/docs/advanced/billing/free) |
| **PocketHost** | **no free tier** (paid from ~US$10/month) | self-host PocketBase on a free VM instead | n/a | [pricing](https://pockethost.io/pricing) |
| **Azure SQL Database free offer** | up to 10 DBs; each 100k vCore-seconds + 32 GB per month | auto-pauses or bills when exhausted; Azure subscription (card) | yes | [docs](https://learn.microsoft.com/azure/azure-sql/database/free-offer) |
| **Azure Cosmos DB free tier** | 1000 RU/s + 25 GB for the account's life | opt in at creation; not for serverless | yes | [docs](https://learn.microsoft.com/azure/cosmos-db/free-tier) |

## Hosting and compute

| Service | Free tier | Catches | Commercial? | Source |
|---|---|---|---|---|
| **Cloudflare Pages / Workers / R2** | static requests unlimited; Workers 100k requests/day, 10 ms CPU each; R2 10 GB, **zero egress fees** | daily cap on Workers | no ban found | [Workers pricing](https://developers.cloudflare.com/workers/platform/pricing/) |
| **Vercel Hobby** | generous for personal projects | | **No: personal, non-commercial only** (Pro needed) | [fair use](https://vercel.com/docs/limits/fair-use-guidelines) |
| **Netlify Free** | 300 credits/month (~20 production deploys or ~15 GB bandwidth); preview deploys free | **site pauses** when credits run out | unconfirmed under the credit plan | [pricing](https://www.netlify.com/pricing/) |
| **GitHub Pages** | 1 GB site, ~100 GB/month bandwidth | public repos on free plan | **No** for online businesses, e-commerce or SaaS | [limits](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits) |
| **Firebase Hosting** | 10 GB storage on Spark | | no ban found | [plans](https://firebase.google.com/docs/projects/billing/firebase-pricing-plans) |
| **Google Cloud Run** | 180k vCPU-s, 360k GiB-s, 2M requests per month (request-based billing) | billing account (card) needed | yes | [pricing](https://cloud.google.com/run/pricing) |
| **Azure Container Apps** | 180k vCPU-s, 360k GiB-s, 2M requests per month (Consumption plan) | Azure subscription (card) | yes | [pricing](https://azure.microsoft.com/pricing/details/container-apps/) |
| **Azure App Service F1** | 60 CPU-minutes/day, 1 GB RAM | no TLS on custom domains; not supported for production | not for production | [pricing](https://azure.microsoft.com/pricing/details/app-service/) |
| **Azure Static Web Apps Free** | 100 GB bandwidth; 10 apps | hard caps; no SLA | "hobby/personal" positioning | [quotas](https://learn.microsoft.com/azure/static-web-apps/quotas) |
| **Render Free** | 750 instance-hours/month; Postgres 1 GB | **sleeps after 15 min idle**; **free Postgres expires after 30 days** | no ban found | [docs](https://render.com/docs/free) |
| **Fly.io** | new Free plan (Nov 2026): US$5 usage/month | very new; terms unconfirmed | unconfirmed | [announcement](https://fly.io/changelog/introducing-the-free-plan) |
| **Railway Free** | US$5 credit/month; 1 project, 3 services | services sleep after minutes without traffic | not addressed | [free plan](https://docs.railway.com/pricing/free-plan) |
| **Koyeb** | 1 small web service + small Postgres | **card required**; scales to zero when idle | unconfirmed | [pricing FAQ](https://www.koyeb.com/docs/faqs/pricing) |
| **Oracle Cloud Always Free** | Arm VMs totalling **2 OCPU / 12 GB RAM**, 2 small AMD VMs, 200 GB block storage, 2 Autonomous DBs | idle VMs reclaimed (all usage under 20% for 7 days); card for sign-up | yes | [resources](https://docs.oracle.com/iaas/Content/FreeTier/resourceref.htm) |
| **AWS** | new accounts (since Jul 2025): free plan with up to **US$200 credits**, ends after **6 months** or when credits run out; some always-free services | the old 12-month free tier is gone | yes | [free tier](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/free-tier.html) |
| **GitHub Actions** | public repos: unlimited standard runners; private: 2,000 min/month (Free plan) | private overage billed | yes | [docs](https://docs.github.com/en/billing/concepts/product-billing/github-actions) |

## Auth and operations

| Service | Free tier | Catches | Source |
|---|---|---|---|
| **Clerk** | 50,000 monthly retained users per app | 1-month grace when over | [pricing](https://clerk.com/pricing) |
| **Auth0** | 25,000 MAU; 1 custom domain | card to verify custom domain | [pricing](https://auth0.com/pricing) |
| Supabase Auth / Firebase Auth | included in their free tiers | | see above |
| **Sentry** (Developer) | 1 user; ~5k errors/month (unconfirmed) | single user | [pricing](https://sentry.io/pricing/) |
| **Grafana Cloud** | 10k metric series, 50 GB logs, 50 GB traces, 14-day retention | community support | [pricing](https://grafana.com/pricing/) |

## Mobile and desktop delivery

| Item | Cost / free allowance | Source |
|---|---|---|
| **Google Play** developer account | US$25 one-time (from secondary sources) | Play Console sign-up |
| **Apple Developer Program** | US$99/year (needed for App Store, TestFlight, macOS notarisation) | [enrolment](https://developer.apple.com/support/enrollment/) |
| **Microsoft Store** | **free for individual developers** (since Sep 2025); company accounts pay a one-time fee | [announcement](https://blogs.windows.com/windowsdeveloper/2025/09/10/free-developer-registration-for-individual-developers-on-microsoft-store/) |
| **Expo EAS Free** | 15 iOS + 15 Android builds/month; EAS Update for 1,000 MAU; slow queue | [pricing](https://expo.dev/pricing) |
| **Codemagic** | 500 macOS minutes/month on personal accounts (useful for iOS builds without a Mac) | [pricing](https://docs.codemagic.io/billing/pricing/) |

## Rules of thumb

1. **Commercial use:** avoid Vercel Hobby, GitHub Pages and Azure free web tiers
   for anything you sell. Cloudflare, Supabase, Neon, Cloud Run, Azure Container
   Apps and Firebase (Blaze within quotas) are the safest free starts.
2. **Inactivity:** Supabase and Appwrite pause; Render, Railway and Koyeb sleep;
   Oracle reclaims idle VMs. A scheduled GitHub Action ping keeps practice
   projects alive, but paying customers deserve a paid tier.
3. **Expiry:** Render free Postgres is deleted after 30 days; AWS free credits end after 6 months.
4. **Card-backed clouds** (Google Cloud, Azure, AWS, Firebase Blaze, Oracle):
   set **budget alerts** on day one.
5. **Custom domain from the start** so you can move hosts freely.
