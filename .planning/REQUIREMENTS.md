# Requirements: Hoomi Flutter App — v6.0 Production Hardening

**Defined:** 2026-06-13  
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.  
**Source:** `.planning/AUDIT-REPORT.md` (comprehensive audit 2026-06-13, 56 findings)

---

## v1 Requirements

All requirements are derived directly from audit findings. REQ-IDs match audit IDs for traceability.

### Security

- [ ] **SEC-01**: Auth token moved from WebSocket query parameter to protocol header or first-message auth (eliminates server log leakage)
- [ ] **SEC-02**: Android release build configured with production keystore (eliminates debug keystore usage)
- [ ] **SEC-03**: Token refresh interceptor implemented — on 401: refresh token, retry original request, logout only if refresh fails
- [ ] **SEC-04**: Default API base URL changed from `http://192.168.8.221:7745` to `https://api.hoomi.app`; release build asserts HTTPS
- [ ] **SEC-05**: WebSocket URI sanitized before logging — query parameters stripped from log output
- [ ] **SEC-06**: `AndroidOptions(encryptedSharedPreferences: true)` and `IOSOptions(accessibility: first_unlock)` added to secure storage
- [ ] **SEC-07**: `network_security_config.xml` created with cleartext blocked; `android:networkSecurityConfig` added to manifest
- [ ] **SEC-08**: R8 minification (`isMinifyEnabled = true`, `isShrinkResources = true`, ProGuard rules) enabled in release build
- [ ] **SEC-09**: `Authorization` header uses `Bearer $token` prefix (RFC 6750 compliant)
- [ ] **SEC-10**: Certificate pinning implemented for production API (SHA-256 fingerprint via `dio_certificate_pinning` or `SecurityContext`)
- [ ] **SEC-11**: `android:allowBackup="false"` added to manifest (or `backup_rules.xml` excluding prefs and databases)
- [ ] **SEC-12**: Deep link intent filter narrowed with `android:host="subscription"` to prevent broad `hoomi://` handler
- [ ] **SEC-13**: Password validator enforces minimum 8-character length in register and change-password screens
- [ ] **SEC-14**: Email validator uses regex `^[^@\s]+@[^@\s]+\.[^@\s]+$` instead of bare `contains('@')` check
- [ ] **SEC-15**: File upload validates size (≤25MB for attachments, ≤5MB for CSV) and extension before `FormData` construction
- [x] **SEC-16**: Session inactivity timeout implemented (configurable, e.g. 15 min background) requiring re-authentication
- [x] **SEC-17**: Biometric app lock via `local_auth` integrated for app-open prompt, especially admin/API key screens
- [x] **SEC-18**: SQLite encryption plan documented — `sqlcipher_flutter_libs` to replace `sqlite3_flutter_libs` when local DB is enabled
- [x] **SEC-19**: Client-side login rate limiting — disable login button with exponential delay after 3/5/10 failures
- [ ] **SEC-20**: Deep link handler validates `subscriptionId` matches UUID format before processing

### Architecture

- [ ] **ARCH-01**: Abstract event bus interface extracted to `lib/core/events/`; `websocket_provider.dart` emits typed events; feature controllers subscribe (eliminates core→feature imports)
- [ ] **ARCH-02**: `.autoDispose` modifier added to all 18 family providers (detail screens, tab controllers, floor plan, meal plan, shared viewer)
- [ ] **ARCH-03**: `dioProvider` watches `serverConfigProvider` and rebuilds on URL change (or explicitly invalidated by server config notifier)
- [ ] **ARCH-04**: WebSocket event routing decoupled from hardcoded feature controllers (partial step toward full event bus)
- [ ] **ARCH-05**: `ProviderScope.containerOf` in router redirect callbacks replaced with `RouterNotifier`-based pattern

### Performance

- [ ] **PERF-01**: All 10 `Image.network()` call sites replaced with `CachedNetworkImage` with shimmer placeholder and error widget
- [ ] **PERF-02**: Dashboard `SliverChildListDelegate` replaced with `SliverChildBuilderDelegate` or individual `SliverToBoxAdapter` widgets
- [ ] **PERF-03**: Image URLs appended with resize/quality parameters when backend supports it (thumbnails use reduced resolution)
- [ ] **PERF-04**: All search debounce durations replaced with `Env.SEARCH_DEBOUNCE_MSEC` constant instead of hardcoded millisecond values

### Bugs & Reliability

