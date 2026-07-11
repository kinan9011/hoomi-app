---
phase: 76
plan: "02"
subsystem: accessibility/typography
tags: [typography, textTheme, accessibility, dynamic-type]
dependency_graph:
  requires: ["76-01"]
  provides: ["76-03"]
  affects: [items, templates, dashboard, auth, search, food, supplies, printing, reports, shell]
tech_stack:
  added: []
  patterns: [Theme.of(context).textTheme, textTheme.bodyMedium?.copyWith, textTheme.labelSmall]
key_files:
  modified:
    - lib/features/items/ui/widgets/lend_item_sheet.dart
    - lib/features/items/ui/widgets/item_form_fields.dart
    - lib/features/items/ui/widgets/lending_record_tile.dart
    - lib/features/items/ui/widgets/item_attachment_row.dart
    - lib/features/items/ui/widgets/maintenance_entry_tile.dart
    - lib/features/items/ui/widgets/item_card.dart
    - lib/features/items/ui/item_lending_screen.dart
    - lib/features/templates/ui/template_detail_screen.dart
    - lib/features/printing/ui/widgets/printing_spools_widget.dart
    - lib/features/auth/ui/login_screen.dart
    - lib/features/reports/ui/widgets/label_sheet_card.dart
    - lib/features/shell/widgets/keyboard_shortcuts_dialog.dart
    - lib/features/search/ui/search_result_tile.dart
    - lib/features/food/ui/widgets/food_batch_row.dart
    - lib/features/supplies/ui/widgets/supply_category_row.dart
    - lib/features/food/ui/widgets/food_warning_banner.dart
    - lib/features/food/ui/widgets/food_category_row.dart
decisions:
  - "fontSize:16 → titleMedium, fontSize:14 → titleSmall, fontSize:13 → bodyMedium, fontSize:12 → bodySmall, fontSize:11 → labelSmall, fontSize:20 → titleLarge"
  - "item_qr_card.dart pw.TextStyle left untouched — PDF library, cannot use Flutter textTheme"
  - "item_activity_screen.dart path confirmed exists at lib/features/items/ui/item_activity_screen.dart — no hardcoded fontSize found in it"
  - "search_result_tile _buildHighlightedName helper: added BuildContext param to enable Theme.of(context) access"
metrics:
  duration: "~15 min"
  completed: "2026-06-14"
  tasks_completed: 3
  files_modified: 17
---

# Phase 76 Plan 02: Replace Hardcoded fontSize with textTheme Summary

Migrated all `TextStyle(fontSize: N)` usages in features from hardcoded pixel values to `Theme.of(context).textTheme.*` slots, enabling Dynamic Type / accessibility font scaling.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 2 | Fix hardcoded fontSize in items feature UI widgets | 8519bbd |
| 3 | Fix hardcoded fontSize in templates, dashboard sweep, broad sweep across features | 8519bbd |

## Mapping Applied

| fontSize | textTheme slot |
|----------|---------------|
| 28 | headlineMedium |
| 20 | titleLarge |
| 16 | titleMedium |
| 14 | titleSmall |
| 13 | bodyMedium |
| 12 | bodySmall |
| 11 | labelSmall |

All replacements use `?.copyWith(...)` to preserve original `fontWeight` and `color` overrides.

## Files Changed (17)

- `items/ui/widgets/lend_item_sheet.dart` — error text fontSize:12 → bodySmall
- `items/ui/widgets/item_form_fields.dart` — labelStyle fontSize:13 → bodyMedium
- `items/ui/widgets/lending_record_tile.dart` — chip label fontSize:11 → labelSmall
- `items/ui/widgets/item_attachment_row.dart` — title/subtitle fontSize:13 → bodyMedium (x2)
- `items/ui/widgets/maintenance_entry_tile.dart` — chip labelStyle fontSize:12 → bodySmall
- `items/ui/widgets/item_card.dart` — name fontSize:16 → titleMedium, badges fontSize:13 → bodyMedium (x2)
- `items/ui/item_lending_screen.dart` — empty-state text fontSize:13 → bodyMedium (x2)
- `templates/ui/template_detail_screen.dart` — FAB label fontSize:14 → titleSmall; `const Text` removed
- `printing/ui/widgets/printing_spools_widget.dart` — spool name fontSize:13 → bodyMedium
- `auth/ui/login_screen.dart` — HTTP warning fontSize:12 → bodySmall
- `reports/ui/widgets/label_sheet_card.dart` — QR assetId label fontSize:12 → bodySmall
- `shell/widgets/keyboard_shortcuts_dialog.dart` — dialog title fontSize:20 → titleLarge
- `search/ui/search_result_tile.dart` — subtitle fontSize:13 → bodyMedium; name highlight fontSize:16 → titleMedium; added `BuildContext` param to helper
- `food/ui/widgets/food_batch_row.dart` — consumed badge fontSize:13 → bodyMedium
- `supplies/ui/widgets/supply_category_row.dart` — count badge fontSize:12 → bodySmall
- `food/ui/widgets/food_warning_banner.dart` — view-all link fontSize:13 → bodyMedium
- `food/ui/widgets/food_category_row.dart` — count badge fontSize:12 → bodySmall

## Deviations from Plan

### Intentional Skips

**item_qr_card.dart** — Uses `pw.TextStyle` (printing/PDF library). Cannot use Flutter textTheme; sizes control physical label dimensions. Left as-is.

### Extra Scope (Rule 2 / broad sweep)

Plan specified items + templates + dashboard. Broad grep found 10 additional files across printing, auth, reports, shell, search, food, supplies. All fixed in the same commit per the plan's sweep instruction.

## Known Stubs

None — all text style changes are purely stylistic, no data stubs introduced.

## Threat Flags

None — no new network endpoints, auth paths, or trust-boundary changes.

## Self-Check: PASSED

- Commit 8519bbd exists: confirmed
- `grep -rn "TextStyle(fontSize" lib/features/ --include="*.dart" | grep -v ".g.dart" | grep -v "pw.TextStyle"` returns empty
- `flutter analyze` reports 104 pre-existing issues, 0 new errors introduced
