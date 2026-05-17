---
phase: 30
plan: "00"
subsystem: cross-cutting
tags: [tdd, red-baseline, notifications, permissions, collections, api-keys]
dependency_graph:
  requires: []
  provides:
    - test/features/notifications/notifications_controller_test.dart
    - test/features/settings/active_group_notifier_test.dart
    - test/core/api/group_header_interceptor_test.dart
    - test/core/permissions/auth_user_permissions_test.dart
    - test/features/settings/api_keys_controller_test.dart
    - test/core/routing/notifications_route_test.dart
    - test/core/routing/api_keys_route_test.dart
  affects:
    - lib/features/settings/data/settings_repository.dart
tech_stack:
  added: []
  patterns:
    - StateNotifier + copyWith state class
    - Riverpod StateNotifierProvider
    - mocktail Mock implements pattern
    - Dio Interceptor stub
    - Dart extension stub
key_files:
  created:
    - lib/features/notifications/models/notification_models.dart
    - lib/features/notifications/data/notifications_repository.dart
    - lib/features/notifications/controllers/notifications_controller.dart
    - lib/core/permissions/auth_user_permissions.dart
    - lib/features/settings/controllers/active_group_notifier.dart
    - lib/core/api/interceptors/group_header_interceptor.dart
    - lib/features/settings/controllers/api_keys_controller.dart
    - test/features/notifications/notifications_controller_test.dart
    - test/features/settings/active_group_notifier_test.dart
    - test/core/api/group_header_interceptor_test.dart
    - test/core/permissions/auth_user_permissions_test.dart
    - test/features/settings/api_keys_controller_test.dart
    - test/core/routing/notifications_route_test.dart
    - test/core/routing/api_keys_route_test.dart
  modified:
    - lib/features/settings/data/settings_repository.dart
decisions:
  - "ApiKey model placed in api_keys_controller.dart temporarily; TODO comment to move to settings_models.dart in Wave 1"
  - "SettingsRepository extended with stub fetchApiKeys/createApiKey/deleteApiKey so MockSettingsRepository compiles"
  - "RTE-30a passes (AppRoutes.notifications already defined); RTE-30b forced RED with explicit expect(false, isTrue)"
  - "RTE-31a/b both RED with explicit stubs since AppRoutes.apiKeys not yet defined"
metrics:
  duration: "~10 minutes"
  completed: "2026-05-17T11:29:29Z"
  tasks_completed: 2
  files_created: 14
  files_modified: 1
---

# Phase 30 Plan 00: TDD RED Baseline Summary

**One-liner:** 7 stub source files + 7 test files establishing 16 failing RED tests for NOT-01..05, COL-SW-01..02, PERM-01..02, KEY-01..03, RTE-30..31.

## What Was Built

- **7 stub source files** — all methods throw `UnimplementedError()`, compile with 0 errors
- **7 test files** — 17 tests total, 16 fail RED, 1 passes (RTE-30a constant already exists)
- **SettingsRepository** extended with 3 stub API key methods for mock compilation

## Test Coverage

| Requirement | Test File | Status |
|---|---|---|
| NOT-01..05 | notifications_controller_test.dart | 5 RED |
| COL-SW-01 | active_group_notifier_test.dart | 1 RED |
| COL-SW-02a/02b | group_header_interceptor_test.dart | 2 RED |
| PERM-01, PERM-02 | auth_user_permissions_test.dart | 2 RED |
| KEY-01..03 | api_keys_controller_test.dart | 3 RED |
| RTE-30a | notifications_route_test.dart | 1 GREEN (constant exists) |
| RTE-30b | notifications_route_test.dart | 1 RED (explicit stub) |
| RTE-31a, RTE-31b | api_keys_route_test.dart | 2 RED (constant not yet defined) |

**Total: 16 RED, 1 GREEN**

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Added stub API key methods to SettingsRepository**
- **Found during:** Task 2 (test file creation)
- **Issue:** `MockSettingsRepository extends Mock implements SettingsRepository` in `api_keys_controller_test.dart` uses `fetchApiKeys`/`createApiKey`/`deleteApiKey` — these don't exist on `SettingsRepository`, causing compile error
- **Fix:** Added 3 stub methods returning `throw UnimplementedError()` to `settings_repository.dart` before `_guard()`
- **Files modified:** `lib/features/settings/data/settings_repository.dart`
- **Commit:** c99cfc6

**2. [Rule 1 - Bug] Removed unused flutter_riverpod import from notification_models.dart**
- **Found during:** Task 1 verification (flutter analyze)
- **Fix:** Removed the import line
- **Commit:** c99cfc6

## Known Stubs

All 7 source files are stubs by design — this plan's entire purpose is RED baseline. Subsequent waves will implement each stub method.

## Self-Check: PASSED

- All 14 test/source files exist on disk
- Commit c99cfc6 recorded in git log
- `flutter analyze` reports 0 errors on stub files
- 16 tests fail RED, 1 passes (expected)
