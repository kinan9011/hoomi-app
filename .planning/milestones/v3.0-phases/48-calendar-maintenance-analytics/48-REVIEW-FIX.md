---
phase: 48-calendar-maintenance-analytics
fixed_at: 2026-05-20T16:30:00Z
review_path: .planning/phases/48-calendar-maintenance-analytics/48-REVIEW.md
iteration: 1
findings_in_scope: 7
fixed: 7
skipped: 0
status: all_fixed
---

# Phase 48: Code Review Fix Report

**Fixed at:** 2026-05-20T16:30:00Z
**Source review:** .planning/phases/48-calendar-maintenance-analytics/48-REVIEW.md
**Iteration:** 1

**Summary:**
- Findings in scope: 7 (CR-01, CR-02, CR-03, WR-01, WR-02, WR-03, WR-04)
- Fixed: 7
- Skipped: 0

## Fixed Issues

### CR-01: `fetchMaintenance` ignores `page`/`pageSize` params and lies about `total`

**Files modified:** `lib/features/maintenance/data/maintenance_repository.dart`
**Commit:** 9c4eb7e
**Applied fix:** Changed `_dio.get<List<dynamic>>` to `get<Map<String, dynamic>>`, added `page` and `pageSize` to `queryParameters`, and replaced manual list-construction with `MaintenancePage.fromJson(response.data ?? {})`. The `MaintenancePage` model already has a generated `fromJson` that reads `items`, `total`, `page`, `pageSize` from the envelope — confirmed by reading `item_models.g.dart`.

---

### CR-02: Double snooze offset when `scheduledDate` is null

**Files modified:** `lib/features/maintenance/data/maintenance_controller.dart`, `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart`
**Commit:** 281f8ea
**Applied fix:** Added `snoozeToDate(entry, DateTime newScheduledDate)` to `MaintenanceController` — controller now owns the repository call directly with the computed date. Updated `_snoozeOneMonth()` in the card to compute `newDate` and call `snoozeToDate(widget.entry, newDate)` instead of pre-computing a Duration and relying on the controller to add it to the same base. The original `snooze(Duration)` method is retained for the 1-week/2-week paths which pass a fixed duration.

---

### CR-03: `context` used after `await` without `mounted` check

**Files modified:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart`
**Commit:** 59851c8
**Applied fix:** Added `if (mounted)` guard before each `_snooze`/`_snoozeOneMonth` call inside the snooze sheet `onTap` callbacks. The calls are synchronous within the callback but occur after `Navigator.pop(ctx)` which resolves the sheet — the outer `await showModalBottomSheet` then returns and any subsequent `ref` access is guarded.

---

### WR-01: `thisWeek` filter is one-sided — includes all future entries

**Files modified:** `lib/features/maintenance/ui/maintenance_screen.dart`
**Commit:** db2dcf0
**Applied fix:** Added an upper bound `weekEnd = now.add(const Duration(days: 7))` and changed the condition to `d.isAfter(weekStart) && d.isBefore(weekEnd)`, matching entries within a 14-day window centred on now (7 days back, 7 days forward).

---

### WR-02: `loadMore` guard fragility — `isLoadingMore` not reset on `load()` success

**Files modified:** `lib/features/maintenance/data/maintenance_controller.dart`
**Commit:** a8153d3
**Applied fix:** Added `isLoadingMore: false` to the `copyWith` in `load()`'s success path as a defensive reset. This ensures that if `load()` is called while a `loadMore` is in-flight (e.g., from `switchTab`, `refresh`, or a mutation), `isLoadingMore` is cleared and the UI guard is consistent.

---

### WR-03: `_guard` re-throws raw `Exception` bypassing `ApiErrorMapper`

**Files modified:** `lib/features/maintenance/data/maintenance_repository.dart`
**Commit:** c0b8609
**Applied fix:** Removed the `error.error` pre-check block entirely. All `DioException`s are now routed through `ApiErrorMapper.map(error)` with no bypass path. `ApiErrorMapper` handles wrapped exceptions internally.

---

### WR-04: Load-more spinner appears with zero visible entries

**Files modified:** `lib/features/maintenance/ui/maintenance_screen.dart`
**Commit:** 8b140f9
**Applied fix:** Introduced local variable `displayEntries.isNotEmpty` check so `itemCount` only adds the spinner slot when the client-side filtered list is non-empty. Added explanatory comment documenting why the guard is needed (client-side filter vs server-side `hasMore`).

---

## Skipped Issues

None.

---

_Fixed: 2026-05-20T16:30:00Z_
_Fixer: Claude (gsd-code-fixer)_
_Iteration: 1_
