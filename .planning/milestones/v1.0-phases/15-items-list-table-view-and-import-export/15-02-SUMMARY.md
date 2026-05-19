---
phase: 15
plan: "02"
subsystem: items-ui-widgets
tags: [flutter, datatable, widgets, search, ui]
dependency_graph:
  requires: [15-01]
  provides: [items-table-view-widget, items-search-tips-sheet, items-search-field-extended]
  affects: [15-03]
tech_stack:
  added: []
  patterns: [DataTable-horizontal-scroll, prop-driven-sort, modal-bottom-sheet-tip-sheet]
key_files:
  created:
    - lib/features/items/ui/widgets/items_table_view.dart
    - lib/features/items/ui/widgets/items_search_tips_sheet.dart
  modified:
    - lib/features/items/ui/widgets/items_search_field.dart
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
decisions:
  - "ItemsSort imported from item_models.dart (not items_controller.dart) — enum lives in models layer"
  - "onSort callback uses named params (col, asc) to avoid lint warnings on unused params"
metrics:
  duration: "~20 min"
  completed: "2026-05-15"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 15 Plan 02: Table View Widgets Summary

DataTable widget, search tips modal, and extended search field — all widget surface area for Phase 15 isolated and ready for screen wiring in Plan 03.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create ItemsTableView widget | 0a477d9 | items_table_view.dart (new) |
| 2 | Create ItemsSearchTipsSheet + extend ItemsSearchField | f70447a | items_search_tips_sheet.dart (new), items_search_field.dart (modified) |

## What Was Built

**ItemsTableView** (`items_table_view.dart`): StatelessWidget wrapping `DataTable` inside `SingleChildScrollView(scrollDirection: Axis.horizontal)`. Sort state is entirely prop-driven — `sortColumnIndex` and `sortAscending` computed from the `sort: ItemsSort` prop. Name column (col 0) and Value column (col 3, numeric:true) are sortable via `onSort` callback; Category, Location, Condition columns have no `onSort`. Each `DataRow.onSelectChanged` fires `onRowTap(item.id)`. Cell values: name with ellipsis overflow, itemType??'—', location?.name??'—', insuranceValue??purchasePrice formatted to 2dp or '—', condition??'—'.

**ItemsSearchTipsSheet** (`items_search_tips_sheet.dart`): `StatelessWidget` modal bottom sheet with drag handle (32×4 container, onSurfaceVariant.withAlpha(80)), title using `titleLarge`, and three `_TipRow` entries (keyword / filter / asset-id) with icon, spacer, and expanded label text.

**ItemsSearchField extension**: Added optional `onInfoTap: VoidCallback?` and `onSubmitted: ValueChanged<String>?`. Suffix icon priority: text.isNotEmpty → clear button; text.isEmpty && onInfoTap != null → `Icons.info_outline` IconButton; else → null. All existing call sites compile unchanged.

## Deviations from Plan

**1. [Rule 1 - Bug] Regenerated l10n after gen-l10n not yet run in worktree**
- Found during: Task 1 analysis pass
- Issue: `app_localizations.dart` in worktree did not yet contain new keys from Plan 01 (`itemsTableCol*`, `itemsSearchTips*`)
- Fix: Ran `flutter gen-l10n`; staged generated files with Task 2 commit
- Files modified: lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart

**2. [Rule 1 - Lint] Removed unused import and fixed onSort param names**
- Found during: Task 1 analysis
- Issue: `items_controller.dart` import unused (ItemsSort lives in item_models.dart); `(_, __)` params triggered `unnecessary_underscores` lint, then `_2` triggered `no_leading_underscores` lint
- Fix: Removed unused import; renamed params to `(col, asc)`
- Files modified: items_table_view.dart

## Known Stubs

None. All cell values render real data from `ItemSummary` fields.

## Threat Flags

None. Widgets render same data surface as existing ItemCard. No new network, auth, or file access patterns introduced.

## Self-Check: PASSED

- lib/features/items/ui/widgets/items_table_view.dart — EXISTS
- lib/features/items/ui/widgets/items_search_tips_sheet.dart — EXISTS
- lib/features/items/ui/widgets/items_search_field.dart — MODIFIED
- Commit 0a477d9 — EXISTS
- Commit f70447a — EXISTS
- `flutter analyze` 3 files — 0 errors, 0 warnings
