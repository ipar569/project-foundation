# Security baseline

Applies to every project. Commercial projects must meet all of it; practice
projects should still follow the secrets rules.

## Secrets

- Never commit secrets. `.env` files are gitignored; `.env.example` documents names only.
- Secret scanning runs in CI (gitleaks) and GitHub push protection is on where available.
- Hosted secrets live in the platform's secret store (GitHub Actions secrets,
  Vercel/Netlify/Cloudflare env vars, Azure Key Vault, Google Secret Manager).
- CI deploys to clouds with **OIDC federation** where supported, so there are no
  long-lived cloud keys in GitHub.
- A leaked secret is rotated immediately; deleting the commit is not enough.

## Client-side keys

- Keys that ship to browsers or apps (Supabase anon/publishable key, Firebase
  web config) are **public by design**. Security comes from Row Level Security
  (Supabase) or Security Rules (Firebase), which must be enabled on every table
  or collection before going live.
- Service-role or admin keys never go to a client or a public repo.

## Application

- Validate all input at the boundary (Zod, FluentValidation, Pydantic, Bean Validation).
- Authorise every endpoint and every row: "who is calling, and may they touch *this* record?"
- Use the framework's auth or a managed provider. Never write password hashing or session handling yourself.
- Parameterised queries only (ORMs do this; watch raw SQL).
- Security headers and HTTPS everywhere; platforms handle TLS certificates.
- Don't log tokens, passwords or personal data.
- Rate-limit sign-in, sign-up and any expensive endpoint.

## Dependencies

- Dependabot or Renovate on; review and merge security updates promptly.
- Check a new dependency's licence, maintenance and download count before adding it.
  Several popular libraries have moved to commercial licences (see the stack playbooks).

## Personal data (commercial projects)

- Know what personal data you store and why; collect the minimum.
- Have a privacy policy if the public can sign up. In New Zealand the
  Privacy Act 2020 applies; the EU's GDPR applies if you target EU users.
- Support account deletion.
- Backups are encrypted (managed providers do this) and restores are tested.
