# Flutter

## When to use

- One codebase for Android, iOS, and optionally Windows, macOS, Linux and web.
- Apps with custom, consistent UI; offline-first apps.
- Avoid for: SEO-dependent web apps (Flutter web is for app-like experiences, not content).

## Core tools

| Need | Choice |
|---|---|
| SDK | Flutter stable, pinned (`.flutter-version` or FVM) |
| State | Riverpod, or Bloc for strict event-driven teams |
| Navigation | go_router |
| Local database | Drift (SQLite, typed queries, migrations) |
| Backend | Supabase (`supabase_flutter`) or Firebase (FlutterFire) |
| Models / JSON | freezed + json_serializable (build_runner) |
| Lint | `flutter_lints` or `very_good_analysis` |
| Over-the-air updates | Shorebird (free tier available; check limits) |

## Project structure

```
lib/
  app/        # widgets, theme, routing
  domain/     # pure Dart models and rules (no Flutter imports)
  data/       # local db, remote clients, repositories
test/         # unit and widget tests
integration_test/
```

## Local setup

```powershell
# install Flutter (or FVM), Android Studio for the Android SDK and emulator
flutter doctor
flutter create my_app --org nz.example; cd my_app
..\project-foundation\scripts\new-project.ps1 -Path . -Stack flutter -StackLabel "Flutter"   # adds CI, AGENTS.md, ADR; pins the Flutter version in pubspec.yaml for CI
flutter pub get
flutter run
```

iOS builds need a Mac (or a cloud Mac: Codemagic's free minutes cover personal
accounts).

## Testing

| Level | Tools |
|---|---|
| Unit | `flutter_test` / `package:test`, mocktail |
| Widget | `flutter_test` (`testWidgets`), golden tests for visual checks |
| Integration / E2E | `integration_test` on emulators; **Patrol** or **Maestro** for native dialogs and permissions |
| Backend | Supabase local stack or Firebase Emulator Suite |

## Deploy and deliver

| Target | Free | Paid |
|---|---|---|
| Android | APK/AAB via GitHub Releases; Firebase App Distribution for testers | Google Play (one-time developer fee) |
| iOS | none (signing needs the Apple Developer Program) | Apple Developer Program (yearly), TestFlight, App Store |
| Windows | MSIX via GitHub Releases; Microsoft Store (free for individual developers) | code-signing certificate |
| Web | Firebase Hosting, Cloudflare Workers (static assets) | |
| CI builds | GitHub Actions (Android, Windows, Linux); Codemagic free macOS minutes for iOS | Codemagic paid, GitHub macOS runners |
