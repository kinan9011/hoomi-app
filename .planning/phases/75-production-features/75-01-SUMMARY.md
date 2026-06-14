---
phase: 75-production-features
plan: 75-01
subsystem: analytics
tags: [firebase, analytics, dart-define, feature-flag]
dependency_graph:
  requires: []
  provides: [AnalyticsService, AnalyticsNavigatorObserver, analyticsServiceProvider]
  affects: [lib/main.dart, lib/core/routing/app_router.dart, lib/features/auth/auth_controller.dart, lib/features/items/data/item_form_controller.dart, lib/features/scanner/ui/scanner_screen.dart]
tech_stack:
  added: [firebase_core ^4.10.0, firebase_analytics ^12.4.2]
  patterns: [singleton service, Riverpod provider, NavigatorObserver, dart-define feature flag]
key_files:
  created:
    - lib/core/analytics/analytics_service.dart
    - test/core/analytics/analytics_service_test.dart
    - android/app/google-services.json
    - ios/Runner/GoogleService-Info.plist
  modified:
    - pubspec.yaml
    - lib/core/env.dart
    - lib/main.dart
    - lib/core/routing/app_router.dart
    - lib/features/auth/auth_controller.dart
    - lib/features/items/data/item_form_controller.dart
    - lib/features/scanner/ui/scanner_screen.dart
    - lib/features/tags/ui/tags_list_screen.dart
decisions:
  - "logEvent('item_create') placed in item_form_controller.dart (not items_controller.dart) — that is the single controller method that calls createItem"
  - "logEvent('scan') fires at _processValue entry after rawValue is validated — covers both camera and manual lookup paths"
  - "AnalyticsNavigatorObserver added to GoRouter observers[] with collection-if guard — no-op when flag is false"
metrics:
  duration: 6m 20s
  completed: 2026-06-14T09:22:53Z
  tasks_completed: 3
  files_modified: 12
---

# Phase 75 Plan 01: Firebase Analytics with ENABLE_ANALYTICS flag — Summary

## One-liner

Firebase Analytics behind ENABLE_ANALYTICS dart-define flag: singleton service, GoRouter observer, and login/item_create/scan event call sites.

## What was built

- **AnalyticsService** (`lib/core/analytics/analytics_service.dart`): singleton with `init()`, `logEvent()`, `logScreenView()` — all no-ops when `_analytics == null` (i.e. flag is false). Riverpod `analyticsServiceProvider` exposed.
- **AnalyticsNavigatorObserver**: GoRouter NavigatorObserver that logs screen views on `didPush`/`didReplace`. Wired into `GoRouter.observers` behind `if (Env.enableAnalytics)`.
- **Dummy native config files**: `android/app/google-services.json` and `ios/Runner/GoogleService-Info.plist` — both use package name `com.swovo.hoomi` and project ID `hoomi-dev-placeholder`. Satisfy the native build plugins without real Firebase credentials.
- **Env.enableAnalytics**: replaced `static const bool enableAnalytics = false` with `String.fromEnvironment('ENABLE_ANALYTICS', defaultValue: 'false') == 'true'`.
- **Event call sites**: `login` in `auth_controller.dart`, `item_create` in `item_form_controller.dart`, `scan` in `scanner_screen.dart`.
- **Tests**: 6 unit tests verifying guard logic (no-op when uninitialised) and observer null-safety.

## Commits

| Task | Commit | Description |
|------|--------|-------------|
| Task 1 | 3c32349 | feat(75-01): add firebase packages + dummy config files + update Env |
| Task 2 RED | 92de9c2 | test(75-01): add failing test for AnalyticsService |
| Task 2 GREEN | be03b53 | feat(75-01): implement AnalyticsService + AnalyticsNavigatorObserver |
| Task 3 | 891c65d | feat(75-01): wire Firebase init, navigator observer, and event call sites |

## Verification Results

- `flutter pub get` — succeeded, 7 dependencies changed
- `flutter analyze lib/` — 0 errors, 108 info/warnings (pre-existing only)
- `flutter test test/core/analytics/analytics_service_test.dart` — 6/6 passed
- `flutter test test/app_smoke_test.dart` — **pre-existing failure** (see Deferred Issues)
- `grep 'logEvent.*login'` — match found at auth_controller.dart:304
- `grep 'AnalyticsNavigatorObserver'` — match found at app_router.dart:133
- `grep 'logEvent.*item_create'` — match found at item_form_controller.dart:820
- `grep "logEvent.*'scan'"` — match found at scanner_screen.dart:183

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Fixed pre-existing import error in tags_list_screen.dart**
- **Found during:** Task 1 (flutter analyze showed 2 errors)
- **Issue:** `import 'package:flutter_gen/gen_l10n/app_localizations.dart'` — wrong import path; `AppLocalizations.of(context)` missing null-check
- **Fix:** Changed to `import '../../../l10n/app_localizations.dart'` and added `!` to null assertion
- **Files modified:** `lib/features/tags/ui/tags_list_screen.dart`
- **Commit:** 3c32349

**2. [Rule 3 - Blocking] Added flutter import to test file**
- **Found during:** Task 2 RED→GREEN (RouteSettings not found)
- **Issue:** Test stubs needed `RouteSettings` from `package:flutter/material.dart`
- **Fix:** Added `import 'package:flutter/material.dart'` to test file
- **Files modified:** `test/core/analytics/analytics_service_test.dart`
- **Commit:** be03b53

## Deferred Issues

**smoke test pre-existing failures** — `test/app_smoke_test.dart` fails due to issues predating this plan:
- `lib/core/app.dart` does not exist (test imports it)
- `_MemoryStorage` type mismatch with `FlutterSecureStorage`
- `ItemsState` constructor missing `viewMode` parameter
- `HoomiApp` constructor not found

These failures existed before this plan's first commit and are outside this plan's scope. Logged for resolution in a future plan.

## Threat Surface Scan

No new network endpoints, auth paths, or trust boundary changes introduced. Firebase SDK is only initialised when `ENABLE_ANALYTICS=true` at build time. Dummy credentials contain no real secrets.

## Known Stubs

None — all analytics event call sites are wired to real paths; the no-op guard is intentional behaviour, not a stub.

## Self-Check: PASSED

- `lib/core/analytics/analytics_service.dart` — exists
- `android/app/google-services.json` — exists
- `ios/Runner/GoogleService-Info.plist` — exists
- Commits 3c32349, 92de9c2, be03b53, 891c65d — all present in git log
