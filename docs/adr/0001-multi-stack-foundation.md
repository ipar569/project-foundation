# 0001. One multi-stack foundation with a free path for every stack

- Status: accepted
- Date: 2026-12-20

## Context

New projects kept starting from scratch, re-deciding tools, CI and conventions.
Projects vary (portfolio site, SEO-heavy listings app, offline-first mobile app),
so a single fixed stack would not fit. Budget is personal: every project must
be buildable, testable and shippable on free tiers.

## Options considered

1. **One opinionated stack template** (e.g. Next.js + Supabase only): simplest, but wrong for mobile, .NET or data projects.
2. **Several full working templates per stack**: most convenient, but every template rots as frameworks release and must be kept building.
3. **Standards and playbooks per stack, common repo templates, and official generators for app code**.

## Decision

Option 3. Shared rules (git, review, testing, security, deployment) apply to
all stacks; each stack has a playbook with the same sections; the repo
scaffolding (`templates/common`, `templates/ci`) is copied by
`scripts/new-project.ps1`; app code comes from each framework's official
generator, so it is always current. Free-tier facts live in one catalogue with
a "last checked" date.

## Consequences

- Starting a project is two steps (script, then generator) instead of one.
- Playbooks need occasional review when frameworks change; the catalogue needs
  re-checking before relying on a limit.
- A full working starter can be added later for a stack used repeatedly.

## Update 2026-12-20: trimmed to a core set

Playbooks kept: .NET, Node/TypeScript, Python, Next.js, React + Vite, Astro,
Flutter, Supabase, Firebase, and databases (PostgreSQL default, SQL Server for
Microsoft environments). Go, Java/Spring, Angular, Vue/Svelte, React Native,
desktop and PocketBase/Appwrite were removed to keep the foundation
maintainable; they remain in git history (commit f85cf1f) and can be restored
with an ADR when a project needs one.
