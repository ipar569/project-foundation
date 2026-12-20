# Testing

## Levels

| Level | What it proves | Speed | Talks to |
|---|---|---|---|
| **Unit** | One function or class behaves correctly | milliseconds | nothing real; fakes for dependencies |
| **Integration** | Your code works with real infrastructure: database, HTTP pipeline, queues | seconds | real database in Docker (Testcontainers) or a local emulator |
| **Contract / API** | The API matches what clients expect | seconds | the running API, against its OpenAPI spec |
| **End-to-end (E2E)** | A user journey works through the real UI and backend | seconds to minutes | the whole app, in a browser or on a device |

Shape: many unit tests, a solid layer of integration tests, a handful of E2E
tests covering the journeys that make money or lose data (sign-up, checkout,
the core workflow).

## Rules

- New logic gets unit tests. A bug fix gets a test that fails without the fix.
- Integration tests use a **real database** of the same engine as production,
  started by Testcontainers or Docker Compose. In-memory fakes hide real bugs
  (SQL differences, constraints, transactions).
- For BaaS projects, test against the local emulator: `supabase start` or the
  Firebase Emulator Suite. Never test against the production project.
- Tests are independent: each creates its own data, none rely on order.
- No real customer data in fixtures. Generate it (Bogus, Faker).
- Flaky tests are bugs: fix or quarantine within a week, never ignore.
- Coverage is a signal, not a goal. Watch for untested critical code rather
  than chasing a percentage. Report it in CI.

## Tools per stack

| Stack | Unit | Integration | E2E |
|---|---|---|---|
| **.NET** | xUnit v3, Shouldly, NSubstitute | `WebApplicationFactory` + Testcontainers; Respawn to reset data | Playwright (TS or .NET) |
| **Node / TypeScript** | Vitest | Vitest + Supertest (or `app.request` in Hono) + Testcontainers | Playwright |
| **Python** | pytest | pytest + httpx `TestClient` + testcontainers-python | Playwright (Python or TS) |
| **Go** | `testing` + testify | `httptest` + testcontainers-go | Playwright |
| **Java / Kotlin** | JUnit 5, AssertJ, Mockito | `@SpringBootTest` + Testcontainers | Playwright |
| **React / Next.js / Vue / Svelte** | Vitest + Testing Library | Vitest + MSW (mock the API at network level) | Playwright |
| **Angular** | Vitest or Jest (check the current CLI default) + Testing Library | MSW or `HttpTestingController` | Playwright |
| **Astro** | Vitest for logic | Container API for components | Playwright |
| **Flutter** | `flutter_test` | `integration_test` package; mocktail for fakes | `integration_test` on emulator, or Patrol / Maestro |
| **React Native (Expo)** | Jest + React Native Testing Library | MSW | Maestro |
| **Supabase** | pgTAP for database functions and RLS policies (`supabase test db`) | local stack via `supabase start` | through the app's E2E |
| **Firebase** | Functions unit tests with the test SDK | Emulator Suite + `@firebase/rules-unit-testing` for security rules | through the app's E2E |

**Why Playwright for all web E2E:** free, fast, runs Chromium, Firefox and
WebKit, has a test generator (`npx playwright codegen`), traces for debugging,
and works whatever the backend language is.

## Running in CI

- Unit and integration tests on every PR. GitHub's Ubuntu runners have Docker,
  so Testcontainers works there without extra setup.
- E2E on every PR for commercial projects; for others, on merge to `main` or nightly.
- Upload Playwright traces and screenshots as artifacts when a test fails.
- Mobile E2E on emulators is slow; run it nightly or before release.