- [ ] **BUG-01**: WebSocket `connectionState.value = connected` moved to inside first successful `onData` callback (fixes race condition)
- [ ] **BUG-02**: Static `_iapSub` in `PaymentRepository` moved to instance field with `ref.onDispose` cleanup or singleton service ownership
- [ ] **BUG-03**: Dio interceptor added that catches 401 globally and calls `authControllerProvider.notifier.logout()` before re-throwing
- [ ] **BUG-04**: All forced unwraps (`state.detail!`, `repaintKey.currentContext!`, `byteData!`) replaced with null-safe alternatives
- [ ] **BUG-05**: `_scheduleUserFetchRetry` uses exponential backoff (5s → 10s → 20s → 40s → max 120s) instead of fixed 10s

### Code Quality

- [ ] **CQ-01**: All 50+ hardcoded UI strings added to `app_en.arb` and `app_ar.arb`; `Text('...')` calls replaced with `Text(l10n.key)`
- [ ] **CQ-02**: Magic `fontSize`/`fontWeight` values replaced with named `TextTheme` styles defined in `HoomiColors`/`AppTheme`
- [ ] **CQ-03**: Unused dependencies removed from `pubspec.yaml`: `drift` + `sqlite3_flutter_libs`, `shimmer`, `connectivity_plus` (unless PROD-08 is already started)
- [ ] **CQ-04**: `env.dart` converted from `Map<String, dynamic>` to typed `Env` class with `String.fromEnvironment` getters
- [ ] **CQ-05**: Blank `/tags` route either implements a tags list screen or redirects to an appropriate screen (stub removed)
- [ ] **CQ-06**: Empty `catch (_) {}` blocks in printing feature replaced with at minimum `printLog('error: $e')` logging

### Testing

- [ ] **TEST-01**: Controller unit tests + repository mock tests added for 7 untested features: `food`, `onboarding`, `recipes`, `shared`, `shopping`, `subscription_tracker`, `supplies`
- [ ] **TEST-02**: GitHub Actions CI workflow added (`.github/workflows/ci.yml`) running `flutter pub get`, `flutter analyze`, `flutter test` on push/PR
- [ ] **TEST-03**: `integration_test/` directory added with at minimum: auth flow test, items CRUD test, admin panel access test

### Accessibility

- [ ] **A11Y-01**: `Semantics` (or `Tooltip`) added to all interactive `GestureDetector`/`InkWell`/`IconButton` elements in food, shopping, recipes, supplies, subscription tracker, analytics, notifications, and admin modules
- [ ] **A11Y-02**: Hardcoded `fontSize` values replaced with `Theme.of(context).textTheme` styles to support system text scaling
- [ ] **A11Y-03**: All `fl_chart` widgets wrapped in `Semantics(label: '...')` with meaningful text summary of data shown
- [ ] **A11Y-04**: Scanner feature always shows manual barcode/ISBN entry field alongside camera scan option

### Production Features

- [ ] **PROD-01**: Crash reporting integrated (`sentry_flutter`): `runApp` wrapped in `SentryFlutter.init`, `SentryNavigatorObserver` added, `ENABLE_CRASH_REPORTING: true` in release
- [ ] **PROD-02**: Analytics SDK integrated (`firebase_analytics` or equivalent) behind `ENABLE_ANALYTICS` flag; tracking screen views and key actions
- [ ] **PROD-03**: Push notifications implemented: `firebase_messaging` + `flutter_local_notifications`; permission request on first launch; FCM token registered with backend on login; foreground/background/terminated handling
- [ ] **PROD-04**: CI/CD pipeline for release builds (build, sign, distribute) — see TEST-02
- [ ] **PROD-05**: Build flavors created (`dev`, `staging`, `prod`) with per-environment `--dart-define` preset shell scripts
- [ ] **PROD-06**: `package_info_plus` added; `APP_VERSION` read from `PackageInfo.fromPlatform()`; minimum version check against `/api/v1/app/min-version` on startup
- [x] **PROD-07**: `workmanager` integrated for periodic background checks delivering pantry expiry and subscription due-date alerts
- [ ] **PROD-08**: Offline detection: `connectivity_plus` used to show persistent banner on no-internet; `dio_cache_interceptor` for GET caching on connectivity loss
- [x] **PROD-09**: Deep links expanded: `hoomi://items/{id}`, `hoomi://locations/{id}`, `hoomi://shared/{token}`; Universal Links (iOS) / App Links (Android) configured

### Operations

