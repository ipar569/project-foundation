# Stack playbooks

Each playbook has the same sections so they can be compared:
**When to use · Core tools · Project structure · Local setup · Quality · Testing · Deploy (free and paid) · Watch out for.**

| Area | Playbooks |
|---|---|
| Backend | [.NET (C#)](backend/dotnet.md) · [Node / TypeScript](backend/node-typescript.md) · [Python](backend/python.md) · [Go](backend/go.md) · [Java / Kotlin + Spring](backend/java-spring.md) |
| Frontend | [Next.js](frontend/nextjs.md) · [React + Vite](frontend/react-vite.md) · [Astro](frontend/astro.md) · [Angular](frontend/angular.md) · [Vue / Nuxt and SvelteKit](frontend/vue-svelte.md) |
| Mobile and desktop | [Flutter](mobile-desktop/flutter.md) · [React Native + Expo](mobile-desktop/react-native-expo.md) · [Desktop (Tauri, Electron, .NET)](mobile-desktop/desktop.md) |
| Backend as a service | [Supabase](baas/supabase.md) · [Firebase](baas/firebase.md) · [PocketBase and Appwrite](baas/pocketbase-appwrite.md) |
| Data | [Databases](databases.md) |

Versions: always use the current **LTS** (or latest stable when there is no LTS)
at project start, and pin it in the repo. Playbooks name major versions only
where it matters; check the official site when starting.

To add a stack, copy an existing playbook, keep the section headings, and link
it from the table above and from the [decision guide](../decision-guide.md).
