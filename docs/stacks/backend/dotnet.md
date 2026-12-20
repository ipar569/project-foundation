# .NET (C#)

## When to use

- Business systems with real rules: bookings, payments, approvals, multi-step workflows.
- Long-lived commercial projects where strong typing and tooling pay off.
- Clients or employers in the Microsoft/Azure ecosystem.
- Avoid for: tiny edge functions, quick data scripts (use Node or Python).

## Core tools

| Need | Choice | Notes |
|---|---|---|
| Runtime | .NET **LTS** (even-numbered: 8, 10, ...) | LTS for anything you will maintain; pin in `global.json` |
| API | ASP.NET Core Minimal APIs (or controllers for large teams) | OpenAPI built in; ProblemDetails for errors |
| Data access | EF Core with migrations; Dapper for heavy read queries | Npgsql provider for Postgres |
| Validation | FluentValidation (Apache 2.0) or built-in validation | |
| Mapping | Mapperly (source generator, free) or hand-written | AutoMapper is commercial from v15 |
| In-process messaging | Plain handler classes | MediatR is commercial from v13; you rarely need it |
| Background jobs | `BackgroundService`, Hangfire (LGPL core) or Quartz.NET | |
| Messaging between services | Wolverine, or Rebus | MassTransit v9 is commercial; v8 stays open source |
| Logging | built-in `ILogger` + OpenTelemetry; Serilog for sinks | |
| Auth | ASP.NET Core Identity, or a provider (Supabase Auth, Entra ID, Auth0, Keycloak) via JWT bearer | |
| Web UI in C# | Blazor | internal tools where everyone writes C# |
| Cloud-native local orchestration | .NET Aspire | runs API, DB and frontend together with a dashboard |
| IDE | Visual Studio Community (individuals and small teams), Rider (free for non-commercial), VS Code + C# Dev Kit | check each licence for commercial work |

**Licence check:** in 2025 MediatR, AutoMapper, MassTransit v9 and
FluentAssertions v8 moved to commercial licences. Prefer the free alternatives
above and check NuGet licences before adding a package.

## Project structure

```
src/
  MyApp.Api/            # endpoints, DI wiring, Program.cs
  MyApp.Domain/         # entities, rules; no framework references
  MyApp.Infrastructure/ # EF Core DbContext, migrations, external clients (optional; can live in Api for small apps)
tests/
  MyApp.UnitTests/
  MyApp.IntegrationTests/
Directory.Build.props   # shared settings for every project
Directory.Packages.props# Central Package Management: versions in one place
global.json             # pinned SDK
compose.yaml            # Postgres for local dev
```

Organise code inside the API by **feature** (`Features/Orders/CreateOrder.cs`),
not by technical layer. Add more projects only when a boundary is real.

`Directory.Build.props` baseline:

```xml
<Project>
  <PropertyGroup>
    <TargetFramework>net10.0</TargetFramework>
    <Nullable>enable</Nullable>
    <ImplicitUsings>enable</ImplicitUsings>
    <TreatWarningsAsErrors>true</TreatWarningsAsErrors>
    <!-- Start at minimum so generated templates build; raise to latest-recommended once clean. -->
    <AnalysisLevel>latest-minimum</AnalysisLevel>
    <EnforceCodeStyleInBuild>true</EnforceCodeStyleInBuild>
  </PropertyGroup>
</Project>
```

## Local setup

```powershell
winget install Microsoft.DotNet.SDK.10
dotnet new install xunit.v3.templates
mkdir MyApp; cd MyApp
dotnet new sln -n MyApp
dotnet new webapi -n MyApp.Api -o src/MyApp.Api
dotnet new xunit3 -n MyApp.UnitTests -o tests/MyApp.UnitTests
dotnet sln add (Get-ChildItem -Recurse -Filter *.csproj).FullName   # CI builds the root solution
..\project-foundation\scripts\new-project.ps1 -Path . -Stack dotnet -StackLabel ".NET API"   # adds CI, AGENTS.md, ADR; also writes global.json
docker compose up -d                                             # Postgres
dotnet user-secrets init --project src/MyApp.Api                 # local connection strings
# EF Core: add the packages and a DbContext before the first migration
dotnet add src/MyApp.Api package Npgsql.EntityFrameworkCore.PostgreSQL
dotnet add src/MyApp.Api package Microsoft.EntityFrameworkCore.Design
dotnet tool install -g dotnet-ef
dotnet ef migrations add Initial --project src/MyApp.Api        # after creating AppDbContext
dotnet watch --project src/MyApp.Api
```

Or start from Aspire (`dotnet new aspire-starter`) when there are several services.

## Quality

- `dotnet format --verify-no-changes` in CI, `.editorconfig` for style.
- Analyzers on and warnings as errors (above).
- Keep `Program.cs` short: extension methods per feature for registration.

## Testing

| Level | Tools |
|---|---|
| Unit | xUnit v3, Shouldly (assertions), NSubstitute (fakes), Bogus (test data) |
| Integration | `WebApplicationFactory<Program>` + Testcontainers.PostgreSql; Respawn to reset tables between tests |
| E2E | Playwright (TypeScript in the frontend repo, or Microsoft.Playwright for .NET) |
| Coverage | coverlet (`dotnet test --collect:"XPlat Code Coverage"`) |

## Deploy

| | Free | Paid / commercial |
|---|---|---|
| Container | Google Cloud Run or Azure Container Apps free monthly allowance; Koyeb/Render free (sleeps) | Cloud Run, Azure Container Apps, AWS ECS/App Runner |
| PaaS | Azure App Service F1 (limited CPU minutes, no custom domains) | Azure App Service B1 and up |
| VM | Oracle Cloud Always Free with Docker Compose | any VPS |
| Database | Neon or Supabase Postgres; Azure SQL free offer if SQL Server | Azure Database for PostgreSQL, AWS RDS |

Build a container with the SDK's built-in publishing (no Dockerfile needed):
`dotnet publish src/MyApp.Api -t:PublishContainer`. Run EF Core migrations as
a pipeline step using a migration bundle (`dotnet ef migrations bundle`).

## Watch out for

- EF Core `Include` chains causing slow queries: log SQL in development.
- Async all the way; never `.Result` or `.Wait()`.
- `DateTime` vs `DateTimeOffset`: store UTC (`timestamptz` in Postgres).
- Free App Service tiers sleep; the first request after idle is slow.
