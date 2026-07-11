---
phase: 43-items-list-completeness
plan: "03"
subsystem: items-filter-ui
tags: [flutter, filter, l10n, custom-fields, negate-tags]
dependency_graph:
  requires: [43-02]
  provides: [negate-tags-ui, custom-field-filter-ui]
  affects: [items_filter_sheet, active_filter_chips, items_list_screen]
tech_stack:
  added: []
  patterns: [SwitchListTile, DropdownButtonFormField, TextEditingController lifecycle]
key_files:
  created: []
  modified:
    - lib/features/items/ui/widgets/items_filter_sheet.dart
    - lib/features/items/ui/widgets/active_filter_chips.dart
    - lib/features/items/ui/items_list_screen.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - "Negate toggle always shown (not gated on tagIds.isNotEmpty) per CONTEXT.md web-consistency decision"
  - "Custom field rows use parallel TextEditingController list disposed in dispose()"
  - "initialValue used on DropdownButtonFormField to avoid deprecated value param warning"
metrics:
  duration: ~12m
  completed: 2026-05-20
  tasks_completed: 3
  files_changed: 7
---

# Phase 43 Plan 03: ItemsFilterSheet negate toggle + custom-field rows Summary

ItemsFilterSheet extended with SwitchListTile for tag negation and dynamic custom-field filter rows using DropdownButtonFormField + TextField; ActiveFilterChips shows "NOT:" prefix and custom-field chips; call sites wired end-to-end.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add l10n keys for filter UI strings | 2c73c5c | lib/l10n/app_en.arb |
| 2 | Extend ItemsFilterSheet with negate toggle and custom-field rows | 18bf12c | items_filter_sheet.dart, app_localizations*.dart |
| 3 | Extend ActiveFilterChips and update _showFilterSheet call site | 6a921f1 | active_filter_chips.dart, items_list_screen.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Deprecated `value` param on DropdownButtonFormField**
- **Found during:** Task 2 (flutter analyze)
- **Issue:** `value:` parameter deprecated after Flutter 3.33 in favour of `initialValue:`
- **Fix:** Changed to `initialValue:` on the custom-field-row DropdownButtonFormField
- **Files modified:** lib/features/items/ui/widgets/items_filter_sheet.dart
- **Commit:** 18bf12c

## Known Stubs

None. All filter data is wired through to `ItemsController.applyFilters()`.

## Threat Flags

No new threat surface beyond what was catalogued in the plan's threat model (T-43-05, T-43-06).

## Self-Check: PASSED

- lib/features/items/ui/widgets/items_filter_sheet.dart — exists, contains `negateTags`, `SwitchListTile`
- lib/features/items/ui/widgets/active_filter_chips.dart — exists, contains `NOT:`
- lib/features/items/ui/items_list_screen.dart — exists, wires negateTags + customFieldFilters
- lib/l10n/app_en.arb — 5 keys present (grep -c reports 5)
- Commits 2c73c5c, 18bf12c, 6a921f1 present in log
