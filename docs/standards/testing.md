# Testing

## Levels

| Level | Proves | Uses |
|---|---|---|
| **Unit** | one function or class works | fakes for dependencies |
| **Integration** | code works with real infrastructure | real database in Docker (Testcontainers) or the BaaS local emulator |
| **E2E** | a user journey works end to end | the whole app in a browser or on a device |

Many unit tests, a solid layer of integration tests, a few E2E tests for the
journeys that make money or lose data.

## Rules

- New logic gets tests; a bug fix gets a test that fails without the fix.
- Backend integration tests use the **same database engine as production**, never in-memory fakes.
  Frontend tests mock the API with MSW; real-backend coverage comes from E2E.
- BaaS projects test against `supabase start` or the Firebase Emulator Suite, never production.
- Tests create their own data; no real customer data in fixtures.
- Flaky tests are bugs: fix or quarantine within a week.
- Coverage is a signal, not a target.

## Tools per stack

| Stack | Unit | Integration | E2E |
|---|---|---|---|
| **.NET** | xUnit v3, Shouldly, NSubstitute | `WebApplicationFactory` + Testcontainers | Playwright |
| **Node / TypeScript** | Vitest | Vitest + Testcontainers | Playwright |
| **Python** | pytest | httpx `TestClient` + testcontainers-python | Playwright |
| **Next.js / React / Astro** | Vitest + Testing Library | Vitest + MSW | Playwright |
| **Flutter** | `flutter_test`, mocktail | `integration_test` | `integration_test` on emulator, or Patrol |
| **Supabase** | pgTAP (`supabase test db`) for functions and RLS | local stack | via the app |
| **Firebase** | functions test SDK | Emulator Suite + rules-unit-testing | via the app |

Playwright for all web E2E: free, multi-browser, works whatever the backend is.

## In CI

Unit and integration on every PR (GitHub's Ubuntu runners have Docker). E2E on
every PR for commercial projects, otherwise on merge or nightly. Upload
Playwright traces when a test fails.
