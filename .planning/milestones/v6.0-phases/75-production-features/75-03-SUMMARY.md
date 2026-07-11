---
phase: 75-production-features
plan: 75-03
subsystem: force-update
tags: [package_info_plus, force-update, semver, WillPopScope, Dio, startup]
dependency_graph:
  requires: []
  provides: [runForceUpdateCheck, isVersionLessThan, ForceUpdateDialog]
  affects: [lib/main.dart, lib/core/env.dart, lib/features/settings/ui/about_screen.dart]
tech_stack:
  added: [package_info_plus ^9.0.1]
  patterns: [startup gate, non-dismissable dialog, standalone Dio (no interceptors), @visibleForTesting, StatefulWidget async init]
key_files:
  created:
    - lib/core/force_update/force_update_checker.dart
    - lib/core/force_update/force_update_dialog.dart
    - test/core/force_update_test.dart
  modified:
    - pubspec.yaml
    - lib/core/env.dart
    - lib/main.dart
    - lib/features/settings/ui/about_screen.dart
decisions:
  - "package_info_plus ^9.0.1 used instead of ^10.1.0 (plan target) — ^10.1.0 fails constraint resolution against existing dependencies; ^9.0.1 provides identical PackageInfo.fromPlatform() API"
  - "isVersionLessThan exposed as @visibleForTesting top-level function (not private _isVersionLessThan) to allow direct test access without a thin wrapper"
  - "AboutScreen converted to StatefulWidget with initState() loading PackageInfo — cleaner than FutureBuilder for a single load-once value"
  - "ForceUpdateDialog uses double WillPopScope (outer Scaffold wrapper + inner AlertDialog) to block back-dismiss at both layers"
metrics:
  duration: 4m 20s
  completed: 2026-06-14T09:28:20Z
  tasks_completed: 2
  files_modified: 7
---

# Phase 75 Plan 03: Force-Update Gate with package_info_plus — Summary

## One-liner

Runtime PackageInfo version check at startup with non-dismissable ForceUpdateDialog shown when app is below backend-mandated minimum version.

## What was built

- **force_update_checker.dart** (`lib/core/force_update/`): `isVersionLessThan(current, min)` pure Dart semver comparison; `_fetchMinVersion(dio)` with 5-second timeout and null-on-error contract; `runForceUpdateCheck(dio)` public entry point — returns minVersion string when stale, null otherwise. Network failure never blocks launch (D-17).
- **force_update_dialog.dart** (`lib/core/force_update/`): `ForceUpdateDialog` StatelessWidget wrapping `WillPopScope(onWillPop: () async => false)` + `barrierDismissible: false`. Shows platform-specific store link (iOS App Store / Android Play Store / both on desktop). Renders inside a bare MaterialApp before any Riverpod/router setup.
- **main.dart**: Force-update gate inserted after `WidgetsFlutterBinding.ensureInitialized()` and before Firebase/Sentry init. Uses standalone Dio (BaseOptions only, no interceptors) to avoid circular deps with dioProvider. On stale version: `runApp(MaterialApp(home: ForceUpdateDialog))` + `return` stops normal launch.
- **env.dart**: Removed `static const String appVersion = '1.0.0'` and `appBuildNumber = '1'`. Added comment explaining D-14 (runtime PackageInfo replaces static string).
- **about_screen.dart**: Converted to `StatefulWidget`; `initState()` calls `PackageInfo.fromPlatform()` and updates `_appVersion` state; shows `'...'` while loading. Uses `Env.appName` for license page applicationName.
- **test/core/force_update_test.dart**: 5 semver test cases covering all documented cases — all pass.

## Commits

| Task | Commit | Description |
|------|--------|-------------|
| Task 1 | 8ab1258 | feat(75-03): add package_info_plus; create ForceUpdateChecker; update Env and AboutScreen |
| Task 2 | e4159c2 | feat(75-03): create ForceUpdateDialog; wire force-update check in main.dart |

## Verification Results

- `flutter pub get` — succeeded with package_info_plus 9.0.1
- `flutter test test/core/force_update_test.dart` — 5/5 passed (all semver cases)
- `grep -n 'runForceUpdateCheck' lib/main.dart` — match at line 30
- `grep -n 'barrierDismissible.*false\|WillPopScope' lib/core/force_update/force_update_dialog.dart` — matches at lines 11, 21, 32, 91
- `flutter analyze lib/core/force_update/ lib/main.dart` — 2 info-level deprecation warnings (WillPopScope per plan requirement); no errors
- `flutter analyze lib/` — all errors pre-existing; no new errors

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] package_info_plus version downgrade from ^10.1.0 to ^9.0.1**
- **Found during:** Task 1 (`flutter pub get` failure)
- **Issue:** `package_info_plus: ^10.1.0` fails constraint resolution against existing dependency tree
- **Fix:** Used `flutter pub add package_info_plus:^9.0.1` — identical API, resolves cleanly
- **Files modified:** pubspec.yaml
- **Commit:** 8ab1258

**2. [Rule 2 - Missing Functionality] Fixed curly brace style in while loops**
- **Found during:** Task 1 (`flutter analyze` showed curly_braces_in_flow_control_structures)
- **Issue:** `while (list.length < 3) list.add(0)` triggers lint rule
- **Fix:** Added braces: `while (list.length < 3) { list.add(0); }`
- **Files modified:** lib/core/force_update/force_update_checker.dart
- **Commit:** 8ab1258

**3. [Rule 1 - Bug] AboutScreen callers of Env.appVersion updated to runtime PackageInfo**
- **Found during:** Task 1 (grep for Env.appVersion usages)
- **Issue:** `about_screen.dart` referenced `Env.appVersion` in 2 places; plan required all usages replaced
- **Fix:** Converted to `StatefulWidget` loading `PackageInfo.fromPlatform()` in `initState()`
- **Files modified:** lib/features/settings/ui/about_screen.dart
- **Commit:** 8ab1258

## Known Stubs

None — ForceUpdateDialog store URLs use `Env.appStoreUrlIos` and `Env.appStoreUrlAndroid` which are populated in env.dart. AboutScreen shows `'...'` while version loads (intentional loading state, not a stub).

## Threat Surface Scan

No new network endpoints introduced. The `/api/v1/app/min-version` call is unauthenticated (per T-75-03-01 design). All STRIDE mitigations applied: malformed response → null (T-75-03-01), back-dismiss blocked by WillPopScope + barrierDismissible: false (T-75-03-02), 5-second timeout + swallow-all catch (T-75-03-03).

## Self-Check: PASSED

- `lib/core/force_update/force_update_checker.dart` — exists (verified)
- `lib/core/force_update/force_update_dialog.dart` — exists (verified)
- `test/core/force_update_test.dart` — exists, 5/5 tests pass
- Commit 8ab1258 — present in git log
- Commit e4159c2 — present in git log
