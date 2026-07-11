---
phase: 59-recipe-data-controllers
plan: "01"
subsystem: recipes/data
tags: [repository, dio, riverpod, recipes]
dependency_graph:
  requires:
    - lib/features/recipes/models/recipe_models.dart
    - lib/features/food/models/food_models.dart
    - lib/core/api/pantry_api_paths.dart
    - lib/core/api/dio_provider.dart
    - lib/core/api/api_error_mapper.dart
    - lib/core/logging/logs.dart
  provides:
    - lib/features/recipes/data/recipes_repository.dart
  affects: []
tech_stack:
  added: []
  patterns:
    - Provider<RecipesRepository> via recipesRepositoryProvider
    - _guard() DioException catch + ApiErrorMapper.map
    - Freezed fromJson for all response deserialization
key_files:
  created:
    - lib/features/recipes/data/recipes_repository.dart
  modified: []
decisions:
  - "categories reuse FoodCategoryOut/FoodCategoryCreate/FoodCategoryUpdate from food_models.dart (no separate recipe category model)"
  - "uploadStepPhoto and uploadPhoto accept FormData (caller constructs multipart); no File parameter to keep repository layer transport-agnostic"
  - "scrapeRecipe POSTs to recipeImport path with {url: url} body per plan spec"
metrics:
  duration: "< 5 minutes"
  completed: "2026-05-21"
  tasks_completed: 1
  files_created: 1
---

# Phase 59 Plan 01: RecipesRepository Summary

RecipesRepository with 41 typed Dio methods covering every recipe endpoint, using _guard() + PantryApiPaths constants throughout.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Create RecipesRepository with all recipe API methods | 689c3a9 | lib/features/recipes/data/recipes_repository.dart |

## What Was Built

`RecipesRepository` — full data-access layer for the recipes domain:

- **Recipes CRUD** (5 methods): fetchRecipes, fetchRecipe, createRecipe, updateRecipe, deleteRecipe
- **Search** (1 method): searchRecipes
- **Import / Scrape** (2 methods): importRecipe, scrapeRecipe
- **Ingredients** (4 methods): fetchIngredients, addIngredient, updateIngredient, deleteIngredient
- **Steps** (5 methods): fetchSteps, createStep, updateStep, deleteStep, uploadStepPhoto
- **Photos** (6 methods): fetchPhotos, uploadPhoto, fetchPhoto, updatePhoto, deletePhoto, setPhotoCover
- **Tags** (7 methods): fetchTags, createTag, fetchTag, updateTag, deleteTag, attachTag, detachTag
- **Categories** (5 methods): fetchCategories, createCategory, fetchCategory, updateCategory, deleteCategory
- **Favorites / Readiness / Related** (5 methods): toggleFavorite, fetchReadiness, fetchRelated, linkRelated, unlinkRelated
- **Shopping** (1 method): addToShoppingList

Total: 41 public methods, 41 `_guard()` wraps, 41 `PantryApiPaths` references.

## Verification

```
dart analyze lib/features/recipes/data/recipes_repository.dart
→ No issues found!

PantryApiPaths refs: 41  (>= 27 required)
_guard calls:       41  (>= 27 required)
```

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None.

## Threat Flags

None — no new network endpoints introduced beyond what the plan specified. All HTTP responses deserialized via Freezed fromJson (T-59-01 mitigated). Photo uploads use Dio FormData over TLS (T-59-02 accepted).

## Self-Check: PASSED

- [x] lib/features/recipes/data/recipes_repository.dart exists (689c3a9)
- [x] recipesRepositoryProvider defined
- [x] All 41 methods use _guard() and PantryApiPaths constants
- [x] dart analyze: 0 issues
- [x] SUMMARY.md committed
