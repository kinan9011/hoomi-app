---
phase: 11-item-detail-tabs
plan: "03"
subsystem: items-ui
tags: [flutter, riverpod, tabs, maintenance, lending, StateNotifierProvider, AutomaticKeepAliveClientMixin, phase-11, wave-2]
dependency_graph:
  requires:
    - 11-01 (LendingRecord, MaintenanceEntryCreate, MaintenanceEntryUpdate, MaintenanceEntrySummary, LendingRecordCreate, LendingReturnBody, createMaintenanceEntry, updateMaintenanceEntry, deleteMaintenanceEntry, fetchLendingRecords, createLendingRecord, markLendingReturned, deleteLendingRecord in items_repository)
    - 11-02 (stub MaintenanceTabView, LendingTabView stubs ready to be replaced; AutomaticKeepAliveClientMixin pattern established)
  provides:
    - maintenanceTabControllerProvider (StateNotifierProvider.family — no ..load() in factory)
    - MaintenanceTabController (load, createEntry, updateEntry, deleteEntry, markComplete)
    - MaintenanceTabState (initial, loading, loaded, failure; isSubmitting; copyWith with clearError/clearMutationError)
    - lendingTabControllerProvider (StateNotifierProvider.family — no ..load() in factory)
    - LendingTabController (load, createRecord, markReturned with D-10 reload, deleteRecord)
    - LendingTabState (initial, loading, loaded, failure; isSubmitting; copyWith with clear flags)
    - MaintenanceTabView (full CRUD — replaces stub)
    - LendingTabView (full CRUD — replaces stub)
    - MaintenanceEntryTile (status chip, mark-complete, edit, delete)
    - MaintenanceFormSheet (ConsumerStatefulWidget — inline validation, date picker, submit guard)
    - LendingRecordTile (status chip Active/Returned, mark-returned button, delete)
    - LendItemSheet (ConsumerStatefulWidget — inline validation, date pickers, submit guard)
  affects:
    - lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart (stub replaced)
    - lib/features/items/ui/widgets/tabs/lending_tab_view.dart (stub replaced)
    - 11-04 (ActivityTabView and ConditionHistoryTabView stubs still awaiting Wave 2)
tech_stack:
  added: []
  patterns:
    - StateNotifierProvider.family (non-codegen) — no ..load() in provider factory; widget initState triggers via addPostFrameCallback (D-05)
    - AutomaticKeepAliveClientMixin on both tab views — super.build(context) as first build() line
    - D-10: all lending mutations call load() after API call — no optimistic updates in view layer
    - D-11: markReturned reloads from API; record.returnedDate non-null → isReturned=true → Returned chip in LendingRecordTile
    - T-11-03-02: Dismissible confirmDismiss shows AlertDialog before delete/return (no immediate dismissal)
    - T-11-03-01/03: FilledButton disabled when _isSubmitting=true (double-submit guard)
    - inline validation (D-07/D-09): errorText set on submit attempt before calling controller
key_files:
  created:
    - lib/features/items/data/maintenance_tab_controller.dart
    - lib/features/items/data/lending_tab_controller.dart
    - lib/features/items/ui/widgets/maintenance_entry_tile.dart
    - lib/features/items/ui/widgets/maintenance_form_sheet.dart
    - lib/features/items/ui/widgets/lending_record_tile.dart
    - lib/features/items/ui/widgets/lend_item_sheet.dart
    - test/features/items/maintenance_tab_controller_test.dart
    - test/features/items/lending_tab_controller_test.dart
  modified:
    - lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart (stub replaced — full CRUD)
    - lib/features/items/ui/widgets/tabs/lending_tab_view.dart (stub replaced — full CRUD)
decisions:
  - "MaintenanceTabController.markComplete calls PUT /maintenance/{id} with completedDate=DateTime.now() — no separate PATCH endpoint (confirmed in RESEARCH.md A2)"
  - "Dismissible for active lending records uses both startToEnd (mark-returned) and endToStart (delete); returned records use endToStart only"
  - "LendingTabView sorts records newest-first by lentDate (null dates sort to end)"
  - "info-level lint prefer_initializing_formals in .initial() named constructors accepted — matches existing item_detail_controller.dart pattern"
metrics:
  duration: "~45 minutes"
  completed_date: "2026-05-14"
  tasks_completed: 2
  files_modified: 10
---

# Phase 11 Plan 03: Maintenance Tab and Lending Tab — Full CRUD Implementation

**MaintenanceTabController + LendingTabController (StateNotifierProvider.family, no lazy load in factory) + full MaintenanceTabView and LendingTabView replacing Wave 1 stubs, with tile widgets and bottom sheet forms implementing all D-05 through D-11 decisions**

## Performance

- **Duration:** ~45 min
- **Completed:** 2026-05-14
- **Tasks:** 2 (TDD: RED + GREEN for Task 1; full UI for Task 2)
- **Files modified:** 10

## Accomplishments

