---
quick: 170
phase: 170
plan: 01
type: tdd
subsystem: auth
tags: [auth, authuser, defaultGroupId, f-002, contract-drift]
requirements: [F-002]
key-files:
  modified:
    - lib/features/auth/models/auth_models.dart
    - lib/features/auth/models/auth_models.freezed.dart
    - lib/features/auth/models/auth_models.g.dart
    - test/features/auth/auth_models_test.dart
    - test/features/auth/auth_controller_blocked_test.dart
    - test/features/auth/auth_app_flow_test.dart
    - test/features/auth/auth_controller_test.dart
    - test/app_smoke_test.dart
    - test/core/permissions/auth_user_permissions_test.dart
    - test/core/routing/adaptive_shell_shortcuts_test.dart
    - test/core/routing/adaptive_shell_test.dart
    - test/core/routing/app_router_test.dart
    - test/core/routing/reports_route_test.dart
    - test/core/routing/settings_collection_route_test.dart
    - test/core/routing/settings_roles_route_test.dart
    - test/features/dashboard/dashboard_screen_test.dart
    - test/features/shell/quick_create_fab_test.dart
decisions:
  - "Change defaultGroupId from String? to required String to match backend uuid.UUID contract"
  - "Use placeholder 'group-1' / 'group-blocked' UUIDs in test literals rather than mocking the backend"
metrics:
  duration: ~5min
  tasks: 3
  files: 17
  commit: d59455d1
---

# Phase 170 Plan 01: F-002 AuthUser.defaultGroupId Type Drift Fix

## Summary

Aligned Flutter `AuthUser.defaultGroupId` with the backend's non-nullable `uuid.UUID` contract. The optional `String?` typing allowed a future server-side omission of the field to crash deep in the UI instead of failing at the parse boundary; the change now fails fast at the model boundary.

## One-liner

`AuthUser.defaultGroupId` is now `required String` so the type system matches the backend's `DefaultGroupID uuid.UUID`.

## Changes

- **lib/features/auth/models/auth_models.dart** — `String? defaultGroupId` → `required String defaultGroupId` with a `// F-002 audit:` comment naming the backend schema.
- **lib/features/auth/models/auth_models.{freezed,g}.dart** — regenerated via `dart run build_runner build --delete-conflicting-outputs`.
- **test/features/auth/auth_models_test.dart** — added two regression tests:
  - Round-trip: `AuthUser.toJson` → `AuthUser.fromJson` preserves `defaultGroupId`.
  - Missing-field: `fromJson` on a payload without `defaultGroupId` throws.
- **12 test files** — updated `AuthUser(...)` literals to pass a `defaultGroupId` placeholder (`group-1` / `group-blocked`).

## Verification

```bash
flutter test test/features/auth/ test/core/permissions/  # 17 tests pass
dart analyze lib/features/auth/                          # 0 errors
```

The F-038 `ExternalFilament.externalId` build_runner error is pre-existing and unrelated to this plan.

## Deviations

None. Plan executed exactly as written.