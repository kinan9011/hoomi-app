---
phase: 26-admin-panel-shell-users-unblock-requests
plan: "03"
subsystem: admin/data
tags: [admin, repository, dio, api]
dependency_graph:
  requires: ["26-01"]
  provides: ["26-04", "26-05"]
  affects: ["lib/features/admin/data/admin_repository.dart"]
tech_stack:
  added: []
  patterns: ["_guard() error mapping", "dual-shape list response", "Dio typed generics"]
key_files:
  modified:
    - lib/features/admin/data/admin_repository.dart
decisions:
  - "denyUnblockRequest uses positional String reason (not optional named) to match existing controller and test signatures"
  - "fetchUsers defaults match plan: page=1, pageSize=20, query=''"
  - "Paths use /api/v1/admin/ prefix — mirrors settings_repository.dart /api/v1/ convention"
metrics:
  duration: "~10 minutes"
  completed: "2026-05-17"
  tasks_completed: 1
  tasks_total: 1
  files_modified: 1
---

# Phase 26 Plan 03: Real AdminRepository Implementation Summary

**One-liner:** Dio-backed AdminRepository with 8 methods + _guard() error mapping — replaces UnimplementedError stubs.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Implement AdminRepository with 8 Dio methods | 77c07d2 | lib/features/admin/data/admin_repository.dart |

## What Was Built

Replaced the stub `AdminRepository` (all methods throwing `UnimplementedError`) with a real Dio-backed implementation mirroring `SettingsRepository`:

- `fetchUsers({page, pageSize, query})` — GET `/api/v1/admin/users` with query params
- `blockUser(id)` — PUT `/api/v1/admin/users/{id}/block` (204 void)
- `unblockUser(id)` — PUT `/api/v1/admin/users/{id}/unblock` (204 void)
- `deleteUser(id)` — DELETE `/api/v1/admin/users/{id}` (204 void)
- `assignRole(id, role)` — PUT `/api/v1/admin/users/{id}/role` with `{role: role}` body
- `fetchUnblockRequests()` — GET `/api/v1/admin/unblock-requests`, dual-shape response (List or `{items:[...]}`)
- `approveUnblockRequest(id)` — PUT `/api/v1/admin/unblock-requests/{id}/approve` (204 void)
- `denyUnblockRequest(id, reason)` — PUT `/api/v1/admin/unblock-requests/{id}/deny` with `{reason: reason}` body
- `_guard<T>()` — copied verbatim from `SettingsRepository`; catches `DioException`, re-throws typed inner or maps via `ApiErrorMapper.map(de)`

## Verification

- `flutter analyze lib/features/admin/data/ --no-fatal-infos` → **No issues found**
- `flutter test test/features/admin/` → **8 RED** (all failures in controller stubs, zero repository UnimplementedError — correct for this wave)

## Deviations from Plan

### Auto-fixed Issues

None — plan executed exactly as written.

**Note:** Plan spec said `denyUnblockRequest` should use named optional `{String? reason}`. Existing stub, controller, and tests all use positional `String reason`. Used positional to match the established contract — no behavioral change, just signature alignment.

## Known Stubs

None in this plan. Repository is fully implemented. Controllers remain stubbed (planned for plans 26-04/26-05).

## Threat Surface Scan

No new endpoints or auth paths beyond plan scope. All 8 methods call authenticated admin endpoints — server enforces 403 for non-superusers (T-26-03-01 mitigated server-side; client-side isSuperuser guard added in plan 26-07).

## Self-Check: PASSED

- `lib/features/admin/data/admin_repository.dart` exists with 8 real methods
- Commit `77c07d2` present in git log
- 0 analyze errors confirmed
- 8 RED tests confirmed (controller stubs, not repository)
