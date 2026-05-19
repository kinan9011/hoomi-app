---
phase: 17-locations-enhancements-and-floor-plans
plan: "03"
subsystem: locations/ui
tags: [flutter, riverpod, l10n, popup-menu, tree-row, floor-plan]
dependency_graph:
  requires:
    - "17-01 (LocationTreeNode.description, ItemTreeNode, items field)"
    - "17-02 (TaxonomyController.expandAll/collapseAll/toggleShowItems, state.showItems)"
  provides:
    - lib/features/locations/ui/locations_screen.dart (AppBar with overflow menu)
    - lib/features/locations/ui/widgets/location_tree_row.dart (description subtitle, floor plan button, _ItemTreeRow)
    - lib/features/locations/ui/widgets/location_form_sheet.dart (description maxLines: 4)
    - lib/l10n/app_en.arb + app_ar.arb (Phase 17 tree ARB keys)
  affects:
    - "17-05 (must replace '/locations/${node.id}/floor-plan' literal with AppRoutes.floorPlan(node.id))"
tech_stack:
  added: []
  patterns:
    - PopupMenuButton<enum> + CheckedPopupMenuItem pattern (consistent with ItemsScreen)
    - AppLocalizations.of(context)! for l10n in StatelessWidget
    - Private _ItemTreeRow StatelessWidget for item children rendering
key_files:
  created: []
  modified:
    - lib/features/locations/ui/locations_screen.dart
    - lib/features/locations/ui/widgets/location_tree_row.dart
    - lib/features/locations/ui/widgets/location_form_sheet.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
decisions:
  - "Used '/locations/${node.id}/floor-plan' string literal as temporary placeholder per plan spec — AppRoutes.floorPlan replacement is a required acceptance criterion in 17-05 Task 1"
  - "Moved 'Locations' heading to AppBar title since AppBar now present; kept 'Where things live' subtitle in body"
  - "Used AppLocalizations.of(context)! directly in _ItemTreeRow.build for tooltip — avoids needing to thread l10n through constructor"
metrics:
  duration: ~8 minutes
  completed_date: "2026-05-15"
  tasks_completed: 3
  tasks_total: 3
  files_modified: 5
requirements_satisfied:
  - LOC-17-TREE
  - LOC-17-DESC
---

# Phase 17 Plan 03: Locations Tree UI Enhancements Summary

**One-liner:** LocationsScreen AppBar overflow menu (expand/collapse/showItems) wired to TaxonomyController; LocationTreeRow gains description subtitle, floor plan button, and _ItemTreeRow children; form description field fixed to maxLines:4; all EN+AR ARB keys added.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add AppBar + PopupMenuButton overflow menu to LocationsScreen | f9b0cc7 | locations_screen.dart |
| 2 | Update LocationTreeRow — description subtitle + floor plan button + _ItemTreeRow | 6633c41 | location_tree_row.dart |
| 3 | Fix location_form_sheet.dart + add all Phase 17 tree ARB strings | 55f2e0b | location_form_sheet.dart, app_en.arb, app_ar.arb |

## Changes Made

### locations_screen.dart

- Added `import 'package:flutter/material.dart'` (already present) + `AppLocalizations` import
- Added `enum _LocationMenuAction { expandAll, collapseAll, toggleShowItems }` before class
- Added `AppBar` with `PopupMenuButton<_LocationMenuAction>`:
  - `icon: Icons.more_vert`, `tooltip: l10n.locationsMoreOptions`
  - `onSelected`: switch calls `controller.expandAll()` / `collapseAll()` / `toggleShowItems()`
  - `itemBuilder`: Expand All (unfold_more), Collapse All (unfold_less), divider, CheckedPopupMenuItem for Show Items reflecting `state.showItems`
- Moved 'Locations' title from Column body text to AppBar title; kept 'Where things live' subtitle

### location_tree_row.dart

- Added `go_router` and `AppLocalizations` imports
- Added description subtitle (bodySmall, maxLines: 1, ellipsis) conditionally when `node.description != null && node.description!.isNotEmpty`
- Added floor plan `IconButton` (Icons.map_outlined) as 3rd action with `context.push('/locations/${node.id}/floor-plan')` literal placeholder
- Added item children loop in expanded block: `for (final item in node.items)`  renders `_ItemTreeRow`
- Added `_ItemTreeRow` private StatelessWidget: HoomiCard.outlined, item name in bodyMedium, open_in_new IconButton navigating to `/items/${item.id}`

### location_form_sheet.dart

- Changed description `TextField` `maxLines` from `3` to `4` (minLines: 2 already present)

### app_en.arb + app_ar.arb

Added 6 keys each:
- `locationsMoreOptions` / `المزيد من الخيارات`
- `locationsExpandAll` / `توسيع الكل`
- `locationsCollapseAll` / `طي الكل`
- `locationsShowItems` / `إظهار العناصر`
- `locationsFloorPlan` / `مخطط الطابق`
- `locationsFloorPlanTitle` (parametrized with `{locationName}`) / `مخطط الطابق`

## Verification Results

- `flutter analyze lib/features/locations/ui/` — "No issues found!"
- `flutter gen-l10n` — exits 0 (l10n.yaml mode)
- `grep -c "PopupMenuButton\|CheckedPopupMenuItem\|expandAll\|collapseAll\|toggleShowItems" locations_screen.dart` — 12 (>= 1 each)
- `grep -c "map_outlined\|_ItemTreeRow\|description" location_tree_row.dart` — 6 (>= 1 each)
- `grep "maxLines: 4" location_form_sheet.dart` — 1 match
- `grep -c "locationsExpandAll\|..." app_en.arb` — 6 matches (>= 4)
- `grep -c "locationsExpandAll\|..." app_ar.arb` — 6 matches (>= 4)

## Deviations from Plan

None — plan executed exactly as written.

The use of `'/locations/${node.id}/floor-plan'` string literal is intentional per plan spec (not a deviation). Plan 17-05 Task 1 is required to replace all occurrences with `AppRoutes.floorPlan(node.id)`.

## Known Stubs

- `'/locations/${node.id}/floor-plan'` string literal in `location_tree_row.dart` — temporary placeholder. Route does not exist until 17-05. Navigation will fail at runtime until 17-05 registers the GoRoute. This is intentional and tracked.

## Threat Flags

None — no new network endpoints or auth paths. The floor plan route push (T-17-06 in threat model) is the route navigation only; GoRouter redirect protection is assigned to 17-05 as documented in the plan threat register.

## Self-Check: PASSED

- lib/features/locations/ui/locations_screen.dart: FOUND
- lib/features/locations/ui/widgets/location_tree_row.dart: FOUND
- lib/features/locations/ui/widgets/location_form_sheet.dart: FOUND
- lib/l10n/app_en.arb: FOUND
- lib/l10n/app_ar.arb: FOUND
- Commit f9b0cc7 (Task 1): FOUND
- Commit 6633c41 (Task 2): FOUND
- Commit 55f2e0b (Task 3): FOUND
