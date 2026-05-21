# Phase 58: Recipe Models - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning

<domain>
## Phase Boundary

All Freezed data models for the Recipes and Meal Plans domains in a single file `lib/features/recipes/models/recipe_models.dart`. Creates the `lib/features/recipes/` feature directory with `models/`, `data/`, `ui/` sub-dirs. Also fixes a pre-existing bug in `lib/core/pantry/pantry_enums.dart` (RecipeReadinessStatus JSON mismatch). No repository, no controllers, no UI — models and generated code only.

Models to implement (from `../Hoomi-Test/hoomi/frontend/lib/api/types/recipe.ts` and `meal-plan.ts`):
- `NutritionInfo`, `RecipeCreate`, `RecipeUpdate`
- `RecipeReadiness` (uses `RecipeReadinessStatus` from pantry_enums)
- `TagOut`, `TagCreate`, `TagUpdate`
- `SubStepData`, `RecipeStepCreate`, `RecipeStepUpdate`, `RecipeStepOut`
- `RecipePhotoOut`, `RecipePhotoUpdate`
- `RecipeOutSummary`, `RecipeOut`
- `RecipeQuery`
- `FoodItemSummary`, `SuppliesItemSummary` (used by ingredient models, not yet defined in Dart)
- `RecipeIngredientCreate`, `RecipeIngredientUpdate`, `RecipeIngredientOut`
- `ScrapedIngredient`, `IngredientSelection`
- `AddToListRequest`, `AddToListResponse`
- `RecipeImportRequest`, `ScrapedRecipeData`, `RecipeScrapeResponse`
- `MealPlanCreate`, `MealPlanOut`, `MealPlanQuery`

</domain>

<decisions>
## Implementation Decisions

### Model File Structure
- **D-01:** Single file `lib/features/recipes/models/recipe_models.dart` — mirrors food_models.dart and shopping_models.dart single-file pattern.
- **D-02:** Feature directory: `lib/features/recipes/` with `models/`, `data/`, `ui/` sub-dirs created in this phase.
- **D-03:** All models in this phase are Freezed classes EXCEPT `RecipeQuery` and `MealPlanQuery` which are plain Dart classes (query param holders — no fromJson needed).

### Ingredient Unit Typing
- **D-04:** `RecipeIngredientCreate.unit`, `RecipeIngredientUpdate.unit`, and `RecipeIngredientOut.unit` use `String` (NOT `PantryUnit` enum). The TS type is an open string that may contain values outside the enum. Using `String` avoids parse failures for unexpected values from the backend.

### Cross-Domain Summary Models
- **D-05:** `FoodItemSummary` and `SuppliesItemSummary` are defined as Freezed classes in `recipe_models.dart`. They are not defined anywhere else in the Dart codebase. They are small models (id, name, quantity: num, unit: String, categoryId: String?) and recipe is their primary consumer. No import from shopping_models needed.

### RecipeReadinessStatus Bug Fix
- **D-06:** `lib/core/pantry/pantry_enums.dart` has a pre-existing bug: `RecipeReadinessStatus.needsLinking.toJson()` returns `'needs_linking'` (underscore) but the backend sends `'needs-linking'` (hyphen). Fix this in Phase 58: change toJson() to return `'needs-linking'` and fix fromJson() to match `'needs-linking'`.

### Nested Models (inline in recipe_models.dart)
- **D-07:** `NutritionInfo` — Freezed class with 6 nullable `num?` fields: `protein?`, `fat?`, `carbs?`, `fiber?`, `sugar?`, `sodium?`. Used by `RecipeCreate`, `RecipeUpdate`, `RecipeOut`.
- **D-08:** `SubStepData` — Freezed class with `text: String`, `durationMinutes: int`, `position: int`. Used by `RecipeStepCreate`, `RecipeStepUpdate`, `RecipeStepOut`.
- **D-09:** `TagOut` — Freezed class with `id`, `name`, `recipeCount: int`, `createdAt: DateTime`. `TagCreate(name: String)` and `TagUpdate(name: String)` are plain Freezed classes (inferred from CRUD pattern — not in TS source).

### ScrapedRecipeData (TS intersection type)
- **D-10:** `RecipeScrapeResponse.recipe` is a TS intersection type (`RecipeCreate & {...}`). Model as a separate `ScrapedRecipeData` Freezed class with all RecipeCreate fields plus `sourceUrl: String?`, `sourceType: String?`, `ingredients: List<ScrapedIngredient>?`, `steps: List<String>?`. `RecipeScrapeResponse` then has `recipe: ScrapedRecipeData`, `imageUrl: String`, `partial: bool`, `tags: List<String>?`.

### MealSlot and Existing Enums
- **D-11:** `MealSlot` enum is already defined in `lib/core/pantry/pantry_enums.dart`. Use it directly in `MealPlanCreate` and `MealPlanOut`. Do NOT redefine.
- **D-12:** `RecipeReadinessStatus` enum is already in `lib/core/pantry/pantry_enums.dart`. Use it in `RecipeReadiness.status` with `@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson)`.

### RecipeOut Nullable Fields
- **D-13:** Fields in `RecipeOut` that are optional/nullable:
  - `sourceName: String?`, `sourceUrl: String?`, `importedAt: DateTime?`, `notes: String?`, `cuisine: String?`, `calories: int?`, `nutrition: NutritionInfo?`
  - `category: FoodCategoryOut?` (use existing type from food_models.dart — import it)
  - Required lists (never null, use `@Default([])`: `ingredients`, `tags`, `steps`, `photos`, `relatedRecipes`)

