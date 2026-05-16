---
phase: 26-admin-panel-shell-users-unblock-requests
plan: "00"
subsystem: admin
tags: [tdd, red-baseline, admin, controllers]
dependency_graph:
  requires: []
  provides:
    - lib/features/admin/models/admin_models.dart
    - lib/features/admin/data/admin_repository.dart
    - lib/features/admin/controllers/users_controller.dart
    - lib/features/admin/controllers/unblock_requests_controller.dart
    - test/features/admin/users_controller_test.dart
    - test/features/admin/unblock_requests_controller_test.dart
  affects: []
tech_stack:
  added: []
  patterns:
    - StateNotifier + ProviderContainer test override pattern (mirrors MembersController)
    - Plain Dart model classes without freezed for stub phase
key_files:
  created:
    - lib/features/admin/models/admin_models.dart
    - lib/features/admin/data/admin_repository.dart
    - lib/features/admin/controllers/users_controller.dart
    - lib/features/admin/controllers/unblock_requests_controller.dart
    - test/features/admin/users_controller_test.dart
    - test/features/admin/unblock_requests_controller_test.dart
  modified: []
decisions:
  - Plain Dart classes (not freezed) for stub phase to keep compilation fast and avoid code-gen
  - All repository methods throw UnimplementedError to guarantee RED test failures
metrics:
  duration: 7m
  completed: 2026-05-16T19:31:00Z
  tasks_completed: 2
  files_created: 6
  files_modified: 0
---

# Phase 26 Plan 00: Admin RED Baseline Summary

**One-liner:** 8 RED tests and 4 stub source files establishing admin controller TDD baseline — all tests fail with UnimplementedError, 0 compile errors.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create stub source files | ba847a6 | admin_models.dart, admin_repository.dart, users_controller.dart, unblock_requests_controller.dart |
| 2 | Write RED test files | a533c6d | users_controller_test.dart, unblock_requests_controller_test.dart |

## Verification Results

```
flutter analyze lib/features/admin/ --no-fatal-infos
# 4 warnings (unused fields — expected for stubs), 0 errors

flutter test test/features/admin/ --no-pub
# 8 tests FAILING with UnimplementedError (not compile errors)
# Output: "Some tests failed." — no "BUILD FAILED"
```

## TDD Gate Compliance

- RED gate commit: `ba847a6` — stub source files (test infrastructure)
- RED gate commit: `a533c6d` — failing test files
- GREEN gate: pending (Plan 26-01)

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

All 4 source files are intentional stubs for the RED phase. They will be replaced with real implementations in Plan 26-01.

| Stub | File | Reason |
|------|------|--------|
| AdminRepository.fetchUsers | lib/features/admin/data/admin_repository.dart | RED baseline only |
| AdminRepository.blockUser | lib/features/admin/data/admin_repository.dart | RED baseline only |
| AdminRepository.unblockUser | lib/features/admin/data/admin_repository.dart | RED baseline only |
| AdminRepository.deleteUser | lib/features/admin/data/admin_repository.dart | RED baseline only |
| AdminRepository.assignRole | lib/features/admin/data/admin_repository.dart | RED baseline only |
| AdminRepository.fetchUnblockRequests | lib/features/admin/data/admin_repository.dart | RED baseline only |
| AdminRepository.approveUnblockRequest | lib/features/admin/data/admin_repository.dart | RED baseline only |
| AdminRepository.denyUnblockRequest | lib/features/admin/data/admin_repository.dart | RED baseline only |
| UsersController.load | lib/features/admin/controllers/users_controller.dart | RED baseline only |
| UsersController.loadMore | lib/features/admin/controllers/users_controller.dart | RED baseline only |
| UsersController.setSearchQuery | lib/features/admin/controllers/users_controller.dart | RED baseline only |
| UsersController.blockUser | lib/features/admin/controllers/users_controller.dart | RED baseline only |
| UsersController.unblockUser | lib/features/admin/controllers/users_controller.dart | RED baseline only |
| UsersController.deleteUser | lib/features/admin/controllers/users_controller.dart | RED baseline only |
| UsersController.assignRole | lib/features/admin/controllers/users_controller.dart | RED baseline only |
| UnblockRequestsController.load | lib/features/admin/controllers/unblock_requests_controller.dart | RED baseline only |
| UnblockRequestsController.approveRequest | lib/features/admin/controllers/unblock_requests_controller.dart | RED baseline only |
| UnblockRequestsController.denyRequest | lib/features/admin/controllers/unblock_requests_controller.dart | RED baseline only |

All stubs resolved in Plan 26-01 (GREEN gate).

## Self-Check: PASSED

- [x] lib/features/admin/models/admin_models.dart — exists
- [x] lib/features/admin/data/admin_repository.dart — exists
- [x] lib/features/admin/controllers/users_controller.dart — exists
- [x] lib/features/admin/controllers/unblock_requests_controller.dart — exists
- [x] test/features/admin/users_controller_test.dart — exists
- [x] test/features/admin/unblock_requests_controller_test.dart — exists
- [x] Commit ba847a6 — verified
- [x] Commit a533c6d — verified
