---
phase: 29-cross-cutting-auth-enhancements
plan: "03"
subsystem: auth
tags: [auth, blocked, state-machine]
dependency_graph:
  requires: [29-00, 29-01]
  provides: [AuthStatus.blocked detection in controller]
  affects: [lib/features/auth/auth_controller.dart]
tech_stack:
  added: []
  patterns: [blocked-guard before authenticated emit]
key_files:
  modified:
    - lib/features/auth/auth_controller.dart
decisions:
  - "Do not clear token on blocked — user stays authenticated enough to reach blocked screen and submit unblock request"
  - "Guard inserted before authenticated state emit in both checkSession and _completeAuthenticatedSession"
metrics:
  duration: ~5 minutes
  completed: 2026-05-17
---

# Phase 29 Plan 03: AuthStatus.blocked Detection in AuthController Summary

Wired `user.isBlocked` detection into both session paths so `AuthStatus.blocked` is emitted instead of `AuthStatus.authenticated` when the backend flags the user as blocked.

## Tasks

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Add isBlocked detection in checkSession + _completeAuthenticatedSession | 0c04180 | lib/features/auth/auth_controller.dart |

## Changes

- `checkSession`: after `currentUser()`, inserts blocked guard — emits `AuthStatus.blocked` with user + `keepSignedIn: true`, returns early
- `_completeAuthenticatedSession`: same guard using the method's `keepSignedIn` parameter; `pendingEmail` intentionally omitted from blocked state (not needed on blocked screen)

## Deviations from Plan

None — plan executed exactly as written. `AuthStatus.blocked` was already present from Plan 00.

## Verification

- `flutter analyze lib/features/auth/auth_controller.dart --no-fatal-infos` → No issues found
- `flutter test test/features/auth/auth_controller_blocked_test.dart --no-pub` → +2 All tests passed (BLK-01, BLK-02 GREEN)

## Self-Check: PASSED

- File modified: lib/features/auth/auth_controller.dart — confirmed
- Commit 0c04180 — confirmed
