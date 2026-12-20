# Firebase

Google's app platform: Firestore (document database), Auth, Hosting, Cloud
Functions, Storage, Cloud Messaging (push), Analytics, Crashlytics, Remote Config.

## When to use

- Mobile apps needing push notifications, crash reporting and analytics in one place.
- Realtime, document-shaped data with offline sync on clients.
- Avoid for: relational data and reporting (joins, aggregates) — use Supabase/Postgres.
  Firebase Data Connect adds managed Postgres if you want SQL within Firebase.

## Plans: Spark vs Blaze

| | Spark (free, no card) | Blaze (pay as you go) |
|---|---|---|
| Firestore, Auth, Hosting | yes, with daily/monthly quotas | same free quotas, then billed |
| **Cloud Functions** | **not available** | yes (free monthly allowance) |
| **Cloud Storage** | **not available** (changed in 2026; Spark projects lost bucket access) | yes (free allowance) |
| Good for | practice apps using Firestore, Auth and Hosting only | anything with server code or file uploads |

Realistic Firebase apps need **Blaze**. It still costs nothing within the free
allowances: **set a budget alert** (and consider a budget-triggered function
that disables billing) on day one.

## Local setup

```powershell
pnpm add -g firebase-tools
firebase login
firebase init          # pick Firestore, Functions, Hosting, Emulators
firebase emulators:start
```

FlutterFire: `dart pub global activate flutterfire_cli; flutterfire configure`.

## Security

- **Security Rules are the security model** for Firestore and Storage. Never ship
  test-mode rules (`allow read, write: if true`).
- Enable App Check to limit abuse from non-genuine clients.

## Testing

| Level | Tools |
|---|---|
| Security rules | `@firebase/rules-unit-testing` against the emulator |
| Functions | `firebase-functions-test`, or the emulator |
| App | point the app at the Emulator Suite in tests |

## Deploy

`firebase deploy` from CI using a service account or Workload Identity
Federation. Use separate Firebase projects per environment (`firebase use --add`).
