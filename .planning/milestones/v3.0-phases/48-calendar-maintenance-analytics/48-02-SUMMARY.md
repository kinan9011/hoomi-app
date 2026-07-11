---
phase: 48-calendar-maintenance-analytics
plan: 02
subsystem: maintenance
tags: [flutter, riverpod, maintenance, repository, state-management, dio]

# Dependency graph
requires:
  - phase: 48-calendar-maintenance-analytics
    provides: research confirming maintenance_repository/controller structure
provides:
  - MaintenanceRepository.snoozeEntry (PUT /api/v1/maintenance/{id})
  - MaintenanceDateFilter enum (all/thisWeek/thisMonth)
  - MaintenanceState.dateFilter field with copyWith support
  - MaintenanceController.setDateFilter method
  - MaintenanceController.snooze(entry, duration) method
affects:
  - 48-03 (depends on snoozeEntry, snooze, MaintenanceDateFilter being importable)

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "_guard + _dio.put pattern for mutation repository methods"
    - "Manual copyWith on state classes (no freezed/build_runner)"
    - "snooze controller method mirrors markComplete pattern (isSubmitting guard + load() refresh)"

key-files:
  created: []
  modified:
    - lib/features/maintenance/data/maintenance_repository.dart
    - lib/features/maintenance/data/maintenance_controller.dart

key-decisions:
  - "snoozeEntry uses toUtc().toIso8601String() for well-formed ISO 8601 scheduledDate"
  - "1-month snooze arithmetic handled at call site (DateTime constructor, not Duration(days:30)); controller uses .add(duration) uniformly"
  - "Null scheduledDate fallback: (entry.scheduledDate ?? DateTime.now()) prevents distant-past snooze"
  - "setDateFilter does not trigger reload — filter applied client-side by UI"
  - "switchTab resets dateFilter to all alongside tab reset"

patterns-established:
  - "Mutation methods: isSubmitting=true → try/await repository → await load() → isSubmitting=false / catch mutationError"

requirements-completed:
  - MAINT-01

# Metrics
duration: 12min
completed: 2026-05-20
---

# Phase 48 Plan 02: Maintenance snooze repository + controller Summary

**snoozeEntry PUT /api/v1/maintenance/{id} in repository, MaintenanceDateFilter enum (all/thisWeek/thisMonth), snooze(entry, duration) and setDateFilter() on MaintenanceController**

## Performance

- **Duration:** 12 min
- **Started:** 2026-05-20T14:30:00Z
- **Completed:** 2026-05-20T14:42:00Z
- **Tasks:** 2
- **Files modified:** 2

## Accomplishments

- snoozeEntry in MaintenanceRepository — PUT /api/v1/maintenance/{id} with name + scheduledDate fields, mirroring markComplete pattern
- MaintenanceDateFilter enum added to controller file with values: all, thisWeek, thisMonth
- MaintenanceState extended with dateFilter field (default: all), copyWith support, and initial() constructor assignment
- switchTab() now resets dateFilter to all on tab switch
- setDateFilter(filter) added — sets state.dateFilter without triggering reload
- snooze(entry, duration) added — null-safe base date, delegates to _repository.snoozeEntry, calls load() after

## Task Commits

1. **Task 1: Add snoozeEntry to MaintenanceRepository** - `bf5cd31` (feat)
2. **Task 2: Add MaintenanceDateFilter enum, dateFilter state, setDateFilter, and snooze to MaintenanceController** - `a367a2e` (feat)

## Files Created/Modified

- `lib/features/maintenance/data/maintenance_repository.dart` — added snoozeEntry method after markComplete
- `lib/features/maintenance/data/maintenance_controller.dart` — added MaintenanceDateFilter enum, dateFilter field/copyWith/initial, switchTab reset, setDateFilter, snooze

## Decisions Made

- 1-month snooze arithmetic delegated to call site (UI uses `DateTime(d.year, d.month + 1, d.day).difference(d)`); controller just calls `.add(duration)` uniformly — avoids month-overflow bugs in library code
- setDateFilter does not reload — filter is applied client-side in a follow-on plan (48-03)
- Null scheduledDate falls back to DateTime.now() to prevent scheduling in the distant past

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered

None.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- Plan 48-03 (Wave 2) can proceed immediately — snoozeEntry, snooze, MaintenanceDateFilter, and setDateFilter are all importable
- dateFilter field exists in state but is not yet used for filtering — 48-03 implements the UI filter chip and filtered list display

---
*Phase: 48-calendar-maintenance-analytics*
*Completed: 2026-05-20*
