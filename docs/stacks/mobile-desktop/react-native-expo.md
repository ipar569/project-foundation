# React Native + Expo

## When to use

- Mobile apps built by a React/TypeScript developer or team; share logic with a React web app.
- Apps that benefit from over-the-air JavaScript updates.
- Avoid for: heavy custom graphics (Flutter or native are smoother).

## Core tools

| Need | Choice |
|---|---|
| Framework | Expo (latest SDK) with React Native, TypeScript strict |
| Routing | Expo Router (file-based) |
| Server state | TanStack Query |
| Styling | NativeWind (Tailwind for RN) or StyleSheet |
| Local data | expo-sqlite (with Drizzle), MMKV for key-value |
| Backend | Supabase, Firebase (React Native Firebase), or your API |
| Builds and updates | EAS Build, EAS Update |

## Local setup

```powershell
pnpm create expo-app@latest my-app
cd my-app; pnpm expo start     # scan the QR code with Expo Go, or press a for Android emulator
```

Use a **development build** (`eas build --profile development`) once you add
native modules that Expo Go does not include.

## Testing

| Level | Tools |
|---|---|
| Unit / component | Jest (`jest-expo`) + React Native Testing Library |
| Integration | MSW |
| E2E | **Maestro** (YAML flows, free CLI) |

## Deploy and deliver

| | Free | Paid |
|---|---|---|
| Builds | EAS free plan (limited builds per month, slower queue); or build locally / on GitHub Actions | EAS Starter / Production |
| OTA updates | EAS Update free plan (limited monthly active users) | paid EAS tiers |
| Stores | Android APK direct; Google Play (one-time fee) | Apple Developer Program (yearly) for iOS |
