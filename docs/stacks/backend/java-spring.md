# Java / Kotlin + Spring Boot

## When to use

- Enterprise clients already on the JVM (banking, insurance, government).
- Large systems with many integrations, where Spring's ecosystem saves work.
- Avoid for: small solo projects; it is heavier to run and host than the alternatives.

## Core tools

| Need | Choice | Notes |
|---|---|---|
| JDK | Eclipse Temurin **LTS** (17, 21, 25, ...) | free builds; Oracle JDK has licence conditions |
| Language | Java, or Kotlin for more concise code | |
| Framework | Spring Boot (latest), via start.spring.io | |
| Build | Gradle (Kotlin DSL) or Maven | commit the wrapper (`gradlew`, `mvnw`) |
| Data | Spring Data JPA, or jOOQ for SQL-first | Flyway or Liquibase for migrations |
| Validation | Bean Validation (`jakarta.validation`) | |
| Auth | Spring Security with OAuth2 resource server (JWT) | Keycloak for self-hosted identity |
| Docs | springdoc-openapi | |
| Format and lint | Spotless (google-java-format / ktlint), Error Prone or Checkstyle | |
| IDE | IntelliJ IDEA (the free edition covers most needs), VS Code Java pack | |

## Project structure

Package by feature: `com.example.app.orders`, `com.example.app.customers`,
each with its controller, service, repository and entities.

## Local setup

```powershell
winget install EclipseAdoptium.Temurin.21.JDK
# generate at https://start.spring.io (Web, Data JPA, Validation, PostgreSQL, Flyway, Testcontainers)
docker compose up -d     # or use Spring Boot's Docker Compose support, which starts compose.yaml automatically
./gradlew bootRun
```

## Testing

| Level | Tools |
|---|---|
| Unit | JUnit 5, AssertJ, Mockito (MockK for Kotlin) |
| Integration | `@SpringBootTest` + Testcontainers (`@ServiceConnection`) |
| E2E | Playwright (Java or TypeScript) |

## Deploy

| | Free | Paid / commercial |
|---|---|---|
| Container | Cloud Run or Azure Container Apps free allowance (watch memory: give it 512 MB+) | same, paid; AWS ECS |
| VM | Oracle Cloud Always Free | any VPS |

Build images without a Dockerfile: `./gradlew bootBuildImage`. Consider
GraalVM native images or Spring's class-data sharing for faster cold starts on
scale-to-zero platforms.
