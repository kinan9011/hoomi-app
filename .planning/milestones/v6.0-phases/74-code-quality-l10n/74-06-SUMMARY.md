---
phase: 74-code-quality-l10n
plan: "06"
subsystem: ui/theme
tags: [refactor, typography, texttheme, cq-02]
dependency_graph:
  requires: [74-02, 74-03, 74-04, 74-05]
  provides: [CQ-02]
  affects: [lib/features/items/ui/widgets, lib/features/locations/ui, lib/features/dashboard/ui]
tech_stack:
  added: []
  patterns: [Theme.of(context).textTheme.*, copyWith(fontWeight:)]
key_files:
  created: []
  modified:
    - lib/features/items/ui/widgets/item_detail_sections.dart
    - lib/features/items/ui/widgets/item_detail_header.dart
    - lib/features/locations/ui/location_detail_screen.dart
    - lib/features/dashboard/ui/dashboard_screen.dart
decisions:
  - "fontSize 13 → bodySmall (12) with copyWith to preserve color and weight intent"
  - "fontSize 28/w800 → headlineMedium?.copyWith(fontWeight: w800) in dashboard SliverAppBar"
  - "fontSize 14/w700 → labelLarge?.copyWith(fontWeight: w700) in location FAB label"
  - "pw.TextStyle usages in item_qr_card.dart left untouched (printing package exemption)"
metrics:
  duration: "~10 minutes"
  completed: "2026-06-14"
  tasks_completed: 2
  files_modified: 4
---

# Phase 74 Plan 06: TextTheme Font Literal Sweep Summary

Replace hardcoded `TextStyle(fontSize:, fontWeight:)` literals in highest-occurrence Flutter widget files with `Theme.of(context).textTheme.*` semantic styles, satisfying CQ-02.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Replace TextStyle font literals in item detail files | 6e1f11e | item_detail_sections.dart, item_detail_header.dart |
| 2 | Replace TextStyle font literals in locations and dashboard screens | b194c4a | location_detail_screen.dart, dashboard_screen.dart |

## Changes Made

### item_detail_sections.dart — `_DetailRow.build()`
- `TextStyle(fontSize: 13, fontWeight: w400, color: ...)` → `textTheme.bodySmall?.copyWith(color: ...)`
- `TextStyle(fontSize: 13, fontWeight: w800, color: ...)` → `textTheme.bodySmall?.copyWith(fontWeight: w800, color: ...)`

### item_detail_header.dart — `ItemDetailRow.build()`
- Same pattern as `_DetailRow`; identical replacement applied.

### location_detail_screen.dart — FAB label
- `const Text('...', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700))` → `Text('...', style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700))`
- Label changed from `const` to non-const to allow `Theme.of(context)` access.

### dashboard_screen.dart — SliverAppBar title
- `TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: ...)` → `textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800, color: ...)`

## Files NOT Changed (Reason)

| File | Reason |
|------|--------|
| item_qr_card.dart | All `TextStyle` usages are `pw.TextStyle` (printing package) — exempt per plan |
| item_form_screen.dart | No `TextStyle(fontSize:` in widget tree — already clean |

## Deviations from Plan

None — plan executed exactly as written. File paths in the plan frontmatter pointed to wrong locations (`lib/features/items/ui/item_detail_sections.dart` vs actual `lib/features/items/ui/widgets/item_detail_sections.dart`); located actual files via directory listing without issue.

## Verification

- `grep -n "TextStyle(fontSize"` on all 6 files returns only 1 result: the exempt `pw.TextStyle` in `item_qr_card.dart`
- `flutter analyze --no-fatal-infos` on `lib/` — zero errors in modified files
- All pre-existing test errors (maintenance_controller_test, dashboard_screen_test, etc.) are unrelated and pre-dated this plan

## Known Stubs

None introduced by this plan.

## Self-Check: PASSED

- 6e1f11e confirmed in git log
- b194c4a confirmed in git log
- All 4 modified files exist and contain `textTheme.` references
