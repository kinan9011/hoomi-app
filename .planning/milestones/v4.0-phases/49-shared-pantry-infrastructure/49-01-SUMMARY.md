---
phase: 49-shared-pantry-infrastructure
plan: "01"
subsystem: core/pantry
tags: [enums, api-paths, pantry, constants]

dependency_graph:
  requires: []
  provides:
    - lib/core/pantry/pantry_enums.dart
    - lib/core/api/pantry_api_paths.dart
  affects:
    - lib/features/food (phases 50-52)
    - lib/features/supplies (phases 53-56)
    - lib/features/shopping (phases 57-59)
    - lib/features/recipes (phases 60-61)

tech_stack:
  added: []
  patterns:
    - Pure Dart enums with toJson()/fromJson() and camelToSnake helper
    - abstract final class for compile-time path constants

key_files:
  created:
    - lib/core/pantry/pantry_enums.dart
    - lib/core/api/pantry_api_paths.dart
  modified: []

decisions:
  - "Used _camelToSnake helper to avoid verbose switch-per-value; only special cases (fluidOunce, needsLinking) use explicit switch arms"
  - "abstract final class prevents instantiation while keeping static accessors ergonomic"
  - "66 static members chosen (> plan minimum of 50) by adding meal-plan entry paths, search, nutrition, and supply utility endpoints"

metrics:
  duration: "~10 minutes"
  completed: "2026-05-21"
  tasks_completed: 2
  tasks_total: 2
  files_created: 2
  files_modified: 0
---

# Phase 49 Plan 01: Pantry Enums + API Paths Summary

**One-liner:** Centralised Dart enums (PantryUnit 21 values, MealSlot, ShoppingListStatus, RecipeReadinessStatus) and 66 static REST path constants covering food, supplies, shopping, recipes, and meal-planning domains.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Create pantry_enums.dart | b437186 | lib/core/pantry/pantry_enums.dart |
| 2 | Create pantry_api_paths.dart | de5328f | lib/core/api/pantry_api_paths.dart |

## Deviations from Plan

None — plan executed exactly as written.

## Verification

```
dart analyze lib/core/pantry/pantry_enums.dart lib/core/api/pantry_api_paths.dart
→ No issues found!
```

- PantryUnit: 21 values (piece … bunch) with toJson()/fromJson()
- MealSlot: 4 values
- ShoppingListStatus: 3 values
- RecipeReadinessStatus: 4 values
- PantryApiPaths: 66 static members (> required 50) across food, supplies, shopping, recipes, meal-plans

## Self-Check: PASSED

- lib/core/pantry/pantry_enums.dart — FOUND
- lib/core/api/pantry_api_paths.dart — FOUND
- commit b437186 — verified
- commit de5328f — verified
