# Go backend

## When to use

- Small, fast services; CLIs; infrastructure tools; proxies; workers.
- Cheap hosting: a single static binary with low memory use.
- Avoid for: rich domain models with lots of business rules (use .NET or Spring).

## Core tools

| Need | Choice | Notes |
|---|---|---|
| Version | latest stable Go, pinned in `go.mod` (`go` and `toolchain` lines) | |
| HTTP | standard library `net/http` (routing patterns built in since 1.22) | add chi or Echo only if needed |
| Database | **sqlc** (generates typed Go from SQL) + pgx | or GORM if you want an ORM |
| Migrations | goose or golang-migrate | |
| Config | env vars with `caarlos0/env` or `kelseyhightower/envconfig` | |
| Logging | standard `log/slog` | structured logs built in |
| Lint | golangci-lint | |
| CLI apps | cobra | |

## Project structure

```
cmd/myapp/main.go    # entry point
internal/
  http/              # handlers
  store/             # sqlc output and queries
  service/           # logic
migrations/
sqlc.yaml
compose.yaml
```

## Local setup

```powershell
winget install GoLang.Go
go mod init github.com/<you>/myapp
docker compose up -d
go run ./cmd/myapp
```

## Quality

- `gofmt` / `go vet` / `golangci-lint run` in CI.
- Errors wrapped with context: `fmt.Errorf("load order %d: %w", id, err)`.

## Testing

| Level | Tools |
|---|---|
| Unit | `testing`, table-driven tests, testify (optional) |
| Integration | `httptest` + testcontainers-go |
| E2E | Playwright |

`go test ./... -race -cover` in CI.

## Deploy

| | Free | Paid / commercial |
|---|---|---|
| Container | Cloud Run, Azure Container Apps free allowance; Koyeb free | same, paid |
| VM | Oracle Cloud Always Free (ARM: build with `GOARCH=arm64`) | any VPS |
| Binary | GitHub Releases with GoReleaser | |

Use a distroless or `scratch` base image; images are often under 20 MB.
