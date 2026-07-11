---
phase: 68-architecture-memory
plan: 02
subsystem: state-management
tags: [riverpod, memory, autoDispose, family-providers]
dependency_graph:
  requires: []
  provides: [autoDispose-family-providers]
  affects: [all-detail-screens, all-tab-controllers]
tech_stack:
  added: []
  patterns: [StateNotifierProvider.autoDispose.family]
key_files:
  modified:
    - lib/features/shared/controllers/shared_item_viewer_controller.dart
    - lib/features/items/data/maintenance_tab_controller.dart
    - lib/features/items/data/condition_history_tab_controller.dart
    - lib/features/items/data/item_form_controller.dart
    - lib/features/items/data/activity_tab_controller.dart
    - lib/features/items/data/lending_tab_controller.dart
    - lib/features/items/data/move_history_tab_controller.dart
    - lib/features/items/data/item_detail_controller.dart
    - lib/features/templates/data/template_detail_controller.dart
    - lib/features/tags/data/tag_detail_controller.dart
    - lib/features/printing/data/printing_spool_detail_controller.dart
    - lib/features/recipes/data/meal_plan_calendar_controller.dart
    - lib/features/recipes/data/recipe_detail_controller.dart
    - lib/features/subscription_tracker/data/subscription_tracker_detail_controller.dart
    - lib/features/supplies/data/supplies_detail_controller.dart
    - lib/features/locations/data/location_detail_controller.dart
    - lib/features/locations/data/floor_plan_controller.dart
    - lib/features/food/data/food_detail_controller.dart
decisions:
  - "autoDispose.family chosen over keepAlive override — providers should not outlive detail screens"
  - "floor_plan_controller had family.autoDispose syntax (equivalent but inverted); normalized to autoDispose.family for grep-gate consistency"
  - "3 files already had autoDispose: item_detail_sections (FutureProvider.autoDispose.family), shopping_detail (StateNotifierProvider.autoDispose), floor_plan (StateNotifierProvider.family.autoDispose)"
metrics:
  duration: "5 minutes"
  completed: "2026-06-13"
  tasks_completed: 2
  files_modified: 18
---

# Phase 68 Plan 02: autoDispose Family Providers Summary

One-liner: Added `.autoDispose` modifier to all 20 detail/tab `StateNotifierProvider.family` declarations so provider state is released on navigation pop.

## What Was Done

Mechanically transformed every bare `StateNotifierProvider.family<` and `FutureProvider.family<` declaration in `lib/features/` detail and tab controllers to use `.autoDispose`. This prevents Riverpod from retaining provider state after detail screens are popped, fixing unbounded memory accumulation on repeated navigation.

## Tasks

### Task 1: items/, shared/, templates/ (10 files)

| File | Change |
|------|--------|
| shared/controllers/shared_item_viewer_controller.dart | `.family<` → `.autoDispose.family<` |
| items/data/maintenance_tab_controller.dart | `.family<` → `.autoDispose.family<` |
| items/data/condition_history_tab_controller.dart | `.family<` → `.autoDispose.family<` |
| items/data/item_form_controller.dart | `.family<` → `.autoDispose.family<` |
| items/data/activity_tab_controller.dart | `.family<` → `.autoDispose.family<` |
| items/data/lending_tab_controller.dart | `.family<` → `.autoDispose.family<` |
| items/data/move_history_tab_controller.dart | `.family<` → `.autoDispose.family<` |
| items/data/item_detail_controller.dart | `.family\n    <` → `.autoDispose.family\n    <` |
| items/ui/widgets/item_detail_sections.dart | **Already** `FutureProvider.autoDispose.family` — no change |
| templates/data/template_detail_controller.dart | `.family<` → `.autoDispose.family<` |

### Task 2: tags/, printing/, recipes/, subscription_tracker/, shopping/, supplies/, locations/, food/ (10 files)

| File | Change |
|------|--------|
| tags/data/tag_detail_controller.dart | `.family<` → `.autoDispose.family<` |
| printing/data/printing_spool_detail_controller.dart | `.family<` → `.autoDispose.family<` |
| recipes/data/meal_plan_calendar_controller.dart | `.family<` → `.autoDispose.family<` |
| recipes/data/recipe_detail_controller.dart | `.family<` → `.autoDispose.family<` |
| subscription_tracker/data/subscription_tracker_detail_controller.dart | `.family<` → `.autoDispose.family<` |
| shopping/data/shopping_detail_controller.dart | **Already** `StateNotifierProvider.autoDispose` — no change |
| supplies/data/supplies_detail_controller.dart | `.family<` → `.autoDispose.family<` |
| locations/data/location_detail_controller.dart | `.family<` → `.autoDispose.family<` |
| locations/data/floor_plan_controller.dart | `StateNotifierProvider.family\n    .autoDispose<` → `StateNotifierProvider.autoDispose.family<` (normalized) |
| food/data/food_detail_controller.dart | `.family<` → `.autoDispose.family<` |

## Verification

```
grep -rn "StateNotifierProvider\.family\|FutureProvider\.family" lib/features/ --include="*.dart" | grep -v "autoDispose" | grep -v "\.g\.dart"
# Returns: (empty) ✓

flutter analyze lib/features/ | grep "^  error"
# Returns: (empty) — zero errors ✓
```

## Commits

| Hash | Description |
|------|-------------|
| 51f2122 | perf(68-02): add autoDispose to all 20 family providers in detail/tab controllers |

## Deviations from Plan

### Pre-existing autoDispose (not bugs — skipped correctly)

**1. item_detail_sections.dart** — Already `FutureProvider.autoDispose.family`. No change needed.

**2. shopping_detail_controller.dart** — Already `StateNotifierProvider.autoDispose` (not `.family` — uses a different scoping pattern). No change needed.

**3. floor_plan_controller.dart** — Had `StateNotifierProvider.family.autoDispose<` (inverted order, functionally equivalent). Normalized to `StateNotifierProvider.autoDispose.family<` so grep gate passes cleanly. Functionally identical.

## Known Stubs

None.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes introduced.

## Self-Check: PASSED

- 18 files staged and committed as 51f2122
- grep gate returns zero lines
- flutter analyze returns zero errors on modified files
