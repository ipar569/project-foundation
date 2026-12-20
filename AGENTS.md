# Working on project-foundation

This repo holds standards, stack playbooks and templates used to start other
projects. It contains no application code.

- Docs are Markdown. Keep playbooks in the shared section order listed in
  `docs/stacks/README.md`, and link new pages from that index and from
  `docs/decision-guide.md`.
- Free-tier limits belong only in `docs/free-tier-catalogue.md`. Other pages
  describe catches in words and link there. When changing a limit, check the
  provider's official page, update the source link and the "last checked" date.
- Changing a standard needs an ADR in `docs/adr/`.
- `templates/common` is copied verbatim into new repos; placeholders are
  `{{PROJECT_NAME}}`, `{{ONE_LINE_DESCRIPTION}}`, `{{STACK}}`.
- Test `scripts/new-project.ps1` by creating a project in a temporary folder
  and deleting it afterwards.
