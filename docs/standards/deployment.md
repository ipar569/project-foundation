# Deployment and delivery

Per-stack commands are in each [playbook](../stacks/); free limits are in the
[free-tier catalogue](../free-tier-catalogue.md).

## Principles

- Deploy from CI, never from a laptop. Merge to `main` deploys to the first hosted environment.
- Build once, promote the same artifact (image, bundle, app binary) between environments.
- Per-environment config from environment variables.
- Migrations run as a pipeline step and stay compatible with the previous version.
- Every deploy can be rolled back in minutes.
- Deploy in the first week, while the app is small.

## Environments

| | Practice | Personal | Commercial |
|---|---|---|---|
| Environments | local (+ optional hosted) | local, prod | local, PR previews, staging, prod |
| Deploy trigger | manual or on merge | on merge | staging on merge; prod on tagged release with approval (GitHub Environments) |
| Database | any free tier | free tier allowing your use | separate per environment, point-in-time recovery |

Releases: semantic versions and changelog via **release-please**; a `v1.2.3` tag triggers production or store builds.

## Delivery by app type

| App type | Free | Paid / commercial |
|---|---|---|
| Static site / SPA | Cloudflare Workers (static assets), Firebase Hosting (GitHub Pages for non-commercial) | same, custom domain |
| Server-rendered web | Cloudflare Workers (Vercel Hobby only if non-commercial) | Vercel Pro, Netlify Pro, Cloud Run |
| API container | Cloud Run or Azure Container Apps free allowance | same, paid; Azure App Service |
| Android | APK via GitHub Releases; Play Store (one-time fee) | Play Store staged rollouts |
| iOS | none: needs the paid Apple Developer Program | App Store, TestFlight |
| Windows | Microsoft Store (free for individuals), GitHub Releases | code-signing certificate |

## Monitoring (free)

Sentry (errors), Grafana Cloud or platform logs, UptimeRobot (uptime),
Cloudflare Web Analytics or PostHog (analytics). Instrument backends with OpenTelemetry.

## Before real customers

- [ ] Free tier allows commercial use, or upgraded.
- [ ] Nothing sleeps, pauses or expires.
- [ ] Backups on; a restore tested.
- [ ] Budget alerts on every pay-as-you-go account.
- [ ] Error and uptime alerts reach you.
- [ ] Custom domain, so you can switch hosts.
