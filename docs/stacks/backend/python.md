# Python backend

## When to use

- Data processing, ML/AI features, scraping, automation, scheduled jobs.
- Quick APIs around Python libraries.
- **Django** when you want an admin UI, auth and ORM out of the box.
- Avoid for: high-throughput APIs where typing and raw performance matter most.

## Core tools

| Need | Choice | Notes |
|---|---|---|
| Version and packages | **uv** | installs Python, manages venvs and lockfile (`uv.lock`); replaces pip/poetry/pyenv |
| API | **FastAPI** | async, Pydantic validation, OpenAPI automatically |
| Full framework | Django (+ Django REST Framework or Django Ninja) | admin, auth, migrations included |
| Database | SQLAlchemy 2 + Alembic (FastAPI); Django ORM | psycopg 3 for Postgres |
| Settings | pydantic-settings | typed environment config |
| Lint and format | **Ruff** | replaces flake8, isort, black |
| Type checking | mypy or pyright | strict on new code |
| Jobs | APScheduler, Celery (with Redis), or GitHub Actions cron for batch | |
| Data | pandas or Polars, DuckDB for local analytics | |

## Project structure (FastAPI)

```
src/myapp/
  api/          # routers
  services/     # business logic
  db/           # models, session
  main.py
tests/
alembic/
pyproject.toml
uv.lock
compose.yaml
```

## Local setup

```powershell
winget install astral-sh.uv
uv init myapp --package; cd myapp
uv add "fastapi[standard]" sqlalchemy "psycopg[binary]" alembic pydantic-settings
uv add --dev pytest pytest-cov httpx ruff mypy "testcontainers[postgres]"
..\project-foundation\scripts\new-project.ps1 -Path . -Stack python -StackLabel "Python + FastAPI"   # adds CI, AGENTS.md, ADR; also adds tests/test_smoke.py
docker compose up -d
uv run alembic upgrade head
uv run fastapi dev src/myapp/main.py
```

## Quality

- `uv run ruff check` and `uv run ruff format --check` in CI.
- `uv run mypy src` (or pyright).
- Type hints on all public functions.

## Testing

| Level | Tools |
|---|---|
| Unit | pytest, pytest-mock |
| Integration | FastAPI `TestClient` / httpx + testcontainers-python (Postgres); pytest-django for Django |
| E2E | Playwright for Python or TypeScript |

## Deploy

| | Free | Paid / commercial |
|---|---|---|
| Container | Cloud Run, Azure Container Apps free allowance; Koyeb/Render free (sleeps) | same, paid |
| Batch jobs | GitHub Actions on a schedule | Cloud Run Jobs, Azure Container Apps Jobs |
| VM | Oracle Cloud Always Free | any VPS |
| Database | Neon, Supabase | managed Postgres |

## Watch out for

- Don't mix sync DB drivers into async FastAPI routes; pick one style.
- Pin everything through `uv.lock`; commit it.
- Large ML dependencies make big images; use slim base images and multi-stage builds.
