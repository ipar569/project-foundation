# Angular

## When to use

- Large enterprise apps, big teams, long lifetimes, many forms.
- Teams that want one opinionated framework (routing, forms, HTTP, DI built in).
- Common pairing with .NET or Spring in enterprises.
- Avoid for: small sites and SEO-first public sites (possible with SSR, but Next/Astro are simpler).

## Core tools

| Need | Choice |
|---|---|
| Framework | Angular (latest), standalone components, signals, TypeScript strict |
| CLI | Angular CLI (`ng`) |
| State | Signals; NgRx SignalStore for larger shared state |
| UI | Angular Material, or Tailwind CSS with PrimeNG / Spartan |
| Forms | Reactive forms (typed) |
| API client | Generated from OpenAPI (orval Angular output or openapi-generator `typescript-angular`) |
| SSR (if needed) | Angular SSR (`ng add @angular/ssr`) |
| Lint | angular-eslint, Prettier |

## Local setup

```powershell
pnpm add -g @angular/cli
ng new my-app --style=scss --ssr=false
cd my-app; ng serve
```

Use `proxy.conf.json` to reach the local API without CORS.

## Testing

| Level | Tools |
|---|---|
| Unit / component | The CLI's current default runner (Vitest in recent versions; check `ng new` output) + Angular Testing Library |
| HTTP | `HttpTestingController`, or MSW |
| E2E | Playwright |

## Deploy

Static build (`ng build`) to Cloudflare Pages, Firebase Hosting or Azure
Static Web Apps; SSR builds as a Node container on Cloud Run or Azure
Container Apps. Same free/paid options as [React + Vite](react-vite.md).
