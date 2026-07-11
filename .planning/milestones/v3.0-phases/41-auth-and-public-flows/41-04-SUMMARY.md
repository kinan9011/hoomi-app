---
phase: 41-auth-and-public-flows
plan: "04"
subsystem: auth-ui
tags: [auth, blocked-screen, server-driven-ui, riverpod]
dependency_graph:
  requires:
    - 41-01 (fetchUnblockRequest, UnblockRequest model, l10n keys)
  provides:
    - lib/features/auth/ui/blocked_screen.dart (3-state server-driven UI)
  affects: []
tech_stack:
  added: []
  patterns:
    - initState async load with mounted guards (Pattern 4)
    - Silent error fallthrough to default UI state
    - Optimistic post-submit state via local bool
key_files:
  created: []
  modified:
    - lib/features/auth/ui/blocked_screen.dart
decisions:
  - "D-07/D-08: fetch error silently shows form — blocked users must not be locked out if status check fails"
  - "_submitted optimistic state drives pending card immediately after submit within session"
metrics:
  duration: "5 minutes"
  completed: "2026-05-20"
  tasks_completed: 2
  tasks_total: 2
  files_modified: 1
---

# Phase 41 Plan 04: BlockedScreen Server-Driven States Summary

**One-liner:** Replaced static BlockedScreen with 4-state server-driven UI — loading spinner, pending info card, denied reason card + re-submit form, and default form (null/error fallthrough).

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add state variables and initState load | 389aff1 | blocked_screen.dart |
| 2 | Implement 3-state UI in build() | 389aff1 | blocked_screen.dart |

Note: Tasks 1 and 2 were committed together — Task 1 state fields and initState were already present from a prior partial implementation; Task 2 was the substantial UI change.

## Verification

- `flutter analyze lib/features/auth/ui/blocked_screen.dart`: No issues found
- `_isLoadingRequest|UnblockStatus|blockedPendingTitle|blockedDeniedTitle` grep count: 8 matches
- Loading state: `CircularProgressIndicator.adaptive()` centered with `HoomiSpacing.lg` vertical padding
- Pending card: `colors.info` with `Icons.schedule_outlined`, `blockedPendingTitle/Body` keys
- Denied card: `colors.warning` with `Icons.warning_amber_outlined`, `blockedDeniedTitle` + `blockedDeniedBody(reason)`
- Default state: existing form preserved unchanged
- `_submitted` bool retained for optimistic pending display within session

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None — all states wired to real data (server response or local session bool).

## Threat Flags

None — UnblockRequest.reason is admin-entered text displayed only to the blocked user (T-41-04-01 accepted per plan).

## Self-Check: PASSED

- lib/features/auth/ui/blocked_screen.dart: FOUND and modified
- Commit 389aff1: verified in git log
- flutter analyze: No issues found
