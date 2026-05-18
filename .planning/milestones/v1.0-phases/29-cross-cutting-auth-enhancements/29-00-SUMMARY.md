---
phase: 29-cross-cutting-auth-enhancements
plan: "00"
subsystem: auth
tags: [tdd, red-baseline, auth, blocked, oidc, forgot-password]
dependency_graph:
  requires: []
  provides: [RED baseline for Phase 29 Wave 2 plans]
  affects: [lib/features/auth/auth_controller.dart, lib/features/auth/data/auth_repository.dart]
tech_stack:
  added: []
  patterns: [mocktail, TDD RED/GREEN, UnimplementedError stubs]
key_files:
  created:
    - test/features/auth/auth_controller_blocked_test.dart
    - test/features/auth/auth_repository_oidc_test.dart
  modified:
    - lib/features/auth/auth_controller.dart
    - lib/features/auth/data/auth_repository.dart
decisions:
  - Used `final` (not `const`) for TokenResponse in test — DateTime.fromMillisecondsSinceEpoch is not const
  - fetchOidcProviders returns Future<List<dynamic>> (not OidcProvider) to avoid compile error before Plan 01 adds the model
  - Repository tests assert throwsA(isA<UnimplementedError>()) — 5 pass; controller tests assert blocked status — 2 fail. Total 7 tests, exit non-zero = RED confirmed
metrics:
  duration: "5 min"
  completed: "2026-05-17"
  tasks_completed: 1
  files_changed: 4
---

# Phase 29 Plan 00: TDD RED Baseline Summary

RED baseline for Phase 29 auth enhancements: 7 failing unit tests + 4 minimal stubs establish the GREEN contract for OIDC social login, forgot-password, and blocked-user flows.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Write RED test files + add compile stubs | 8aa8e5f | 4 files |

## What Was Built

- `AuthStatus.blocked` enum value appended to `auth_controller.dart` (7th value)
- 3 stub methods in `auth_repository.dart` throwing `UnimplementedError`:
  - `fetchOidcProviders()` → `Future<List<dynamic>>`
  - `forgotPassword(String email)` → `Future<void>`
  - `submitUnblockRequest(String reason)` → `Future<void>`
- `auth_controller_blocked_test.dart`: BLK-01, BLK-02 (2 failing RED tests — controller emits blocked status)
- `auth_repository_oidc_test.dart`: OIDC-01, FP-01, BLK-REP-01, BLK-REP-02, BLK-03 (5 tests asserting UnimplementedError)

## Verification

- `flutter test` exit: non-zero (2 failures — RED confirmed)
- `flutter analyze` exit: 0 (no errors)
- 7 test cases total across 2 files

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] const TokenResponse uses non-const DateTime constructor**
- **Found during:** Task 1, Step 4
- **Issue:** `const tokenResponse = TokenResponse(expiresAt: DateTime.fromMillisecondsSinceEpoch(...))` fails — DateTime.fromMillisecondsSinceEpoch is not const
- **Fix:** Changed `const` to `final`, moved inline into the test body
- **Files modified:** test/features/auth/auth_controller_blocked_test.dart
- **Commit:** 8aa8e5f (included in task commit)

## TDD Gate Compliance

- RED gate: `test(29-00)` commit exists at 8aa8e5f
- GREEN gate: Deferred to Plans 29-02 and 29-03

## Self-Check: PASSED

- test/features/auth/auth_controller_blocked_test.dart — EXISTS
- test/features/auth/auth_repository_oidc_test.dart — EXISTS
- AuthStatus.blocked in auth_controller.dart — EXISTS
- 3 UnimplementedError stubs in auth_repository.dart — EXISTS
- Commit 8aa8e5f — EXISTS
