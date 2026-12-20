# Astro

## When to use

- Content-first sites: **portfolio**, blog, documentation, marketing and landing pages.
- Sites that should be fast and SEO-friendly with little JavaScript.
- Avoid for: app-like experiences with lots of client state (use Next.js or React + Vite).

## Core tools

| Need | Choice |
|---|---|
| Framework | Astro (latest), TypeScript strict |
| Content | Content collections (Markdown/MDX with typed frontmatter) |
| Interactive parts | "Islands": React, Svelte or Vue components with `client:*` directives |
| Styling | Tailwind CSS |
| CMS (optional) | Keystatic or Decap (git-based, free), or a headless CMS free tier |
| Docs sites | Starlight (Astro's docs theme) |
| Lint/format | Prettier with `prettier-plugin-astro`, ESLint `eslint-plugin-astro` |

## Project structure

```
src/
  content/          # blog posts, projects (Markdown/MDX)
  content.config.ts # collection schemas (Zod)
  pages/            # routes
  layouts/
  components/
public/             # static files
```

## Local setup

```powershell
pnpm create astro@latest my-site
cd my-site; pnpm astro add tailwind   # and react/mdx/sitemap as needed
..\project-foundation\scripts\new-project.ps1 -Path . -Stack node -StackLabel "Astro"   # adds CI, AGENTS.md, ADR; merges into the generated AGENTS.md
pnpm add -D @astrojs/check typescript @playwright/test
npm pkg set scripts.typecheck="astro check" scripts.test:e2e="playwright test"
pnpm dev
```

## Testing

| Level | Tools |
|---|---|
| Unit | Vitest for helpers |
| Component | Astro Container API with Vitest |
| E2E | Playwright (navigation, forms, broken links) |
| Quality | Lighthouse CI for performance and accessibility scores |

## Deploy

| | Free | Paid / commercial |
|---|---|---|
| Static (default) | **Cloudflare Workers** (static assets), Netlify, GitHub Pages (not for commercial/e-commerce sites), Firebase Hosting | same with custom domain |
| With server routes | Cloudflare (`@astrojs/cloudflare`), Netlify adapter | paid tiers |

A personal portfolio is a good fit for any of the free static hosts. Add a
custom domain (around NZ$20–40 a year) so the URL survives a host change.
