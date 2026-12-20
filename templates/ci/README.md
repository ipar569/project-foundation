# CI templates

`new-project.ps1 -Stack <name>` copies the matching file to `.github/workflows/ci.yml`
and creates the version files it relies on (`.nvmrc` and `packageManager`,
`global.json`, the `flutter:` version in `pubspec.yaml`, a Python smoke test).

| File | Stack | Also needs (from the playbook) |
|---|---|---|
| dotnet.yml | .NET | a root solution with all projects added |
| node.yml | Node/TypeScript backends and JS frontends (Next.js, Vite, Astro) | `lint`, `typecheck`, `test`, `build` scripts; `test:e2e` + `playwright.config` with `webServer` for web apps |
| python.yml | Python with uv | `pytest-cov`, `ruff`, `mypy` dev dependencies |
| flutter.yml | Flutter | nothing extra |

Missing package scripts are skipped (`--if-present`), so a fresh app is green;
add them as the app grows. Action versions were current on 2026-12-20; for
commercial repos, pin each action to a full commit SHA (Dependabot keeps pinned
SHAs updated).
