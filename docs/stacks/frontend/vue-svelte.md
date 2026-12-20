# Vue / Nuxt and Svelte / SvelteKit

Two alternatives to React with a gentler learning curve. Both have a
full-stack, SEO-capable meta-framework (Nuxt, SvelteKit). Their job markets
are smaller than React's, so prefer React for portfolio-building unless you
prefer these.

## When to use

| Choose | When |
|---|---|
| **Nuxt (Vue)** | You like Vue's template syntax; SEO-heavy sites; teams coming from Laravel or classic web |
| **SvelteKit** | Small, fast apps; minimal boilerplate; solo projects |
| Plain Vue + Vite / Svelte + Vite | SPAs behind a login, same as [React + Vite](react-vite.md) |

## Core tools

| Need | Vue / Nuxt | Svelte / SvelteKit |
|---|---|---|
| Create | `pnpm create nuxt@latest` | `pnpm dlx sv create my-app` |
| State | Pinia | Svelte runes (`$state`), stores |
| Data | `useFetch` / TanStack Query (Vue) | `load` functions, TanStack Query (Svelte) |
| UI | Tailwind + shadcn-vue, Nuxt UI | Tailwind + shadcn-svelte |
| Validation | Zod | Zod (Superforms for forms) |
| Lint | `@nuxt/eslint` | `eslint-plugin-svelte` |

## Testing

| Level | Tools |
|---|---|
| Unit / component | Vitest + Vue Testing Library / `@nuxt/test-utils`; Vitest + Svelte Testing Library |
| Integration | MSW |
| E2E | Playwright |

## Deploy

Both build static or server output with adapters: Cloudflare (free tier allows
commercial use), Netlify, Vercel (Hobby is non-commercial), or a Node container
on Cloud Run / Azure Container Apps.
