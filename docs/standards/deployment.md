# Deployment and delivery

How code gets from `main` to users. Per-stack commands are in each
[stack playbook](../stacks/); free provider limits are in the
[free-tier catalogue](../free-tier-catalogue.md).

## Principles

- **Deploy from CI, never from a laptop.** A merge to `main` deploys automatically
  to the first hosted environment.
- **Build once, promote the same artifact** (container image, static bundle,
  app binary) from staging to production. Don't rebuild per environment.
- **Configuration per environment comes from environment variables**, not code.
- **Database migrations run as a pipeline step** before the new version starts,
  and must work with the previous version still running (add columns first,
  remove them in a later release).
- **Every deploy can be rolled back** within minutes: redeploy the previous
  artifact, or use the platform's instant rollback.
- **Deploy early.** Set up the hosted environment in the first week, while it is small.

## Environments by rigour level

| | Practice | Personal | Commercial |
|---|---|---|---|
| Environments | local, optional preview | local, prod | local, preview per PR, staging, prod |
| Deploy trigger | manual or on merge | on merge to `main` | staging on merge; prod by tagged release with approval |
| Database | free tier, any | free tier allowing your use, backups on | separate databases per environment; point-in-time recovery |
| Domains | platform subdomain | custom domain optional | custom domain, HTTPS, separate staging domain |

Use GitHub **Environments** (`staging`, `production`) to hold per-environment
secrets and require approval before production.

## Releases and versioning

- Semantic versions: `MAJOR.MINOR.PATCH`.
- **release-please** (free GitHub Action) reads Conventional Commits, opens a
  release PR with the changelog and version bump, and tags the release when merged.
- Tag pushes (`v1.4.0`) trigger the production deploy or the app-store build.
- Keep `CHANGELOG.md` user-readable; link it in release notes.

## Delivery by app type

| App type | How users get it | Free option | Paid / commercial option |
|---|---|---|---|
| Static site or SPA | URL | Cloudflare Pages, Firebase Hosting, Netlify (credit-based); GitHub Pages for non-commercial sites | same, with a custom domain and CDN |
| Server-rendered web app | URL | Cloudflare Workers/Pages, Netlify (Vercel Hobby only if non-commercial) | Vercel Pro, Netlify Pro, Cloud Run, Azure Container Apps |
| API / backend container | URL | Cloud Run or Azure Container Apps free allowance, Render/Koyeb free (sleeps), Oracle Always Free VM | Cloud Run / Container Apps paid, AWS ECS, Azure App Service |
| Android app | Google Play, or APK download | Direct APK or GitHub Releases; Play Store has a one-time registration fee | Play Store with staged rollouts |
| iOS app | App Store, TestFlight | none for distribution: the Apple Developer Program is a paid yearly subscription | App Store |
| Windows app | Microsoft Store, installer | Microsoft Store (free for individual developers), GitHub Releases (MSIX or installer), winget manifest | code-signing certificate for installers outside the Store |
| macOS app | Direct download, Mac App Store | unsigned builds only (users get warnings) | Apple Developer Program for signing and notarising |
| CLI / library | Package registry | npm, NuGet, PyPI, GitHub Releases, winget, Homebrew tap | same |

Over-the-air updates for mobile: Expo EAS Update (React Native) or Shorebird
(Flutter) can push JavaScript/Dart fixes without a store release, within store rules.

## Infrastructure as code

| Level | Approach |
|---|---|
| Practice | Click-ops in the provider console is fine; note settings in the README |
| Personal | Provider config files in the repo (`netlify.toml`, `wrangler.toml`, `firebase.json`, `supabase/config.toml`, `fly.toml`) |
| Commercial | Terraform / OpenTofu, or Bicep for Azure-only; reviewed in PRs like code |

## Monitoring after deploy

| Need | Free option |
|---|---|
| Errors (frontend and backend) | Sentry free plan |
| Logs, metrics, traces | Grafana Cloud free, or the platform's built-in logs |
| Uptime | UptimeRobot or Better Stack free plans, or a scheduled GitHub Action |
| Product analytics | PostHog free tier, Cloudflare Web Analytics, Umami self-hosted |

Instrument backends with **OpenTelemetry** so the monitoring vendor can change
without code changes.

## Going from free to paid

Before real customers rely on the app:

- [ ] The free tier's terms allow commercial use, or you have upgraded.
- [ ] Nothing sleeps, pauses or expires (several free tiers pause inactive
      projects or delete free databases after a set time).
- [ ] Backups are on and a restore has been tested.
- [ ] Billing alerts or spend caps are set on every pay-as-you-go account.
- [ ] Error tracking and uptime alerts reach you.
- [ ] A custom domain is in place, so you can move providers without users noticing.
