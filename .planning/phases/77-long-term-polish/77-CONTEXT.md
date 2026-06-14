# Phase 77: Long-Term Polish - Context

**Gathered:** 2026-06-14
**Status:** Ready for planning

<domain>
## Phase Boundary

The app has session security, biometric protection, a documented SQLite encryption path, login rate limiting, background delivery of time-sensitive alerts, and full deep link coverage for all entity types.

</domain>

<decisions>
## Implementation Decisions

### Session Timeout (SEC-16)
- Track last-active timestamp via `AppLifecycleState` listener in app.dart or a root widget
- Store timestamp in SharedPreferences (key: `last_active_timestamp`)
- On app resume: if elapsed > 15 minutes AND user is authenticated, push /login route and clear auth state
- No dialog — silently redirect to login (standard mobile pattern)

### Biometric Guard (SEC-17)
- Add `local_auth` package to pubspec.yaml
- Create a `BiometricGate` widget that calls `LocalAuthentication.authenticate()` on init
- Apply to: `admin_instance_settings_screen.dart` and any API key / credentials screen
- Fallback: if biometric unavailable, prompt device PIN via `local_auth` (same API call, `biometricOnly: false`)
- If neither biometric nor PIN available on device: allow access (graceful degradation — don't block admin)

### SQLite Encryption Plan (SEC-18)
- Create `docs/sqlite-encryption-plan.md` documenting migration from `sqlite3_flutter_libs` to `sqlcipher_flutter_libs`
- Include: key derivation (PBKDF2 from user PIN + app salt), migration strategy (export/re-import), risks, rollback plan
- Documentation only — no code changes to DB layer

### Login Rate Limiting (SEC-19)
- Track failure count + last-failure-timestamp in `LoginScreen` state (not persisted — resets on app restart)
- Thresholds: 3 failures → 5s delay, 5 failures → 10s delay, 10 failures → 30s delay
- Disable submit button during countdown; show "Try again in Xs" text that counts down
- Use `Timer.periodic` for countdown; auto-re-enable on expiry

### Background Notifications (PROD-07)
- Add `workmanager` package to pubspec.yaml
- Register a daily periodic task (`hoomi.background.notify`) in main() after app init
- Task callback: query Drift DB for pantry items expiring within 3 days + subscriptions renewing within 7 days
- Fire `flutter_local_notifications` (already integrated Phase 75) for each match
- Task registered in `callbackDispatcher` top-level function (workmanager requirement)

### Deep Links (PROD-09)
- Add `app_links` package (recommended over uni_links for null-safety + maintenance)
- Handle in app_router.dart or a DeepLinkService: `hoomi://items/{id}`, `hoomi://locations/{id}`, `hoomi://shared/{token}`
- Android: update `AndroidManifest.xml` with intent-filter for custom scheme + App Links (https://hoomi.app)
- iOS: create `ios/Runner/apple-app-site-association` template JSON
- Create `android/app/src/main/res/values/deep_links.xml` if needed
- GoRouter handles navigation once scheme is received

### Claude's Discretion
- Exact location in widget tree for AppLifecycleState listener (app.dart or a dedicated SessionGuard widget)
- BiometricGate placement (overlay vs route guard)
- workmanager task ID and exact Drift query for pantry expiry
- app_links initialization pattern (stream subscription in main or provider)

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/auth/auth_controller.dart` — `AuthController` + `AuthState`; has `AuthStatus.unauthenticated` to trigger re-auth
- `lib/core/app.dart` — root widget, place for lifecycle observer
- `lib/features/scanner/ui/scanner_screen.dart` — example of `ConsumerStatefulWidget` with state disposal
- `lib/core/notifications/notification_service.dart` — `flutter_local_notifications` already integrated (Phase 75)
- `lib/features/auth/ui/login_screen.dart` — `_submit()` at line 484; `FilledButton` at line 349

### Established Patterns
- `SharedPreferences` used in multiple controllers (items_controller, etc.)
- `StateNotifier` + Riverpod for all state management
- GoRouter for navigation with named routes in `AppRoutes`
- `flutter_local_notifications` already configured with FCM in Phase 75

### Integration Points
- `lib/core/routing/app_router.dart` — add deep link routes + redirect logic
- `pubspec.yaml` — add `local_auth`, `workmanager`, `app_links`
- `android/app/src/main/AndroidManifest.xml` — deep link intent filters
- `ios/Runner/` — apple-app-site-association + Info.plist URL scheme
- `lib/features/auth/ui/login_screen.dart` — add rate limiting to `_submit()`
- `lib/features/admin/ui/admin_instance_settings_screen.dart` — add BiometricGate

</code_context>

<specifics>
## Specific Ideas

- `docs/sqlite-encryption-plan.md` should be a standalone markdown doc, not in the code tree
- No UI redesign — all changes are functional/behavioral

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