### FoodCategoryOut Cross-Import
- **D-14:** `RecipeOut.category` is typed `FoodCategoryOut?` in the TS source. Import from `lib/features/food/models/food_models.dart`. No circular dependency (food_models does not import recipe_models).

### Claude's Discretion
- `RecipeOut.imagePath`, `RecipeStepOut.imagePath`: raw file path strings, type as `String` (may be empty string per TS source)
- `RecipeIngredientOut.availabilityStatus`, `linkType`: raw `String` (TS doesn't define enums for these — keeps flexibility)
- `RecipeIngredientOut.availableQuantity`, `requiredQuantity`: `num` (same as food quantity pattern)
- DateTime parsing: use `_nullableDateTimeFromJson`/`_nullableDateTimeToJson` helper pattern from food_models.dart
- `RecipeOut.totalStepTime`: `int` (minutes sum)
- `RecipeOut.ingredientCount`: `int`
- `RecipeQuery.tag`: `List<String>?` (backend supports multi-tag filter), `favorites: bool?`
- All `createdAt`/`updatedAt` in Freezed Out-classes: `DateTime` (not nullable — always present in API responses)

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Backend DTO Source of Truth
- `../Hoomi-Test/hoomi/frontend/lib/api/types/recipe.ts` — Full TypeScript interface definitions for all recipe domain models. Field names, types, and optionality come from here. READ FIRST.
- `../Hoomi-Test/hoomi/frontend/lib/api/types/meal-plan.ts` — MealPlanCreate, MealPlanOut, MealPlanQuery interfaces.
- `../Hoomi-Test/hoomi/frontend/lib/api/types/shopping.ts` — FoodItemSummary and SuppliesItemSummary are defined here (but will be redefined in recipe_models.dart — see D-05)

### Existing Model Patterns (mirror exactly)
- `lib/features/food/models/food_models.dart` — Primary pattern: `@freezed` class structure, `_nullableDateTimeFromJson` helper, `@JsonKey` usage, nullable field conventions, `FoodCategoryOut` (needed as import for RecipeOut.category)
- `lib/features/shopping/models/shopping_models.dart` — Secondary pattern reference

### Shared Pantry Infrastructure
- `lib/core/pantry/pantry_enums.dart` — `MealSlot` and `RecipeReadinessStatus` already defined; Phase 58 MUST fix RecipeReadinessStatus.needsLinking toJson (returns 'needs_linking' → fix to 'needs-linking')
- `lib/core/api/pantry_api_paths.dart` — Recipe and meal plan API paths already defined (lines ~130+)

### Phase Roadmap
- `.planning/ROADMAP.md` §"Phase 58: Recipe Models" — success criteria

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `_nullableDateTimeFromJson` / `_nullableDateTimeToJson`: in food_models.dart — copy the same private helpers into recipe_models.dart
- `_numFromJson` / `_numToJson` / `_nullableNumFromJson` / `_nullableNumToJson`: in food_models.dart — copy for `quantity`, `price`, `calories`, etc.
- `PantryUnit` enum: available in pantry_enums.dart — NOT used for ingredient units (see D-04: use String instead)
- `MealSlot` enum: available in pantry_enums.dart — USE for MealPlanCreate.mealSlot and MealPlanOut.mealSlot
- `RecipeReadinessStatus` enum: available in pantry_enums.dart — USE for RecipeReadiness.status (after bug fix in D-06)
- `FoodCategoryOut`: available in food_models.dart — import for RecipeOut.category

### Established Patterns
- File header: `// ignore_for_file: invalid_annotation_target`
- Part directives: `part 'recipe_models.freezed.dart'; part 'recipe_models.g.dart';`
- Import: `import 'package:freezed_annotation/freezed_annotation.dart';`
- Import pantry_enums: `import '../../core/pantry/pantry_enums.dart';`
- Import food_models: `import '../food/models/food_models.dart';` (for FoodCategoryOut)
- Run: `dart run build_runner build --delete-conflicting-outputs`

### Integration Points
- Phase 59 (Recipe Data + Controllers) will import from recipe_models.dart for all repository method signatures
- Phase 60 (Recipe UI Screens) will import from recipe_models.dart for all widget constructors
- `RecipeOut.category` requires `FoodCategoryOut` from food_models — cross-feature import is intentional

</code_context>

<specifics>
## Specific Ideas

- RecipeReadinessStatus bug in pantry_enums.dart must be fixed in this phase before it propagates to Phase 59/60 (see D-06)
- `ScrapedRecipeData` is needed to model the TS intersection type cleanly — avoids nullable field explosion in RecipeScrapeResponse
- `FoodItemSummary` and `SuppliesItemSummary` defined here in recipe_models.dart to keep the models self-contained without a circular import from shopping_models

</specifics>

<deferred>
## Deferred Ideas

- Recipe readiness SSE events (server-push when stock changes) → Phase 61 (cross-domain integration)
- RecipeUnit enum (typed unit enforcement) → deferred, String is sufficient for now

</deferred>

---

*Phase: 58-Recipe Models*
*Context gathered: 2026-05-21*