- [ ] **OPS-01**: `main.dart` wrapped in `runZonedGuarded` with `FlutterError.onError` and `PlatformDispatcher.instance.onError` forwarding to crash reporter
- [ ] **OPS-02**: `CancelToken` added to all Dio calls; cancelled in `dispose()` / `ref.onDispose()` of each controller
- [ ] **OPS-03**: `connectivity_plus` actively used for offline banner (see PROD-08) or removed from `pubspec.yaml`
- [ ] **OPS-04**: Placeholder App Store URLs (`id000000000`) replaced with actual App Store / Play Store URLs

---

## Out of Scope

| Feature | Reason |
|---------|--------|
| Backend implementation changes | MVP consumes existing Go backend API; backend changes are out of scope |
| New product features | This milestone is hardening only — no new user-facing features |
| Web platform support | Android, iOS, Linux, Windows, macOS only |
| SEC-18 full SQLite encryption | Drift not yet in use; document plan only — implement when local DB is activated |

---

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| SEC-01 | Phase 66 | Pending |
| SEC-02 | Phase 66 | Pending |
| SEC-04 | Phase 66 | Pending |
| OPS-01 | Phase 66 | Pending |
| PROD-01 | Phase 66 | Pending |
| SEC-03 | Phase 67 | Pending |
| SEC-05 | Phase 67 | Pending |
| SEC-06 | Phase 67 | Pending |
| SEC-07 | Phase 67 | Pending |
| SEC-08 | Phase 67 | Pending |
| SEC-09 | Phase 67 | Pending |
| ARCH-01 | Phase 68 | Pending |
| ARCH-02 | Phase 68 | Pending |
| ARCH-03 | Phase 68 | Pending |
| ARCH-04 | Phase 68 | Pending |
| ARCH-05 | Phase 68 | Pending |
| BUG-01 | Phase 69 | Pending |
| BUG-02 | Phase 69 | Pending |
| BUG-03 | Phase 69 | Pending |
| BUG-04 | Phase 69 | Pending |
| BUG-05 | Phase 69 | Pending |
| PERF-01 | Phase 70 | Pending |
| PERF-02 | Phase 70 | Pending |
| PERF-03 | Phase 70 | Pending |
| PERF-04 | Phase 70 | Pending |
| TEST-02 | Phase 71 | Pending |
| PROD-04 | Phase 71 | Pending |
| PROD-05 | Phase 71 | Pending |
| TEST-01 | Phase 72 | Pending |
| TEST-03 | Phase 72 | Pending |
| SEC-10 | Phase 73 | Pending |
| SEC-11 | Phase 73 | Pending |
| SEC-12 | Phase 73 | Pending |
| SEC-13 | Phase 73 | Pending |
| SEC-14 | Phase 73 | Pending |
| SEC-15 | Phase 73 | Pending |
| SEC-20 | Phase 73 | Pending |
| CQ-01 | Phase 74 | Pending |
| CQ-02 | Phase 74 | Pending |
| CQ-03 | Phase 74 | Pending |
| CQ-04 | Phase 74 | Pending |
| CQ-05 | Phase 74 | Pending |
| CQ-06 | Phase 74 | Pending |
| PROD-02 | Phase 75 | Pending |
| PROD-03 | Phase 75 | Pending |
| PROD-06 | Phase 75 | Pending |
| PROD-08 | Phase 75 | Pending |
| OPS-02 | Phase 75 | Pending |
| OPS-03 | Phase 75 | Pending |
| OPS-04 | Phase 75 | Pending |
| A11Y-01 | Phase 76 | Pending |
| A11Y-02 | Phase 76 | Pending |
| A11Y-03 | Phase 76 | Pending |
| A11Y-04 | Phase 76 | Pending |
| SEC-16 | Phase 77 | ✅ Complete 2026-06-14 |
| SEC-17 | Phase 77 | ✅ Complete 2026-06-14 |
| SEC-18 | Phase 77 | ✅ Complete 2026-06-14 |
| SEC-19 | Phase 77 | ✅ Complete 2026-06-14 |
| PROD-07 | Phase 77 | ✅ Complete 2026-06-14 |
| PROD-09 | Phase 77 | ✅ Complete 2026-06-14 |

**Coverage:**
- v1 requirements: 60 total
- Mapped to phases: 60
- Unmapped: 0 ✓

---

*Requirements defined: 2026-06-13*  
*Last updated: 2026-06-13 after initial definition*
