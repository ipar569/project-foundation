# Desktop apps

## Which framework

| Choose | When | Size and memory |
|---|---|---|
| **Flutter desktop** | Already using Flutter for mobile; consistent custom UI | medium |
| **Tauri** | Web UI (React, Svelte, etc.) with a Rust core; small installers | small (uses the OS web view) |
| **Electron** | Web UI needing full Node.js and consistent Chromium (VS Code, Slack style) | large |
| **.NET: WPF / WinUI 3** | Windows-only, C# team, line-of-business apps | medium |
| **.NET MAUI / Avalonia** | C# across Windows and macOS (Avalonia also Linux) | medium |

## Testing

- Unit tests in the framework's language (Vitest, xUnit, `flutter_test`, `cargo test`).
- E2E: Playwright for Electron; WebdriverIO for Tauri; `integration_test` for Flutter; Appium/WinAppDriver or FlaUI for WPF.

## Delivery

| Channel | Cost | Notes |
|---|---|---|
| GitHub Releases | free | attach installers; auto-update with Tauri updater, electron-updater, Velopack (.NET) |
| winget | free | submit a manifest pointing at your release |
| Microsoft Store | free for individual developers (company accounts pay a one-time fee) | Store handles updates and trust |
| Mac App Store / notarised macOS builds | Apple Developer Program (yearly) | unsigned builds trigger Gatekeeper warnings |
| Code signing on Windows | paid certificate, or Azure Trusted Signing (low monthly cost) | unsigned installers show SmartScreen warnings |
