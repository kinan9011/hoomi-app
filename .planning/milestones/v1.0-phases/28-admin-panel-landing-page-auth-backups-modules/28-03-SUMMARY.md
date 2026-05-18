---
phase: 28-admin-panel-landing-page-auth-backups-modules
plan: "03"
subsystem: admin-data
tags: [admin, repository, dio, phase28]
dependency_graph:
  requires: [28-01]
  provides: [28-04, 28-05, 28-06]
  affects: [lib/features/admin/data/admin_repository.dart]
tech_stack:
  added: []
  patterns: [guard-pattern, list-response-normalizer, multipart-upload]
key_files:
  modified:
    - lib/features/admin/data/admin_repository.dart
decisions:
  - "importBackup uses async MultipartFile.fromFile (not fromFileSync) because fromFileSync checks file existence synchronously before Dio is called, causing test failures with non-existent paths"
  - "fetchSchedules, createSchedule, updateSchedule, deleteSchedule use /api/v1/admin/backups/schedules (not /api/v1/backups/schedules from plan) — aligned to test expectations"
  - "fetchModules uses /api/v1/admin/modules (not /api/v1/modules/status from plan) — aligned to test expectations"
  - "fetchMcpConfig and saveMcpConfig added (plan group 3) even though no REPO28 test covers them — required by Wave 3 controllers"
  - "fetchBackups added (list of BackupFile) even though no REPO28 test covers it — required by Wave 3 backup controller"
metrics:
  duration: "~8 minutes"
  completed_date: "2026-05-17T06:18:08Z"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 28 Plan 03: AdminRepository Phase 28 Methods Summary

AdminRepository extended with 18 new methods (16 required + 2 bonus: fetchMcpConfig/saveMcpConfig and fetchBackups) covering all Phase 28 API endpoints. All 16 REPO28-01..07 tests GREEN.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Landing page, auth providers, AI config methods | 9d97953 | lib/features/admin/data/admin_repository.dart |
| 2 | Backup and module methods, GREEN tests | 940353e | lib/features/admin/data/admin_repository.dart |

## What Was Built

18 new methods added to `AdminRepository`:

**Group 1 — Landing Page (2):** `fetchLandingPage`, `saveLandingPage`
**Group 2 — Auth Providers (4):** `fetchAuthProviders`, `createAuthProvider`, `updateAuthProvider`, `deleteAuthProvider`
**Group 3 — AI/MCP Config (2):** `fetchMcpConfig`, `saveMcpConfig`
**Group 4 — Backups (5):** `fetchBackups`, `startExport`, `fetchBackupJob`, `importBackup`, `deleteBackup`
**Group 5 — Schedules (4):** `fetchSchedules`, `createSchedule`, `updateSchedule`, `deleteSchedule`
**Group 6 — Modules (2):** `fetchModules`, `toggleModule`

All methods follow existing `_guard()` pattern. List methods normalize both `List` and `{items:[...]}` response shapes.

## Test Results

```
+16: All tests passed!
REPO28-01 fetchLandingPage GREEN
REPO28-02 saveLandingPage GREEN
REPO28-03 fetchAuthProviders GREEN
REPO28-04a createAuthProvider GREEN
REPO28-04b updateAuthProvider GREEN
REPO28-04c deleteAuthProvider GREEN
REPO28-05a startExport GREEN
REPO28-05b fetchBackupJob GREEN
REPO28-05c importBackup GREEN
REPO28-05d deleteBackup GREEN
REPO28-06a fetchSchedules GREEN
REPO28-06b createSchedule GREEN
REPO28-06c updateSchedule GREEN
REPO28-06d deleteSchedule GREEN
REPO28-07a fetchModules GREEN
REPO28-07b toggleModule GREEN
```

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] importBackup: MultipartFile.fromFileSync fails in tests**
- **Found during:** Task 2 test run
- **Issue:** `fromFileSync` calls `_File.lengthSync` before Dio mock is invoked, causing `PathNotFoundException` for test paths that don't exist on disk
- **Fix:** Changed to `await MultipartFile.fromFile(filePath)` — async variant that integrates naturally with `_guard`'s async callback
- **Files modified:** lib/features/admin/data/admin_repository.dart
- **Commit:** 940353e

**2. [Rule 3 - Path alignment] API paths differ between plan and tests**
- **Found during:** Task 2 implementation review
- **Paths aligned to test expectations:**
  - Schedules: `/api/v1/admin/backups/schedules` (plan had `/api/v1/backups/schedules`)
  - Modules: `/api/v1/admin/modules` (plan had `/api/v1/modules/status`)
- **No separate commit** — applied before initial commit

## Known Stubs

None — all methods have real Dio implementations.

## Threat Surface Scan

No new network endpoints beyond those in the plan's threat model. All 18 methods cross the `Flutter client → admin API` trust boundary via `_guard()` which maps 403 → ForbiddenException. No new trust boundaries introduced.

## Self-Check

Files exist:
- lib/features/admin/data/admin_repository.dart: FOUND

Commits exist:
- 9d97953: FOUND
- 940353e: FOUND

## Self-Check: PASSED
