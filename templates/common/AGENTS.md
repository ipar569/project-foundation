# Working on {{PROJECT_NAME}}

<!-- Rules and commands for AI assistants and new contributors. Keep it short and current. -->

{{ONE_LINE_DESCRIPTION}}

Stack: {{STACK}} (decision recorded in `docs/adr/0001-stack.md`).
Standards: follow [docs/standards.md](docs/standards.md) (a digest of the
project-foundation standards) unless an ADR here says otherwise.
Foundation: `{{FOUNDATION_REF}}`. To pick up later template changes, diff the
foundation's `templates/` between that commit and its latest.

## Commands

Run from the repo root:

```
# install
# start local services (e.g. docker compose up -d / supabase start)
# run the app
# format and lint
# test
# build
```

## Structure and boundaries

- `src/...`: <!-- what lives where, and what must not depend on what -->
- `tests/...`:
- `docs/adr/`: decisions; add one for any hard-to-reverse choice.

## Rules

- Every change goes through a PR to `main`; CI must pass.
- New logic has tests; bug fixes include a test that fails without the fix.
- Integration tests use a real database (Testcontainers or the local BaaS stack), never production.
- No secrets in code, logs or test fixtures; use `.env` (gitignored) and keep `.env.example` current.
- Don't add dependencies without checking licence and maintenance.
- Report the exact commands run and their results; never claim unverified behaviour works.
- Deploying to production, running production migrations and publishing to stores need the owner's explicit approval.
