---
phase: 22-profile-security-and-account-management
plan: "02"
subsystem: profile/security
tags: [controller, state-notifier, riverpod, totp, auth-links, unit-tests, mocktail]
dependency_graph:
  requires:
    - lib/features/profile/data/security_repository.dart (plan 22-01)
    - lib/features/profile/models/security_models.dart (plan 22-01)
    - lib/features/auth/auth_controller.dart (logout)
  provides:
    - lib/features/profile/data/security_controller.dart (SecurityState, TotpStep, SecurityController, securityControllerProvider)
    - test/features/profile/security_controller_test.dart (SEC-01..SEC-08 unit tests)
  affects:
    - lib/features/profile/ui/security_screen.dart (plan 22-03, consumes securityControllerProvider)
tech_stack:
  added: []
  patterns:
    - StateNotifier + StateNotifierProvider (analytics_controller.dart pattern)
    - Plain Dart state class with initial() + copyWith() (no freezed)
    - Future.wait([_loadStatus(), _loadAuthLinks()]) for parallel init
    - ProviderContainer overrideWith in unit tests (no widget pumping)
    - MockAuthController extends Mock implements AuthController (mocktail)
key_files:
  created:
    - lib/features/profile/data/security_controller.dart
    - test/features/profile/security_controller_test.dart
  modified: []
decisions:
  - "copyWith uses boolean flags (clearPendingSetup, clearRecoveryCodes, clearSectionError) instead of nullable sentinel to allow null-clearing without ambiguity"
  - "Tests use explicit triggerLoad() instead of Future.microtask; Future.microtask does not pump through Future.wait async branches completely"
  - "Provider override strips the auto ..load() call; tests control load timing explicitly for deterministic assertions"
metrics:
  duration: "12 minutes"
  completed: "2026-05-16"
  tasks_completed: 2
  files_created: 2
---

# Phase 22 Plan 02: SecurityController + Tests Summary

**One-liner:** StateNotifier SecurityController with TotpStep enum, SecurityState (7 fields), 9 async action methods, and 8 passing mocktail unit tests locked to SEC-01..SEC-08 requirements.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create security_controller.dart | 3e7bdec | lib/features/profile/data/security_controller.dart |
| 2 | Write and pass 8 unit tests (SEC-01..SEC-08) | 732232c | test/features/profile/security_controller_test.dart |

## Verification Results

- `flutter analyze lib/features/profile/data/security_controller.dart --no-fatal-infos` — No issues found
- `flutter analyze test/features/profile/security_controller_test.dart --no-fatal-infos` — No issues found
- `flutter test test/features/profile/security_controller_test.dart` — 8/8 tests passed

## Critical Patterns Enforced

| Pattern | Implementation |
|---------|----------------|
| Parallel init load | `Future.wait([_loadStatus(), _loadAuthLinks()])` |
| deleteAccount → logout | `await _repository.deleteSelf(); await _authController.logout()` (SEC-07) |
| recoveryCodes from verifyTotp | Uses repository's `recoveryCodes` key result |
| codes from regenerate | Uses repository's `codes` key result (different key — same state field) |
| TotpStep state machine | idle → setup → enabled (via verifyTotp); idle via disableTotp |
| Threat T-22-04 mitigated | logout() always called after deleteSelf() in deleteAccount() |
| Threat T-22-05 mitigated | disableTotp() calls _loadStatus() after API call to refresh totpEnabled from server |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Tests used Future.microtask which didn't fully settle Future.wait branches**
- **Found during:** Task 2 (first test run: SEC-01 and SEC-05 failed with AsyncLoading)
- **Issue:** `Future.microtask(() {})` does not pump through the async microtask queue deeply enough to resolve `Future.wait([Future, Future])` chains triggered inside the provider's `..load()` call
- **Fix:** Removed auto-load from provider override in tests; added explicit `triggerLoad()` helper that `await`s `load()` directly, ensuring full settlement before assertions
- **Files modified:** test/features/profile/security_controller_test.dart
- **Commit:** 732232c (incorporated in same test commit)

**2. [Rule 2 - Missing] copyWith null-clearing flags for nullable fields**
- **Found during:** Task 1 (design review — standard `?? this.x` pattern cannot set nullable fields to null)
- **Issue:** Standard copyWith can't express "set pendingSetup to null" (needed by verifyTotp and disableTotp)
- **Fix:** Added `clearPendingSetup`, `clearRecoveryCodes`, `clearSectionError` boolean flags to copyWith
- **Files modified:** lib/features/profile/data/security_controller.dart

## Threat Flags

No new threat surface beyond plan's threat model (T-22-04, T-22-05, T-22-06 addressed).

## Known Stubs

None — this plan is controller layer only. No UI rendering paths.

## Self-Check: PASSED

- lib/features/profile/data/security_controller.dart — FOUND
- test/features/profile/security_controller_test.dart — FOUND
- Commit 3e7bdec — FOUND (feat(22-02): create security_controller.dart)
- Commit 732232c — FOUND (test(22-02): add 8 passing security controller unit tests)
- 8/8 tests passed — VERIFIED
- 0 analyze errors — VERIFIED
