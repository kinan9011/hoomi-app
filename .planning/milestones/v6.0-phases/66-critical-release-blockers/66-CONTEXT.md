# Phase 66: Critical Release Blockers — Context

**Gathered:** 2026-06-13
**Status:** Ready for planning
**Mode:** Auto-generated (autonomous --auto mode)

<domain>
## Phase Boundary

Make the app safe to submit to production stores — auth tokens are never logged, the release build is signed with a production keystore, all API traffic uses HTTPS, and every unhandled error reaches a crash reporter.

**Requirements:** SEC-01, SEC-02, SEC-04, OPS-01, PROD-01

</domain>

<decisions>
## Implementation Decisions

### SEC-01: Remove token from WebSocket URI
Use `Authorization` header via sub-protocol or first-message auth instead of query param. Log sanitized URI (no query parameters).

### SEC-02: Production keystore signing
Gradle reads keystore config from environment variables (`KEY_ALIAS`, `KEY_PASSWORD`, `STORE_PASSWORD`, `KEY_STORE_PATH`). Locally falls back gracefully; CI injects secrets. Document in README.

### SEC-04: HTTPS enforcement
`lib/core/env.dart` sets default API URL to `https://hoomi-backend.kinan.me`. Add release-mode assertion that throws `StateError` if URL scheme ≠ `https`.

### OPS-01: Global error handler
Wrap entire `main()` async body in `runZonedGuarded`. Set `FlutterError.onError` and `PlatformDispatcher.instance.onError` to forward to crash reporter (Sentry).

### PROD-01: Sentry crash reporting
Add `sentry_flutter` to `pubspec.yaml`. Inject DSN via `--dart-define=SENTRY_DSN`. Empty DSN = Sentry no-ops (safe for local dev). `SentryFlutter.init` wraps `runApp`.

</decisions>

<code_context>
## Existing Code Insights

- WebSocket token exposed: `lib/core/websocket/websocket_service.dart:79,82` — token in query param
- Release signing: `android/app/build.gradle.kts:37` — uses debug keystore
- Default API URL: `lib/core/env.dart` — currently `http://192.168.x.x` or similar
- Entry point: `lib/main.dart` — currently bare `runApp()`

</code_context>

<specifics>
## Specific Ideas

- Keep WebSocket auth backward-compatible: send token as first message after connect (server already documents sub-protocol auth per audit)
- Sentry environment: pass `--dart-define=ENV=dev|staging|prod` alongside DSN
- Keystore: do NOT commit keystore file; add `*.jks` and `*.keystore` to `.gitignore` if not already

</specifics>
