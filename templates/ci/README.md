# CI templates

`new-project.ps1 -Stack <name>` copies the matching file to `.github/workflows/ci.yml`.
Each runs format/lint, build and tests on every PR and push to `main`.

Before relying on them in a commercial repo, pin each action to a full commit SHA
(Dependabot's `github-actions` entry keeps pinned SHAs updated).

| File | Stack |
|---|---|
| dotnet.yml | .NET |
| node.yml | Node/TypeScript backends and all JS frontends (Next.js, Vite, Astro, Angular, Nuxt, SvelteKit) |
| python.yml | Python with uv |
| go.yml | Go |
| java.yml | Java/Kotlin with Gradle |
| flutter.yml | Flutter |
