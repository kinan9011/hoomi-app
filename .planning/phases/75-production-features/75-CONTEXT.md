# Phase 75: Production Features - Context

**Gathered:** 2026-06-14
**Status:** Ready for planning

<domain>
## Phase Boundary

The app gains production-grade operational capabilities: analytics events fire behind a feature flag, push notifications handle all three delivery states, a force-update gate blocks stale clients, offline state surfaces as a persistent banner with GET caching, all Dio calls carry cancel tokens for clean disposal, and the App Store iOS URL is parameterizable via dart-define.

Requirements: PROD-02, PROD-03, PROD-06, PROD-08, OPS-02, OPS-03, OPS-04

</domain>

<decisions>
## Implementation Decisions

### Analytics SDK (PROD-02)
- **D-01:** Use `firebase_analytics` as the backing SDK, wrapped behind an `AnalyticsService` abstraction (`lib/core/analytics/analytics_service.dart`) — allows swapping the SDK without touching feature code.
- **D-02:** Guard initialization with `Env.enableAnalytics` (already `false` by default). Add `String.fromEnvironment('ENABLE_ANALYTICS', defaultValue: 'false')` support so CI/release builds can enable it via `--dart-define=ENABLE_ANALYTICS=true`.
- **D-03:** Track: screen views (via `NavigatorObserver` / GoRouter listener), login, item create, scan. These are the three key actions named in REQUIREMENTS.md.
- **D-04:** Firebase requires `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) at **build time** — Gradle/Xcode plugins validate these files during compilation, before any Dart code runs. Dummy placeholder files with no real credentials MUST be committed to `android/app/` and `ios/Runner/`. Dart guards (`Env.enableAnalytics=false`) prevent actual SDK calls at runtime; real credentials are injected via CI secrets for production builds.

### Push Notifications (PROD-03)
- **D-05:** Use `firebase_messaging` + `flutter_local_notifications`. Full three-state handling: foreground (show local notification), background (handled by FCM background handler), terminated (launch to correct screen).
- **D-06:** `NotificationService` class at `lib/core/notifications/notification_service.dart` — initialized in `main.dart`, wires both FCM and local notification channels.
- **D-07:** FCM token registration: after successful login, `AuthController` calls `NotificationService.registerFcmToken(userId)` which POSTs to `/api/v1/devices/register` (or equivalent backend endpoint).
- **D-08:** Permission request on first launch only — use `shared_preferences` to track whether permission was already requested. Skip re-prompting.
- **D-09:** Same Firebase dependency caveat as analytics — must compile without config files when feature is ungated.

### Offline Detection + GET Caching (PROD-08 / OPS-03)
- **D-10:** Re-add `connectivity_plus` to `pubspec.yaml` (removed in phase 74 for CQ-03; OPS-03 accepts "actively used" — PROD-08 requires active use, so re-adding satisfies both).
- **D-11:** Add `dio_cache_interceptor` for GET request caching on connectivity loss.
- **D-12:** `ConnectivityService` at `lib/core/network/connectivity_service.dart` — watches `Connectivity().onConnectivityChanged`, exposes `Stream<bool> isOnline`.
- **D-13:** `NetworkBanner` widget wraps the root scaffold — shows a persistent red/amber banner "No internet connection" when offline, hides when reconnected. Inject it in `lib/core/app.dart` around `MaterialApp.router`.

### Force-Update Gate (PROD-06)
- **D-14:** Add `package_info_plus`; replace `Env.appVersion = '1.0.0'` (static const) with runtime value from `PackageInfo.fromPlatform().version`.
- **D-15:** On app startup (before routing), call `GET /api/v1/app/min-version` — response JSON `{ "min_version": "X.Y.Z" }`. Compare semantic version. If current < min: show blocking `ForceUpdateDialog` with App Store links. If same or greater: proceed normally.
- **D-16:** `ForceUpdateDialog` is non-dismissable (no back button, no outside tap). Shows "Update Required" title, version info, and buttons for App Store / Play Store.
- **D-17:** Wrap version check in try/catch — network failure should NOT block launch. Only block if backend explicitly returns a newer min_version.

### Cancel Token Sweep (OPS-02)
- **D-18:** Every `StateNotifier` / `AsyncNotifier` / `Notifier` controller in `lib/features/` gets a `_cancelToken = CancelToken()` field, created in constructor and cancelled in `ref.onDispose()`.
- **D-19:** All Dio calls in those controllers pass `cancelToken: _cancelToken`. Controllers that share a repository pattern pass the token through to the repository method signature.
- **D-20:** Scope: all controllers that make HTTP calls. Read-only providers and pure state holders are excluded.

### App Store URL Parameterization (OPS-04)
- **D-21:** Change `Env.appStoreUrlIos` from a hardcoded string to `String.fromEnvironment('APP_STORE_ID_IOS', defaultValue: 'id000000000')` embedded in the URL. Keep the `id000000000` default as a clear placeholder.
- **D-22:** Android Play Store URL already contains real package ID `com.swovo.hoomi` — no change needed.

### Claude's Discretion
- Firebase package versions: use latest stable at time of implementation.
- `dio_cache_interceptor` cache store: use in-memory store (`MemCacheStore`) — no disk I/O complexity for this phase.
- Notification channel IDs: use `'hoomi_general'` as the default Android channel.
- Version comparison: use simple semver string comparison (split on `.`, compare numerically per segment) — no need for a semver package.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Phase Spec
- `.planning/ROADMAP.md` §"Phase 75: Production Features" — goal, success criteria, plan list
- `.planning/REQUIREMENTS.md` §"Production Features", §"Operations" — PROD-02, PROD-03, PROD-06, PROD-08, OPS-02, OPS-03, OPS-04 full text

### Core Infrastructure
- `lib/core/env.dart` — `Env` class; add `enableAnalytics` dart-define, `appStoreUrlIos` dart-define
- `lib/core/api/dio_provider.dart` — Dio setup; add `DioCacheInterceptor` here
- `lib/core/routing/app_router.dart` — GoRouter; add analytics observer here
- `lib/main.dart` — app entry; add `NotificationService.init()`, `PackageInfo`, min-version check
- `lib/core/app.dart` — MaterialApp.router; wrap with `NetworkBanner`

### Auth Integration Point
- `lib/features/auth/auth_controller.dart` — FCM token registration goes here post-login

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `Env` class (`lib/core/env.dart`): already has `enableAnalytics = false`, `appStoreUrlIos`, `appStoreUrlAndroid` — modify in place
- `sentry_flutter` already in pubspec: pattern for SDK initialization behind a flag (see `Env.sentryDsn` empty = disabled) — follow same pattern for analytics/FCM
- `shared_preferences` already in pubspec: use for FCM permission-asked flag

### Established Patterns
- Feature flags: `Env.enableCrashReporting`, `Env.enableAnalytics` — already bool flags in `Env`; wire to dart-define for analytics
- `ref.onDispose()` used in `lib/features/search/data/recent_searches_store.dart` — pattern for controller cleanup
- Auth flow calls backend on login via `AuthController._fetchUserProfile()` — FCM token registration follows same pattern

### Integration Points
- `lib/main.dart:runApp` — min-version check runs here before routing, `NotificationService.init()` here
- `lib/core/app.dart` — `NetworkBanner` wraps `MaterialApp.router` body
- `lib/features/auth/auth_controller.dart:_fetchUserProfile` — trigger FCM token registration here
- Dio instance (`lib/core/api/dio_provider.dart`) — `DioCacheInterceptor` added to interceptor chain

</code_context>

<specifics>
## Specific Ideas

- Analytics events to track (exact names): `screen_view` (automatic via observer), `login`, `item_create`, `scan`
- Backend FCM endpoint: `/api/v1/devices/register` — POST with `{ fcm_token, device_id, platform }`
- Min version endpoint: `GET /api/v1/app/min-version` — returns `{ min_version: "X.Y.Z" }`
- Offline banner placement: below AppBar (not over it) — use `Column` in body wrapping content

</specifics>

<deferred>
## Deferred Ideas

- Background task scheduling (`workmanager`) for pantry expiry / subscription alerts — deferred to Phase 77 (PROD-07)
- Deep link expansion for items/locations/shared tokens — deferred to Phase 77 (PROD-09)
- Firebase Remote Config for feature flags — out of scope for this milestone

</deferred>

---

*Phase: 75-production-features*
*Context gathered: 2026-06-14*
