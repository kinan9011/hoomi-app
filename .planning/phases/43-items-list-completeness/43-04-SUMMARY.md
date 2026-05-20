---
phase: 43-items-list-completeness
plan: "04"
subsystem: ui
tags: [flutter, riverpod, popup-menu, share-plus, bulk-actions, item-card]

# Dependency graph
requires:
  - phase: 43-items-list-completeness
    provides: "saveAsTemplate/exportSelected controller methods (43-02), DuplicateItemDialog onSuccess callback (43-01)"
provides:
  - "ItemCard PopupMenuButton with Save as Template and Duplicate actions (hidden in selection mode)"
  - "ItemsResultsGrid callbacks wired to controller: saveAsTemplate shows SnackBar, duplicate opens DuplicateItemDialog"
  - "BulkActionSheet Export selected OutlinedButton with onExport callback"
  - "items_list_screen _onExportSelected() using share_plus Share.shareXFiles"
affects:
  - "Any widget embedding ItemCard or ItemsResultsGrid"
  - "Any screen using BulkActionSheet"

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "File-private enum (_ItemCardAction) for PopupMenuButton type safety"
    - "Extract _buildCard helper to avoid repeating ItemCard constructor in LayoutBuilder branches"
    - "StatelessWidget → ConsumerWidget promotion when callback wiring needs ref"

key-files:
  created: []
  modified:
    - lib/features/items/ui/widgets/item_card.dart
    - lib/features/items/ui/widgets/items_results_grid.dart
    - lib/features/items/ui/widgets/bulk_action_sheet.dart
    - lib/features/items/ui/items_list_screen.dart

key-decisions:
  - "Used Share.shareXFiles (existing pattern in _onExportCsv) instead of SharePlus.instance.share — matches installed share_plus API in the project"
  - "Promoted ItemsResultsGrid from StatelessWidget to ConsumerWidget to read itemsControllerProvider inline in callbacks"
  - "Export button width set to double.infinity matching Apply button for consistent sheet layout"

patterns-established:
  - "PopupMenuButton in card trailing row (not wrapping GestureDetector) to avoid tap conflicts"
  - "BulkActionSheet.onExport callback pattern: sheet pops itself then calls callback, keeping sheet decoupled from file I/O"

requirements-completed:
  - ITEMS-07
  - ITEMS-08
  - ITEMS-09

# Metrics
duration: 12min
completed: 2026-05-20
---

# Phase 43 Plan 04: ItemCard PopupMenuButton + BulkActionSheet Export Summary

**PopupMenuButton (more_vert) on ItemCard with Save as Template and Duplicate actions, plus Export selected OutlinedButton in BulkActionSheet wired via share_plus**

## Performance

- **Duration:** 12 min
- **Started:** 2026-05-20T00:00:00Z
- **Completed:** 2026-05-20T00:12:00Z
- **Tasks:** 2
- **Files modified:** 4

## Accomplishments
- ItemCard now shows a PopupMenuButton with two actions (Save as Template, Duplicate), hidden when isSelectionMode is true
- ItemsResultsGrid promoted to ConsumerWidget; wires onSaveAsTemplate (SnackBar on success/error) and onDuplicate (DuplicateItemDialog with onSuccess refresh)
- BulkActionSheet gains optional onExport callback rendering an OutlinedButton with itemsBulkExportSelected label
- items_list_screen._onExportSelected() exports selected items CSV via share_plus using same pattern as existing _onExportCsv

## Task Commits

Each task was committed atomically:

1. **Task 1: Add PopupMenuButton to ItemCard and wire through ItemsResultsGrid** - `3e18aeb` (feat)
2. **Task 2: Add Export selected button to BulkActionSheet and wire in items_list_screen** - `d68e7dd` (feat)

## Files Created/Modified
- `lib/features/items/ui/widgets/item_card.dart` - Added _ItemCardAction enum, onSaveAsTemplate/onDuplicate params, PopupMenuButton in trailing row guarded by !isSelectionMode
- `lib/features/items/ui/widgets/items_results_grid.dart` - Promoted to ConsumerWidget, extracted _buildCard helper, wired both new callbacks
- `lib/features/items/ui/widgets/bulk_action_sheet.dart` - Added onExport param and OutlinedButton.icon for export
- `lib/features/items/ui/items_list_screen.dart` - Added _onExportSelected method, passes onExport to BulkActionSheet

## Decisions Made
- Used `Share.shareXFiles` (not `SharePlus.instance.share`) to match the share_plus API already in use by `_onExportCsv` in the same file
- Extracted `_buildCard` helper in ItemsResultsGrid to avoid duplicating ItemCard constructor across the compact Column and GridView.builder branches

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered
None.

## User Setup Required
None - no external service configuration required.

## Next Phase Readiness
- All Wave 3 action UI complete: PopupMenuButton, Duplicate dialog with refresh, Export selected
- ITEMS-07, ITEMS-08, ITEMS-09 satisfied
- Phase 43 plans 01-04 complete

---
*Phase: 43-items-list-completeness*
*Completed: 2026-05-20*
