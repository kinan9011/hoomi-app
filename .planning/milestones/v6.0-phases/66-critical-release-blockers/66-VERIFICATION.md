---
phase: 66-critical-release-blockers
verified: 2026-06-13T20:23:00Z
status: human_needed
score: 5/5 must-haves verified
overrides_applied: 0
human_verification:
  - test: "Confirm no token leaks in WebSocket upgrade logs under a proxy/load balancer"
    expected: "No auth token visible in server-side access logs or proxy headers"
    why_human: "Protocols array auth requires server-side confirmation that the token arrives via Sec-WebSocket-Protocol header, not the URL — cannot verify server behavior with grep"
  - test: "Build a release APK with CI env vars set (KEY_STORE_PATH, STORE_PASSWORD, KEY_ALIAS, KEY_PASSWORD) and confirm it is signed with the production keystore"
    expected: "apksigner verify --verbose app-release.apk shows production cert fingerprint, not debug cert"
    why_human: "Gradle signing config correctness requires an actual build with a real keystore — grep only confirms the code path exists"
  - test: "Trigger an unhandled exception in a release build and confirm it appears in Sentry"
    expected: "Exception visible in Sentry dashboard with correct environment tag and stack trace"
    why_human: "Sentry integration requires a live DSN and an actual crash event — cannot verify end-to-end with static analysis"
---

# Phase 66: Critical Release Blockers — Verification Report

**Phase Goal:** The app is safe to submit to production stores — auth tokens are never logged, the release build is signed with a production keystore, all API traffic uses HTTPS, and every unhandled error reaches a crash reporter.
**Verified:** 2026-06-13T20:23:00Z
**Status:** human_needed
**Re-verification:** No — initial verification

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | SEC-01: Auth token never appears in WebSocket URI or logs | VERIFIED | `wsUri` built without `queryParameters`; token passed as `protocols: [token]` (line 86); log prints bare URI (line 81) |
| 2 | SEC-02: Release build reads signing config from env vars with key.properties fallback | VERIFIED | `signingProp()` calls `System.getenv(envKey)` first (line 20); `hasReleaseKeystore` guard present (line 26); debug fallback only when all 4 vars absent |
| 3 | SEC-04: DEFAULT_BASE_URL defaults to HTTPS; `assertHttpsInRelease()` enforces it | VERIFIED | `defaultValue: 'https://hoomi-backend.kinan.me'` (env.dart line 12); `assertHttpsInRelease()` defined at line 118 using `kReleaseMode`; called from `main()` line 17 |
| 4 | OPS-01: `runZonedGuarded`, `FlutterError.onError`, `PlatformDispatcher.instance.onError` all present | VERIFIED | main.dart line 13 (`runZonedGuarded`), line 19 (`FlutterError.onError`), line 27 (`PlatformDispatcher.instance.onError`) |
| 5 | PROD-01: `sentry_flutter` in pubspec; `SentryFlutter.init` called; DSN from `environment['SENTRY_DSN']` | VERIFIED | pubspec.yaml line 56 (`sentry_flutter: ^8.13.2`); main.dart line 36 (`SentryFlutter.init`); DSN read from `environment['SENTRY_DSN']` at line 32 |

**Score:** 5/5 truths verified

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/core/websocket/websocket_service.dart` | Token via protocols, not query param | VERIFIED | Lines 76-87: URI has no queryParameters; `protocols: [token]` passed to `WebSocketChannel.connect` |
| `lib/core/env.dart` | HTTPS default + `assertHttpsInRelease()` | VERIFIED | defaultValue is `'https://hoomi-backend.kinan.me'`; function exists lines 118-128 |
| `lib/main.dart` | runZonedGuarded + error handlers + SentryFlutter.init | VERIFIED | All present at lines 13, 19, 27, 36 |
| `android/app/build.gradle.kts` | System.getenv() reading + hasReleaseKeystore guard | VERIFIED | Lines 19-26 implement signingProp() and hasReleaseKeystore |
| `pubspec.yaml` | `sentry_flutter: ^8.13.2` | VERIFIED | Line 56 confirmed |

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `main.dart` | `assertHttpsInRelease()` | direct call line 17 | WIRED | Called before runApp |
| `main.dart` | `SentryFlutter.init` | line 36, DSN from environment | WIRED | DSN sourced from `environment['SENTRY_DSN']` |
| `main.dart` | `FlutterError.onError` | line 19 assignment | WIRED | Routes to `Sentry.captureException` |
| `main.dart` | `PlatformDispatcher.instance.onError` | line 27 assignment | WIRED | Routes to `Sentry.captureException`, returns true |
| `runZonedGuarded` zone handler | `Sentry.captureException` | line 52 | WIRED | Zone errors forwarded to Sentry |
| `websocket_service.dart` connect() | `WebSocketChannel.connect` | line 86 with protocols | WIRED | No query params in URI construction |
| `build.gradle.kts` signingProp() | `System.getenv()` | line 20 | WIRED | Env vars read before key.properties fallback |

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| `lib/core/env.dart` | 54 | `'ENABLE_CRASH_REPORTING': false` | Warning | Feature flag set to false; but Sentry is wired directly without checking this flag — the flag is currently dead code and does not gate Sentry. Inconsistency but not a blocker. |

No `TBD`, `FIXME`, or `XXX` markers found in any modified file. No stub implementations found.

### SEC-02 Fallback Behavior — Noted

The `build.gradle.kts` falls back to `signingConfigs.getByName("debug")` when keystore env vars are absent. This is intentional (documented in the plan for local dev and fork PRs). However it means a misconfigured CI pipeline silently produces a debug-signed release APK without any build failure. This is a WARNING-level concern: the plan accepted this trade-off explicitly, but it requires CI pipeline validation by a human to confirm env vars are always injected on release builds.

### Human Verification Required

**1. WebSocket sub-protocol auth — server-side confirmation**

**Test:** Connect to the backend WebSocket endpoint from a release build and inspect server access logs or a proxy (e.g., nginx, AWS ALB) to confirm the token arrives via `Sec-WebSocket-Protocol` header and not the URL path or query string.
**Expected:** Server logs show no token in the request URI; WebSocket upgrade succeeds.
**Why human:** Static analysis confirms the client sends the token via the protocols array. Server-side acceptance of sub-protocol auth and absence of token in logs cannot be verified without a live connection.

**2. Release APK signing — production keystore verification**

**Test:** Run `flutter build apk --release` in CI with `KEY_STORE_PATH`, `STORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD` set. Run `apksigner verify --verbose --print-certs app-release.apk` and confirm the certificate fingerprint matches the production keystore, not the debug keystore.
**Expected:** APK is signed with the production cert; Play Store upload succeeds.
**Why human:** The Gradle code path is correct, but correctness of the actual keystore file, alias, and passwords requires a real build with real credentials.

**3. Sentry crash capture — end-to-end**

**Test:** Build with a valid `SENTRY_DSN` (staging project). Trigger a test exception (e.g., `throw Exception('test')` in a button handler). Confirm the event appears in the Sentry dashboard with the correct `environment` tag and a readable stack trace.
**Expected:** Exception visible in Sentry within 30 seconds with Dart stack trace.
**Why human:** `SentryFlutter.init` is wired correctly in code, but end-to-end delivery requires a live DSN, network access, and Sentry project configuration.

### Gaps Summary

No gaps. All 5 success criteria are implemented correctly in the actual code — not just claimed in SUMMARY.md. The 3 human verification items are operational/infrastructure checks that require a live environment, not code deficiencies.

---

_Verified: 2026-06-13T20:23:00Z_
_Verifier: Claude (gsd-verifier)_
