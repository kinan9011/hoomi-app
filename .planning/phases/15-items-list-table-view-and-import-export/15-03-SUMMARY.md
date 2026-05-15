---
phase: 15-items-list-table-view-and-import-export
plan: "03"
subsystem: ui
tags: [flutter, riverpod, file_picker, share_plus, path_provider, go_router, data_table]

# Dependency graph
requires:
  - phase: 15-01
    provides: ItemsViewMode enum, setViewMode, importItems, exportItems, lookupByAssetId on ItemsController
  - phase: 15-02
    provides: ItemsTableView, ItemsSearchTipsSheet widgets; onInfoTap/onSubmitted params on ItemsSearchField

provides:
  - Complete Phase 15 items_list_screen.dart with AppBar overflow, view toggle, grid/table conditional, import/export flows, asset-ID shortcut, and search tips sheet
  - _AppBarAction private enum for type-safe overflow menu

affects:
  - items-list-screen
  - phase-16
  - phase-17

# Tech tracking
tech-stack:
  added:
    - file_picker (import CSV file selection)
    - share_plus (export CSV share sheet)
    - path_provider (temp directory for export file)
  patterns:
    - PopupMenuButton with private enum for type-safe AppBar overflow actions
    - Loading dialog dismissed in both success and catch paths (no try/finally) to prevent dialog leak
    - mounted guard before every post-await context usage
    - AppLocalizations captured inside async methods (not from build() scope)

key-files:
  created: []
  modified:
    - lib/features/items/ui/items_list_screen.dart

key-decisions:
  - "AppBar title shows itemsInventoryTitle; _ItemsHeader simplified to count label + view toggle buttons (no duplicate title)"
  - "Dialog dismiss uses try/catch (not try/finally) to prevent Navigator.pop on unmounted widget"
  - "Export has no loading dialog per CONTEXT.md decision (fast operation); error-only snackbar"
  - "Task 1 and Task 2 committed atomically in one commit (same single file, no logical split possible)"

patterns-established:
  - "Pattern: _AppBarAction private enum + PopupMenuButton<_AppBarAction> for type-safe overflow menus"
  - "Pattern: async method receives BuildContext param and captures l10n locally inside the method"

requirements-completed:
  - ITEM-04
  - ITEM-02

# Metrics
duration: 15min
completed: 2026-05-15
---

# Phase 15 Plan 03: Screen Wiring Summary

**Items list screen wired with DataTable view toggle, CSV import/export flows, asset-ID shortcut (#prefix), and search tips sheet — completing all Phase 15 user-accessible features**

## Performance

- **Duration:** ~15 min
- **Started:** 2026-05-15T11:26:00Z
- **Completed:** 2026-05-15T11:41:00Z
- **Tasks:** 3 (2 auto + 1 checkpoint auto-approved)
- **Files modified:** 1

## Accomplishments

- AppBar with `PopupMenuButton<_AppBarAction>` for Import CSV / Export CSV overflow actions
- `_ItemsHeader` extended with grid/table `IconButton` toggles using primary color on active mode
- Conditional grid/table rendering: `ItemsTableView` when `viewMode == table`, `ItemsResultsGrid` otherwise
- `_onImportCsv`: FilePicker → loading dialog → `importItems()` → dismiss + snackbar (dialog leak-safe via try/catch)
- `_onExportCsv`: `exportItems()` → temp file → `Share.shareXFiles` (no loading dialog per spec)
- `_onSearchSubmitted`: `#` prefix → `lookupByAssetId` → `context.go(itemDetail)` or not-found snackbar
- `_showSearchTipsSheet`: `showModalBottomSheet` → `ItemsSearchTipsSheet`
- `ItemsSearchField` call site wired with `onInfoTap` and `onSubmitted`

## Task Commits

1. **Tasks 1+2: AppBar, view toggle, import/export, asset-ID, tips (combined — single file)** - `d14a81e` (feat)
2. **Checkpoint: auto-approved** - no commit needed

**Plan metadata:** (docs commit below)

## Files Created/Modified

- `lib/features/items/ui/items_list_screen.dart` - Complete Phase 15 screen: AppBar overflow, _AppBarAction enum, _ItemsHeader view toggles, grid/table conditional, 4 new private methods

## Decisions Made

- `_ItemsHeader` title field removed — AppBar now owns the screen title; header shows only count label and view toggle buttons to avoid duplication
- `l10n` captured inside each async method via `AppLocalizations.of(context)!` (not from build scope) to avoid stale context issues
- Tasks 1 and 2 committed as a single atomic commit (both modify only `items_list_screen.dart`, no logical split)

## Deviations from Plan

None — plan executed exactly as written. `HoomiSpacing.radiusXl` exists (confirmed from `_showFilterSheet` usage in prior code), used as specified.

## Issues Encountered

`use_build_context_synchronously` linter infos (7 occurrences) after async gaps, all guarded by `!mounted` checks. These are `info` level only (0 errors), matching the project pattern in `item_form_attachment_section.dart`. No suppression needed since `--no-fatal-infos` is used in verify command.

## Known Stubs

None — all data flows wired to real controller methods from Plan 01.

## User Setup Required

None.

## Next Phase Readiness

Phase 15 complete. All three plans executed:
- Plan 01: Controller methods (setViewMode, importItems, exportItems, lookupByAssetId) + SharedPreferences persistence
- Plan 02: ItemsTableView, ItemsSearchTipsSheet, ItemsSearchField extensions
- Plan 03: Screen wiring (this plan)

Phase 16 (Maintenance CRUD) can proceed.

---
*Phase: 15-items-list-table-view-and-import-export*
*Completed: 2026-05-15*
