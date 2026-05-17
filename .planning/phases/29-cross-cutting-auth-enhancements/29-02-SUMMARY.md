---
phase: 29-cross-cutting-auth-enhancements
plan: "02"
subsystem: auth
tags: [repository, oidc, forgot-password, unblock-request, dio]
dependency_graph:
  requires: [29-01]
  provides: [fetchOidcProviders, forgotPassword, submitUnblockRequest]
  affects: [auth_repository, auth_controller (29-03), login screens (29-04/05)]
tech_stack:
  added: []
  patterns: [_guard pattern, dual-shape response parsing, silent error swallow]
key_files:
  modified:
    - lib/features/auth/data/auth_repository.dart
    - test/features/auth/auth_repository_oidc_test.dart
decisions:
  - "Outer try/catch wraps _guard in fetchOidcProviders to swallow both DioException and deserialization errors"
  - "RED tests replaced with GREEN tests using a FakeAdapter (no external mock library needed)"
metrics:
  duration: "~10 minutes"
  completed: "2026-05-17"
  tasks_completed: 1
  files_changed: 2
---

# Phase 29 Plan 02: Auth Repository Stub Implementations Summary

Replaced three `UnimplementedError` stubs in `AuthRepository` with real Dio implementations. All RED tests converted to GREEN (5/5 passing). `flutter analyze` exits 0.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Implement fetchOidcProviders, forgotPassword, submitUnblockRequest | 2ed11f9 | auth_repository.dart, auth_repository_oidc_test.dart |

## Implementation Details

**fetchOidcProviders** — GET `/api/v1/auth/providers`, dual-shape parsing (bare list or `{items:[...]}`), outer `try/catch` returns `[]` on any error (never blocks login form).

**forgotPassword** — POST `/api/v1/users/forgot-password` with `{email}`, delegates to `_guard()`.

**submitUnblockRequest** — POST `/api/v1/users/self/unblock-request` with `{reason}`, delegates to `_guard()`.

## Verification

- `flutter analyze lib/features/auth/data/auth_repository.dart --no-fatal-infos` → No issues found
- `flutter test test/features/auth/auth_repository_oidc_test.dart --no-pub` → +5: All tests passed
- `grep -c 'UnimplementedError' lib/features/auth/data/auth_repository.dart` → 0

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] RED tests replaced with GREEN tests**
- **Found during:** Task 1 verification
- **Issue:** Test file contained RED-phase tests asserting `UnimplementedError` — these now fail with `SocketException` (real network attempt) since stubs are gone.
- **Fix:** Rewrote all 5 tests as GREEN tests using a lightweight `_FakeAdapter` / `_ErrorAdapter` implementing `HttpClientAdapter`. No new dependencies added.
- **Files modified:** `test/features/auth/auth_repository_oidc_test.dart`
- **Commit:** 2ed11f9

## Known Stubs

None — all three methods are fully implemented.

## Self-Check: PASSED

- `lib/features/auth/data/auth_repository.dart` — exists, no UnimplementedError
- `test/features/auth/auth_repository_oidc_test.dart` — exists, 5 GREEN tests
- Commit `2ed11f9` — confirmed in git log
