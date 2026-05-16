---
plan: 19-01
phase: 19
subsystem: calendar/data
tags: [calendar, riverpod, state-notifier, maintenance-api, table-calendar]
requires: []
provides: [calendarControllerProvider, CalendarController, CalendarState, CalendarRepository, calendarRepositoryProvider, MaintenanceRepository, maintenanceRepositoryProvider]
affects: []
tech-stack:
  added: [table_calendar ^3.1.3 (resolves 3.2.0)]
  patterns: [StateNotifier, Provider, parallel Future.wait fetch, UTC DateTime key normalization, all-page pagination loop]
key-files:
  created:
    - pubspec.yaml (table_calendar: ^3.1.3 added)
    - lib/features/maintenance/data/maintenance_repository.dart
    - lib/features/calendar/data/calendar_repository.dart
    - lib/features/calendar/data/calendar_controller.dart
  modified:
    - pubspec.lock (table_calendar 3.2.0 + simple_gesture_detector 0.2.1 added)
decisions:
  - "CalendarRepository injects MaintenanceRepository (not dioProvider directly) — avoids duplicating _guard wrapper"
  - "MaintenancePage defined as plain Dart class in maintenance_repository.dart — worktree predates phase 16, no Freezed regeneration needed"
  - "eventsForDay exposed on both CalendarState and CalendarController for UI flexibility"
metrics:
  duration: "~12 minutes"
  completed: "2026-05-16"
  tasks: 3
  files: 4
---

# Phase 19 Plan 01: Data Layer — CalendarRepository, CalendarController, CalendarState Summary

**One-liner:** UTC-keyed calendar data layer using parallel all-page maintenance fetches, month-level cache, and StateNotifier state management via table_calendar ^3.1.3.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Add table_calendar to pubspec | 64858ab | pubspec.yaml, pubspec.lock |
| 2 | Create MaintenanceRepository + CalendarRepository | f45029a | lib/features/maintenance/data/maintenance_repository.dart, lib/features/calendar/data/calendar_repository.dart |
| 3 | Create CalendarController + CalendarState | ad7cc7f | lib/features/calendar/data/calendar_controller.dart |

## Verification Results

```
grep 'table_calendar' pubspec.yaml
→ table_calendar: ^3.1.3 ✓

flutter pub get
→ Resolved table_calendar 3.2.0 (semver-compatible with ^3.1.3) ✓

flutter analyze lib/features/calendar/
→ No issues found! (ran in 0.8s) ✓

Identifiers present: CalendarRepository, calendarRepositoryProvider,
  CalendarController, calendarControllerProvider, CalendarState,
  CalendarLoadStatus ✓

DateTime.utc occurrences: 5 (repository key build + controller key build,
  cache key, getEventsForDay, eventsForDay) ✓
```

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Created lib/features/maintenance/data/maintenance_repository.dart**
- **Found during:** Task 2
- **Issue:** `maintenanceRepositoryProvider` (from Phase 16) absent from worktree. Worktree branch point is phase 13; Phase 16 maintenance feature (standalone `/api/v1/maintenance` client) was never merged into this worktree branch.
- **Fix:** Created `maintenance_repository.dart` with `MaintenanceRepository` and `maintenanceRepositoryProvider`. `MaintenancePage` defined as a plain Dart class (not Freezed) to avoid running `build_runner` on the entire worktree.
- **Files modified:** lib/features/maintenance/data/maintenance_repository.dart (new)
- **Commit:** f45029a

## Architecture Notes

- `CalendarRepository` delegates all API calls to `MaintenanceRepository.fetchMaintenance` — no direct Dio usage; `_guard` wrapper re-used from maintenance layer.
- `_fetchAllPages` loop terminates when `allItems.length >= result.total` using API-provided `total` field.
- `fetchMonthEvents` filters by `month.year + month.month` after merging scheduled + completed — handles edge cases where API returns entries from adjacent months.
- `CalendarState.loadedMonths` uses `DateTime.utc(year, month)` keys; `eventsByDay` uses `DateTime.utc(y, m, d)` keys — consistent UTC normalization throughout.
- `calendarControllerProvider` has no `..load()` call — `CalendarScreen.initState` will trigger via `addPostFrameCallback` (same pattern as MaintenanceController).

## Known Stubs

None — data layer is fully implemented. No placeholder values flow to UI.

## Threat Flags

None — `CalendarRepository` inherits `MaintenanceRepository`'s error propagation via `ApiErrorMapper` (T-19-01 accepted). DateTime UTC normalization enforced at both build and lookup sites (T-19-02 mitigated).

## Self-Check: PASSED

- lib/features/maintenance/data/maintenance_repository.dart — FOUND
- lib/features/calendar/data/calendar_repository.dart — FOUND
- lib/features/calendar/data/calendar_controller.dart — FOUND
- Commit 64858ab (pubspec) — FOUND
- Commit f45029a (repositories) — FOUND
- Commit ad7cc7f (controller) — FOUND
- flutter analyze: 0 errors — PASSED
