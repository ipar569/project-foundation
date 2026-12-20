# Security baseline

## Secrets

- Never commit secrets. `.env` is gitignored; gitleaks runs in CI.
- Hosted secrets live in the platform's secret store; CI deploys with OIDC where supported.
- A leaked secret is rotated immediately; deleting the commit is not enough.
- Browser/app keys (Supabase publishable key, formerly "anon"; Firebase config) are public by design:
  security comes from **Row Level Security** or **Security Rules**, enabled on
  every table or collection before launch. Supabase secret keys (formerly "service_role") and admin keys stay server-side.

## Application

- Validate all input at the boundary (Zod, FluentValidation, Pydantic).
- Authorise every endpoint and every row.
- Use the framework's auth or a managed provider; never roll your own.
- Parameterised queries only; HTTPS everywhere; rate-limit sign-in and expensive endpoints.
- Don't log tokens, passwords or personal data.

## Dependencies

Dependabot on; check licence and maintenance before adding a package (several
.NET libraries went commercial in 2025: see the [.NET playbook](../stacks/backend/dotnet.md)).

## Personal data (commercial)

Collect the minimum, publish a privacy policy (NZ Privacy Act 2020; GDPR for EU
users), support account deletion, and test backup restores.
