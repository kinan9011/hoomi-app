---
phase: 48-calendar-maintenance-analytics
plan: 03
subsystem: maintenance
tags: [flutter, riverpod, maintenance, ui, fab, filter-chips, snooze, item-picker]

# Dependency graph
requires:
  - phase: 48-calendar-maintenance-analytics
    plan: 02
    provides: snooze/setDateFilter/MaintenanceDateFilter controller API
provides:
  - MaintenanceScreen FAB with item picker dialog
  - Date filter chip row (All/This week/This month) with client-side filtering
  - Snooze button + bottom sheet on scheduled MaintenanceEntryCard
affects:
  - MAINT-01 (requirement now fully surfaced to UI)

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Navigator.of(context) captured before async gap to satisfy use_build_context_synchronously"
    - "_applyDateFilter helper applies date window per tab (scheduledDate vs completedDate)"
    - "FilterChip row as index=0 slot in ListView.builder (chip row + entries in single scroll)"
    - "_isScheduled guard used for both mark-complete and snooze buttons"

key-files:
  created: []
  modified:
    - lib/features/maintenance/ui/maintenance_screen.dart
    - lib/features/maintenance/ui/widgets/maintenance_entry_card.dart

key-decisions:
  - "Navigator.of(context) captured before first await to satisfy async-gap lint (use_build_context_synchronously)"
  - "_DateFilterChipRow rendered as item index 0 in ListView.builder — avoids nested Column/Expanded complexity"
  - "1-month snooze arithmetic: DateTime(base.year, base.month + 1, base.day) — Dart constructor handles month overflow"
  - "Snooze guarded by _isScheduled — identical guard to mark-complete button (T-48-06 mitigation)"

requirements-completed:
  - MAINT-01

# Metrics
duration: 15min
completed: 2026-05-20
---

# Phase 48 Plan 03: Maintenance screen UI — FAB, item picker, date filter chips, snooze sheet Summary

**FAB + searchable item picker dialog + MaintenanceFormSheet create flow; date filter chip row (All/This week/This month) with client-side filtering; snooze IconButton + bottom sheet on scheduled MaintenanceEntryCard**

## Performance

- **Duration:** 15 min
- **Started:** 2026-05-20T15:05:00Z
- **Completed:** 2026-05-20T15:20:00Z
- **Tasks:** 2
- **Files modified:** 2

## Accomplishments

- `FloatingActionButton` added to `MaintenanceScreen` Scaffold — opens `_ItemPickerDialog`
- `_ItemPickerDialog` (`ConsumerStatefulWidget`) — fetches items via `itemsRepositoryProvider.fetchItems(ItemsQuery(page:1, pageSize:100))`, provides TextField search, ListView item selection, returns item ID
- After item selected: shows `MaintenanceFormSheet(itemId:)`, then calls `maintenanceControllerProvider.notifier.load()` after close
- `_DateFilterChipRow` widget — `FilterChip` row for All/This week/This month calling `setDateFilter()`
- `_applyDateFilter` helper — filters by `scheduledDate` (scheduled tab) or `completedDate` (completed tab) with correct date window logic
- Chip row embedded as `index == 0` slot in `_buildList` ListView — single-scroll UX
- `Icons.snooze` `IconButton` added to `MaintenanceEntryCard` footer — guarded by `_isScheduled` (T-48-06 mitigated)
- `_showSnoozeSheet` bottom sheet with 3 `ListTile` options: 1 week, 2 weeks, 1 month
- `_snoozeOneMonth()` uses `DateTime(base.year, base.month + 1, base.day)` — Dart month overflow handled by constructor

## Task Commits

1. **Task 1: Add FAB, item picker dialog, and date filter chips to MaintenanceScreen** — `1237062` (feat)
2. **Task 2: Add snooze button and bottom sheet to MaintenanceEntryCard** — `03378c4` (feat)

## Files Created/Modified

- `lib/features/maintenance/ui/maintenance_screen.dart` — +235 lines: FAB, `_showItemPicker`, `_ItemPickerDialog`, `_DateFilterChipRow`, `_applyDateFilter`
- `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` — +106 lines: snooze `IconButton`, `_showSnoozeSheet`, `_snooze`, `_snoozeOneMonth`

## Decisions Made

- `Navigator.of(context)` captured before first `await` in `_showItemPicker` to satisfy `use_build_context_synchronously` lint without suppress comment
- Date filter chip row rendered as `index == 0` slot in `ListView.builder` itemBuilder — avoids nested `Column`/`Expanded` layout which would require `shrinkWrap: true` and hurt scroll performance
- `_snoozeOneMonth` arithmetic kept at call site per 48-02 decision: `DateTime(y, m+1, d).difference(base)` passed as `Duration` to controller's uniform `.add()` path

## Deviations from Plan

None — plan executed exactly as written. One deviation note: `Navigator.of(context).context` pattern used instead of raw `context` after async gap to cleanly satisfy lint without disable comment.

## Threat Model Coverage

| Threat ID | Status |
|-----------|--------|
| T-48-06 | Mitigated — snooze `IconButton` guarded by `_isScheduled`; `_showSnoozeSheet` only reachable for scheduled entries |
| T-48-07 | Mitigated — `try/catch` in `_loadItems` sets `_loading=false` on exception; UI shows "No items found" |

## Issues Encountered

None.

## User Setup Required

None.

## Next Phase Readiness

- MAINT-01 fully complete: data layer (48-02) + UI layer (48-03) both done
- Phase 48 now has CAL-01 (48-01), MAINT-01 (48-02/03), ANA-01 (48-04) all complete

## Self-Check: PASSED

- FOUND: lib/features/maintenance/ui/maintenance_screen.dart
- FOUND: lib/features/maintenance/ui/widgets/maintenance_entry_card.dart
- FOUND: .planning/phases/48-calendar-maintenance-analytics/48-03-SUMMARY.md
- FOUND commit: 1237062 (Task 1)
- FOUND commit: 03378c4 (Task 2)

---
*Phase: 48-calendar-maintenance-analytics*
*Completed: 2026-05-20*
