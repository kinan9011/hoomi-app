---
phase: 35-new-and-missing-screens
plan: "01"
subsystem: core-widgets
tags: [widgets, bottom-sheet, delete-confirmation, material3]
dependency_graph:
  requires: []
  provides: [ConfirmDeleteSheet, migrated-delete-dialogs]
  affects: [item-delete, location-delete, tag-delete]
tech_stack:
  added: []
  patterns: [Material3 bottom sheet destructive confirmation, static show() helper pattern]
key_files:
  created:
    - lib/core/widgets/confirm_delete_sheet.dart
  modified:
    - lib/features/items/ui/widgets/item_delete_dialog.dart
    - lib/features/locations/ui/widgets/location_delete_dialog.dart
    - lib/features/tags/ui/widgets/tag_delete_dialog.dart
    - lib/features/items/ui/widgets/tabs/details_tab_view.dart
    - lib/features/locations/ui/widgets/location_tree_row.dart
    - lib/features/tags/ui/widgets/tag_board_section.dart
decisions:
  - Used onSurface/onSurfaceVariant/outlineVariant for color tokens (HoomiColors lacks ink/inkSoft/hairlineSoft)
  - Wired location delete to taxonomyControllerProvider.deleteLocation (pre-existing no-op bug)
  - Converted LocationTreeRow from StatelessWidget to ConsumerWidget to enable delete
metrics:
  duration: ~10min
  completed: "2026-05-19"
  tasks_completed: 2
  tasks_total: 2
  files_created: 1
  files_modified: 6
---

# Phase 35 Plan 01: ConfirmDeleteSheet Widget Summary

ConfirmDeleteSheet reusable bottom sheet with HoomiColors.danger styling; three AlertDialog delete widgets migrated to static show() helpers using showModalBottomSheet.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create ConfirmDeleteSheet widget | 3b9239c | lib/core/widgets/confirm_delete_sheet.dart |
| 2 | Migrate 3 legacy delete dialogs to ConfirmDeleteSheet | ac9260e | item_delete_dialog.dart, location_delete_dialog.dart, tag_delete_dialog.dart, details_tab_view.dart, location_tree_row.dart, tag_board_section.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Wired missing location delete action**
- **Found during:** Task 2
- **Issue:** `LocationDeleteDialog` callsite in `location_tree_row.dart` did not pass `onConfirm` — the delete button showed a dialog but never actually deleted the location (pre-existing no-op).
- **Fix:** Converted `LocationTreeRow` from `StatelessWidget` to `ConsumerWidget`, wired `onConfirm` to `ref.read(taxonomyControllerProvider.notifier).deleteLocation(node.id)`.
- **Files modified:** `lib/features/locations/ui/widgets/location_tree_row.dart`
- **Commit:** ac9260e

**2. [Rule 1 - Color tokens] Used actual HoomiColors fields**
- **Found during:** Task 1
- **Issue:** Plan spec referenced `colors.ink`, `colors.inkSoft`, `colors.hairlineSoft` which do not exist in `HoomiColors` ThemeExtension.
- **Fix:** Used `colors.onSurface` (title text), `colors.onSurfaceVariant` (description + keep button), `colors.outlineVariant` (drag handle) — semantically equivalent tokens from the existing color extension.
- **Files modified:** `lib/core/widgets/confirm_delete_sheet.dart`
- **Commit:** 3b9239c

## Verification

- flutter analyze on lib/ reports zero errors
- No AlertDialog in any of the 3 migrated files (only in doc comments)
- showModalBottomSheet confirmed in all 3 dialog files
- All callsites updated: details_tab_view, location_tree_row, tag_board_section

## Known Stubs

None.

## Self-Check: PASSED

- lib/core/widgets/confirm_delete_sheet.dart — FOUND
- lib/features/items/ui/widgets/item_delete_dialog.dart — FOUND (rewritten)
- lib/features/locations/ui/widgets/location_delete_dialog.dart — FOUND (rewritten)
- lib/features/tags/ui/widgets/tag_delete_dialog.dart — FOUND (rewritten)
- Commits 3b9239c and ac9260e — FOUND in git log
