# Phase 59: Recipe Data + Controllers - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning
**Mode:** Auto-generated (infrastructure phase — discuss skipped)

<domain>
## Phase Boundary

Full data layer for Recipes (27 endpoints) and Meal Plans (3+ endpoints). Depends on Phase 58 (recipe_models.dart with 29 Freezed classes already complete, including RecipeQuery and MealPlanQuery plain-Dart classes). Delivers RecipesRepository, MealPlanRepository, and 4 controllers (list, detail, tags, meal-plan calendar).

</domain>

<decisions>
## Implementation Decisions

### Claude's Discretion
All implementation choices are at Claude's discretion — pure infrastructure phase. Use ROADMAP phase goal, success criteria, and codebase conventions to guide decisions.

Key constraints from prior phases:
- Repository pattern: single Dio class + `Provider<T>`, uses `_guard()` helper, `PantryApiPaths` constants. See `food_repository.dart` as primary template.
- Controller pattern: `StateNotifierProvider<ControllerClass, StateClass>` with status enum + copyWith state.
- All pantry features use `lib/features/<domain>/data/` subdirectory convention.
- `flutter analyze` must pass with zero issues before plan is complete.

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/food/data/food_repository.dart` — primary template (17 API methods, `_guard()`, `PantryApiPaths`)
- `lib/features/food/data/food_controller.dart` — list controller template (StateNotifier, RecipeQuery analog)
- `lib/features/food/data/food_detail_controller.dart` — detail controller template (family provider)
- `lib/features/food/data/food_categories_controller.dart` — categories CRUD controller template

### Recipe Models (Phase 58, complete)
- `lib/features/recipes/models/recipe_models.dart` — 29 Freezed classes:
  - `RecipeOut`, `RecipeCreate`, `RecipeUpdate`, `RecipeOutSummary`
  - `RecipeIngredientOut`, `RecipeIngredientCreate`, `RecipeIngredientUpdate`
  - `RecipeStepOut`, `RecipeStepCreate`, `RecipeStepUpdate`, `SubStepData`
  - `RecipePhotoOut`, `RecipePhotoUpdate`
  - `RecipeReadiness` (with `RecipeReadinessStatus` enum)
  - `TagOut`, `TagCreate`, `TagUpdate`
  - `NutritionInfo`
  - `FoodItemSummary`, `SuppliesItemSummary`
  - `IngredientSelection`, `AddToListRequest`, `AddToListResponse`
  - `ScrapedIngredient`, `ScrapedRecipeData`, `RecipeImportRequest`, `RecipeScrapeResponse`
  - `MealPlanOut`, `MealPlanCreate`
  - `RecipeQuery` (plain Dart), `MealPlanQuery` (plain Dart)

### API Paths (all defined in pantry_api_paths.dart)
Recipe paths: `recipes`, `recipeCategories`, `recipeTags`, `recipeImport`, `recipeSearch`, `recipe(id)`, `recipeIngredients(id)`, `recipeIngredient(recipeId, ingredientId)`, `recipeSteps(id)`, `recipeStep(recipeId, stepId)`, `recipeStepPhoto(recipeId, stepId)`, `recipePhotos(id)`, `recipePhoto(recipeId, photoId)`, `recipePhotoCover(recipeId, photoId)`, `recipeTagAttach(id)`, `recipeTagDetach(recipeId, tagId)`, `recipeFavorite(id)`, `recipeReadiness(id)`, `recipeRelated(id)`, `recipeRelatedLink(recipeId, relatedId)`, `recipeAddToShoppingList(id)`, `recipeCategory(id)`, `recipeTag(id)`.

Meal plan paths: `mealPlans`, `mealPlan(id)`, `mealPlanEntries(id)`, `mealPlanEntry(planId, entryId)`, `mealPlanToShoppingList(id)`, `mealPlanNutrition(id)`.

### Feature Directory
`lib/features/recipes/` exists with `models/` subdir only. Need to add `data/` subdir.

### Enums (pantry_enums.dart)
`RecipeReadinessStatus`, `MealSlot` — both used in recipe models.

</code_context>

<specifics>
## Specific Ideas

- `RecipesRepository` handles all recipe CRUD + ingredients, steps, photos, tags, favorite, readiness, related, add-to-list, import/scrape — all in one file (mirrors food_repository.dart structure)
- `MealPlanRepository` handles meal plan CRUD + entries CRUD + generate shopping list + nutrition summary
- `RecipeDetailController` should expose methods for all mutations (ingredient add/update/delete, step add/update/delete, photo upload/delete, tag attach/detach, favorite toggle, add-to-list)
- `RecipeTagsController` manages the global recipe tags list with CRUD (parallel to FoodCategoriesController)
- `MealPlanCalendarController` manages the meal plan list + entries for calendar display (grouped by date/slot)

</specifics>

<deferred>
## Deferred Ideas

- `RecipeAnalyticsController` — if needed, deferred to Phase 60 or 61
- Readiness live polling — Phase 60 (UI decides polling strategy)
- Scrape preview flow controller — handled in Phase 60 (UI-driven)

</deferred>
