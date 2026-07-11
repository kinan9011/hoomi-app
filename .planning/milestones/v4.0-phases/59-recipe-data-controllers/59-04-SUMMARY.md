---
phase: 59-recipe-data-controllers
plan: "04"
subsystem: recipes/data
tags: [controllers, state-notifier, riverpod, recipe-detail, meal-plan]
dependency_graph:
  requires: [59-01, 59-02]
  provides: [RecipeDetailController, MealPlanCalendarController]
  affects: [recipe UI screens]
tech_stack:
  added: []
  patterns: [StateNotifier.family, _runXMutation helpers, _groupByDate]
key_files:
  created:
    - lib/features/recipes/data/recipe_detail_controller.dart
    - lib/features/recipes/data/meal_plan_calendar_controller.dart
  modified: []
decisions:
  - Used 4 separate _runIngredientMutation/_runStepMutation/_runPhotoMutation/_runTagMutation helpers (vs generic) to match FoodDetailController pattern exactly
  - MealPlanCalendarController keyed by 'from,to' string for family provider simplicity
metrics:
  duration: ~10min
  completed: 2026-05-21
---

# Phase 59 Plan 04: Recipe Detail + Meal Plan Calendar Controllers Summary

RecipeDetailController and MealPlanCalendarController — full detail/mutation controllers for recipe and meal plan screens.

## What Was Built

**RecipeDetailController** (`lib/features/recipes/data/recipe_detail_controller.dart`):
- `RecipeDetailStatus` enum: initial, loading, loaded, notFound, failure
- `RecipeMutationStatus` enum: idle, submitting, success, failure
- `RecipeDetailState` with 7 mutation operation status/error pairs: delete, ingredient, step, photo, tag, favorite, addToList
- `recipeDetailControllerProvider` as `StateNotifierProvider.family<RecipeDetailController, RecipeDetailState, String>`
- All methods: load, refresh, retry, deleteRecipe, addIngredient, updateIngredient, deleteIngredient, createStep, updateStep, deleteStep, uploadStepPhoto, uploadPhoto, updatePhoto, deletePhoto, setPhotoCover, attachTag, detachTag, toggleFavorite, addToShoppingList
- 4 private `_runXMutation` helpers mirroring FoodDetailController's `_runBatchMutation` pattern

**MealPlanCalendarController** (`lib/features/recipes/data/meal_plan_calendar_controller.dart`):
- `MealPlanCalendarStatus` enum: initial, loading, loaded, empty, failure
- `MealPlanMutationStatus` enum: idle, submitting, success, failure
- `MealPlanCalendarState` with `byDate: Map<String, List<MealPlanOut>>` field
- `mealPlanCalendarControllerProvider` as `StateNotifierProvider.family<MealPlanCalendarController, MealPlanCalendarState, String>` keyed by `'from,to'`
- Methods: load, refresh, retry, createEntry, deleteEntry, clearMutationFeedback
- `_groupByDate` helper groups flat API list by `plannedDate` string key

## Deviations from Plan

None — plan executed exactly as written.

## Verification

- `dart analyze lib/features/recipes/data/recipe_detail_controller.dart` → No issues found
- `dart analyze lib/features/recipes/data/meal_plan_calendar_controller.dart` → No issues found

## Self-Check: PASSED

- lib/features/recipes/data/recipe_detail_controller.dart — FOUND
- lib/features/recipes/data/meal_plan_calendar_controller.dart — FOUND
- Commit 53aae79 — feat(59-04): add RecipeDetailController
- Commit 78497ea — feat(59-04): add MealPlanCalendarController
