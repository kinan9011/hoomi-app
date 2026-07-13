---
phase: 66
plan: "66-01"
subsystem: security-ops
tags: [security, crash-reporting, signing, websocket, https]
dependency_graph:
  requires: []
  provides: [SEC-01, SEC-02, SEC-04, OPS-01, PROD-01]
  affects: [lib/main.dart, lib/core/env.dart, lib/core/websocket/websocket_service.dart, android/app/build.gradle.kts]
tech_stack:
  added: [sentry_flutter ^8.13.2]
  patterns: [runZonedGuarded error zone, WebSocket sub-protocol auth, Gradle env-var signing]
key_files:
  created:
    - android/key.properties.example
    - android/SIGNING.md
  modified:
    - lib/core/websocket/websocket_service.dart
    - lib/core/env.dart
    - lib/main.dart
    - pubspec.yaml
    - pubspec.lock
    - android/app/build.gradle.kts
    - .gitignore
decisions:
  - "WebSocket auth moved from query param to protocols array — token never appears in server/proxy logs"
  - "HTTPS enforced as default; release-mode StateError thrown if plaintext URL slips through"
  - "Sentry DSN empty = graceful no-op; non-empty DSN = full crash capture including app startup"
  - "Gradle keystore: CI env vars (KEY_STORE_PATH etc.) take precedence; key.properties file is local-dev fallback"
metrics:
  duration: "~15 minutes"
  completed: "2026-06-13"
  tasks_completed: 5
  files_changed: 7
  files_created: 2
---

# Phase 66 Plan 66-01: Critical Release Blockers Summary

Auth token removed from WebSocket URI, HTTPS enforced as default, Sentry crash reporting wired with runZonedGuarded, and production keystore signing configured via environment variables.

## Requirements Addressed

### SEC-01 — WebSocket token no longer in URI query param
- **File:** `lib/core/websocket/websocket_service.dart`
- Removed `queryParameters: {'access_token': token}` from wsUri construction
- Token passed via `protocols: [token]` (WebSocket sub-protocol handshake header — not logged by proxies)
- Commit: `904c89c`
- Validation: `grep -r 'access_token' lib/core/websocket/` returns no matches

### SEC-04 — HTTPS default + release assertion
- **File:** `lib/core/env.dart`
- `DEFAULT_BASE_URL` default changed from `http://192.168.8.221:7745` to `https://hoomi-backend.kinan.me`
- Added `SENTRY_DSN` and `APP_ENV` environment entries
- Added `assertHttpsInRelease()` function — throws `StateError` in `kReleaseMode` if URL is not HTTPS
- Commit: `169de56`
- Validation: `grep 'DEFAULT_BASE_URL' lib/core/env.dart` shows `https://hoomi-backend.kinan.me`

### PROD-01 — sentry_flutter dependency
- **File:** `pubspec.yaml`
- Added `sentry_flutter: ^8.13.2` under dependencies
- `flutter pub get` resolved 4 new packages
- Commit: `a62bde3`

### OPS-01 + PROD-01 — Global error handler + Sentry
- **File:** `lib/main.dart` (full rewrite)
- `runZonedGuarded` wraps entire async body including `WidgetsFlutterBinding.ensureInitialized()`
- `FlutterError.onError` captures Flutter framework errors to Sentry
- `PlatformDispatcher.instance.onError` captures platform-layer errors to Sentry
- `SentryFlutter.init` wraps `runApp` — captures startup errors
- Empty DSN = Sentry no-ops with log message (safe for local dev)
- Commit: `aafa6fa`
- Validation: all three handlers present at lines 13, 19, 27

### SEC-02 — Production keystore signing
- **File:** `android/app/build.gradle.kts` (full rewrite)
- `signingProp()` helper reads `System.getenv(envKey)` first, `key.properties` file as fallback
- `hasReleaseKeystore` guard: if all 4 vars present → production signing config; else → debug fallback
- `isMinifyEnabled = false` (obfuscation is Phase 67 scope)
- **Created:** `android/key.properties.example` — template for local dev
- **Created:** `android/SIGNING.md` — CI environment variable documentation
- **Updated:** `.gitignore` — added `android/key.properties`, `*.jks`, `*.keystore`
- Commit: `169e625`
- Validation: `grep 'System.getenv\|hasReleaseKeystore' android/app/build.gradle.kts` matches 4 lines

## Validation Results

```
# SEC-01
grep -r 'access_token' lib/core/websocket/ → CLEAN (no matches)

# SEC-04
grep 'DEFAULT_BASE_URL' lib/core/env.dart → shows https://hoomi-backend.kinan.me

# OPS-01/PROD-01
grep -n 'runZonedGuarded\|FlutterError.onError\|PlatformDispatcher' lib/main.dart
13: runZonedGuarded
19: FlutterError.onError
27: PlatformDispatcher.instance.onError

# SEC-02
grep 'System.getenv\|hasReleaseKeystore' android/app/build.gradle.kts → 4 matches

# flutter analyze
No errors in lib/ source code.
Pre-existing test errors in test/ files are out of scope for Phase 66.
```

## Commits

| Hash | Message |
|------|---------|
| `904c89c` | fix(phase-66): remove auth token from WebSocket URI query param (SEC-01) |
| `169de56` | fix(phase-66): enforce HTTPS default and release-mode assertion (SEC-04) |
| `a62bde3` | fix(phase-66): add sentry_flutter dependency (PROD-01) |
| `aafa6fa` | fix(phase-66): add global error handler and Sentry crash reporting (OPS-01, PROD-01) |
| `169e625` | fix(phase-66): production keystore signing with env var support (SEC-02) |

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None — all implementations are wired with real behavior.

## Threat Flags

No new threat surface introduced. All changes are mitigations of existing threats registered in the plan's threat model.

## Self-Check: PASSED

- `lib/core/websocket/websocket_service.dart` — exists, no access_token query param
- `lib/core/env.dart` — exists, HTTPS default, assertHttpsInRelease present
- `lib/main.dart` — exists, runZonedGuarded + FlutterError.onError + PlatformDispatcher
- `android/app/build.gradle.kts` — exists, signingProp + hasReleaseKeystore
- `android/key.properties.example` — exists
- `android/SIGNING.md` — exists
- All 5 commits verified in git log