- Created `MaintenanceTabController` and `LendingTabController` as `StateNotifierProvider.family` instances with no `..load()` in their factories — lazy loading triggered by widget `initState` via `addPostFrameCallback` (D-05)
- Both controllers implement full mutation lifecycle: `isSubmitting=true` before API call, `load()` after success (D-10 for lending), `isSubmitting=false` and `mutationError` set on failure
- `markComplete` calls `updateMaintenanceEntry` (PUT, not PATCH) with `completedDate=DateTime.now()` — no separate mark-complete endpoint
- Replaced stub `MaintenanceTabView` and `LendingTabView` with full implementations using `AutomaticKeepAliveClientMixin` + `super.build(context)` as first build line
- Both tab views implement: `LoadingView` guard, `ErrorView` with retry, `EmptyStateView` with FAB action, `Stack` with `ListView.separated` + `Dismissible` tiles + `FloatingActionButton.extended`
- `Dismissible.confirmDismiss` gates all destructive actions with `AlertDialog` (T-11-03-02)
- `MaintenanceFormSheet` and `LendItemSheet` disable submit button when `_isSubmitting=true` (T-11-03-01, T-11-03-03)
- Inline validation on both forms: name error shown without snackbar on submit with empty required field (D-07, D-09)

## Task Commits

| Task | Description | Commit | Phase |
|------|-------------|--------|-------|
| 1 — RED | Add failing tests for both controllers | dbbd0b9 | TDD RED |
| 1 — GREEN | Implement MaintenanceTabController + LendingTabController | 22f67fe | TDD GREEN |
| 2 | Full UI: tab views, tiles, sheets | b007028 | feat |

## Files Created/Modified

- `lib/features/items/data/maintenance_tab_controller.dart` — new controller (22f67fe)
- `lib/features/items/data/lending_tab_controller.dart` — new controller (22f67fe)
- `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` — stub replaced with full CRUD (b007028)
- `lib/features/items/ui/widgets/tabs/lending_tab_view.dart` — stub replaced with full CRUD (b007028)
- `lib/features/items/ui/widgets/maintenance_entry_tile.dart` — new (b007028)
- `lib/features/items/ui/widgets/maintenance_form_sheet.dart` — new (b007028)
- `lib/features/items/ui/widgets/lending_record_tile.dart` — new (b007028)
- `lib/features/items/ui/widgets/lend_item_sheet.dart` — new (b007028)
- `test/features/items/maintenance_tab_controller_test.dart` — new (dbbd0b9)
- `test/features/items/lending_tab_controller_test.dart` — new (dbbd0b9)

## Decisions Made

- `markComplete` uses PUT endpoint (not PATCH) with `completedDate=DateTime.now()` — per RESEARCH.md A2 and RESEARCH.md Backend API section confirming no separate mark-complete PATCH endpoint
- `Dismissible` for active lending records handles both directions: `startToEnd` (mark-returned) and `endToStart` (delete); returned records get `endToStart` only — avoids confusing swipe gesture for already-returned items
- Lending list sorted newest-first by `lentDate` (null dates sorted to end)
- `info`-level `prefer_initializing_formals` lint in `.initial()` named constructors accepted — identical pattern to pre-existing `item_detail_controller.dart` (same lint, same style, not fixable without using `this.` which is disallowed by the const constructor)

## Deviations from Plan

None — plan executed exactly as written. All D-05 through D-11 requirements implemented. All STRIDE threat mitigations applied (T-11-03-01 through T-11-03-05).

## TDD Gate Compliance

- RED gate commit: dbbd0b9 (`test(11-03): add failing tests...`) — tests failed as expected before implementation
- GREEN gate commit: 22f67fe (`feat(11-03): implement MaintenanceTabController and LendingTabController`) — controllers pass all tests
- No REFACTOR phase needed — controller code was clean on first pass

## Known Stubs

None — all stubs from Plan 11-02 that this plan was responsible for (MaintenanceTabView, LendingTabView) have been fully implemented. The remaining stubs (ActivityTabView, ConditionHistoryTabView) are in scope for Plan 11-04.

## Threat Surface Scan

No new network endpoints, auth paths, file access patterns, or schema changes introduced beyond the plan's `<threat_model>`. All 5 threat mitigations applied:
- T-11-03-01: FilledButton disabled when `_isSubmitting=true` in LendItemSheet
- T-11-03-02: `Dismissible.confirmDismiss` shows AlertDialog before delete — applied in both tab views
- T-11-03-03: FilledButton disabled when `_isSubmitting=true` in MaintenanceFormSheet
- T-11-03-04: Backend enforces group ownership — client sends only record IDs from item's own list
- T-11-03-05: All lending mutations call `load()` after API call (D-10) — no optimistic updates

## Self-Check: PASSED

- `lib/features/items/data/maintenance_tab_controller.dart` — exists ✓
- `lib/features/items/data/lending_tab_controller.dart` — exists ✓
- `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` — full implementation (not stub) ✓
- `lib/features/items/ui/widgets/tabs/lending_tab_view.dart` — full implementation (not stub) ✓
- `lib/features/items/ui/widgets/maintenance_entry_tile.dart` — exists ✓
- `lib/features/items/ui/widgets/maintenance_form_sheet.dart` — exists ✓
- `lib/features/items/ui/widgets/lending_record_tile.dart` — exists ✓
- `lib/features/items/ui/widgets/lend_item_sheet.dart` — exists ✓
- `test/features/items/maintenance_tab_controller_test.dart` — exists ✓
- `test/features/items/lending_tab_controller_test.dart` — exists ✓
- Commits dbbd0b9, 22f67fe, b007028 verified in git log ✓
- `maintenanceTabControllerProvider` factory has no `..load()` ✓
- `lendingTabControllerProvider` factory has no `..load()` ✓
- `super.build(context)` as first build line in both tab views ✓
- `addPostFrameCallback` present in both tab views ✓
- `flutter analyze lib/features/items/ --no-pub` — 0 errors, 0 warnings, 33 info (pre-existing pattern) ✓
