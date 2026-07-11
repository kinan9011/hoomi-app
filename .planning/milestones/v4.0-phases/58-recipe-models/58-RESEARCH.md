# Phase 58: Recipe Models - Research

**Researched:** 2026-05-21
**Domain:** Flutter / Freezed data models (Recipes + Meal Plans)
**Confidence:** HIGH — all source files read directly; no assumptions needed

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- D-01: Single file `lib/features/recipes/models/recipe_models.dart`
- D-02: Feature dir `lib/features/recipes/` with `models/`, `data/`, `ui/` sub-dirs created this phase
- D-03: All models are Freezed EXCEPT `RecipeQuery` and `MealPlanQuery` (plain Dart classes with `toQueryParameters()`)
- D-04: `RecipeIngredientCreate/Update/Out.unit` → `String` (not PantryUnit enum)
- D-05: `FoodItemSummary` and `SuppliesItemSummary` defined in recipe_models.dart (not imported from shopping)
- D-06: Fix `RecipeReadinessStatus.needsLinking.toJson()` in pantry_enums.dart: `'needs_linking'` → `'needs-linking'`; fix `fromJson` to match
- D-07: `NutritionInfo` — 6 nullable `num?` fields: `protein?`, `fat?`, `carbs?`, `fiber?`, `sugar?`, `sodium?`
- D-08: `SubStepData` — `text: String`, `durationMinutes: int`, `position: int`
- D-09: `TagOut` — `id`, `name`, `recipeCount: int`, `createdAt: DateTime`. `TagCreate(name)` and `TagUpdate(name)` plain Freezed
- D-10: `ScrapedRecipeData` — separate Freezed class for TS intersection type
- D-11: Use `MealSlot` from pantry_enums.dart; do NOT redefine
- D-12: Use `RecipeReadinessStatus` from pantry_enums.dart with `@JsonKey(fromJson:..., toJson: _recipeReadinessStatusToJson)`
- D-13: Nullable fields in `RecipeOut` explicitly listed; lists use `@Default([])`
- D-14: `RecipeOut.category` typed `FoodCategoryOut?` — import from food_models.dart

### Claude's Discretion
- `RecipeOut.imagePath`, `RecipeStepOut.imagePath`: `String`
- `RecipeIngredientOut.availabilityStatus`, `linkType`: `String`
- `RecipeIngredientOut.availableQuantity`, `requiredQuantity`: `num`
- DateTime parsing: use `_nullableDateTimeFromJson`/`_nullableDateTimeToJson` helpers
- `RecipeOut.totalStepTime`: `int`
- `RecipeOut.ingredientCount`: `int`
- `RecipeQuery.tag`: `List<String>?`, `favorites: bool?`
- `createdAt`/`updatedAt` in Out-classes: `DateTime` (not nullable)

### Deferred Ideas (OUT OF SCOPE)
- Recipe readiness SSE events → Phase 61
- RecipeUnit enum → deferred
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| RECP-01 | NutritionInfo, RecipeCreate, RecipeUpdate models | TS interfaces confirmed; all fields mapped below |
| RECP-02 | RecipeReadiness model with RecipeReadinessStatus enum | Enum exists in pantry_enums.dart; bug confirmed |
| RECP-03 | Tag models (TagOut, TagCreate, TagUpdate) | TS TagOut interface confirmed |
| RECP-04 | Step models (SubStepData, RecipeStepCreate, RecipeStepUpdate, RecipeStepOut) | TS interfaces confirmed |
| RECP-05 | Photo models (RecipePhotoOut, RecipePhotoUpdate) | TS interfaces confirmed |
| RECP-06 | RecipeOutSummary, RecipeOut | TS interface confirmed; FoodCategoryOut import path confirmed |
| RECP-07 | RecipeQuery (plain Dart class) | TS interface confirmed |
| RECP-08 | Ingredient models (FoodItemSummary, SuppliesItemSummary, RecipeIngredientCreate/Update/Out, ScrapedIngredient, IngredientSelection, AddToListRequest, AddToListResponse) | TS interfaces confirmed from shopping.ts + recipe.ts |
| RECP-09 | Import/scrape models (RecipeImportRequest, ScrapedRecipeData, RecipeScrapeResponse) | TS intersection type handled via D-10 |
| MEAL-01 | MealPlanCreate, MealPlanOut | TS interfaces confirmed from meal-plan.ts |
| MEAL-02 | MealPlanQuery (plain Dart class) | TS interface confirmed |
</phase_requirements>

---

## Summary

Phase 58 creates `lib/features/recipes/models/recipe_models.dart` — a single-file Freezed model file
mirroring the established food_models.dart and shopping_models.dart pattern. All TS source interfaces
have been read directly from the canonical sources. The bug in `RecipeReadinessStatus.needsLinking.toJson()`
is confirmed. No recipe-related Dart model code exists yet in the codebase — this is a greenfield file.

The only file that gets modified (not created) is `lib/core/pantry/pantry_enums.dart` for the
`RecipeReadinessStatus` bug fix.

**Primary recommendation:** Mirror food_models.dart exactly — same file header, same helpers, same
`@freezed`/`@JsonSerializable(explicitToJson: true)` pattern for nested models. Build with
`dart run build_runner build --delete-conflicting-outputs` after creation.

---

## Confirmed Patterns (from food_models.dart — mirror exactly)

### File Header
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';

part 'recipe_models.freezed.dart';
part 'recipe_models.g.dart';
```

### Freezed Class Pattern (simple)
```dart
@freezed
class TagOut with _$TagOut {
  const factory TagOut({
    required String id,
    required String name,
    required int recipeCount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    required DateTime createdAt,
  }) = _TagOut;

  factory TagOut.fromJson(Map<String, dynamic> json) => _$TagOutFromJson(json);
}
```

### Freezed Class Pattern (nested / explicitToJson)
```dart
@freezed
class RecipeCreate with _$RecipeCreate {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeCreate({
    required String name,
    String? description,
    // ...nested NutritionInfo? nutrition,
  }) = _RecipeCreate;

  factory RecipeCreate.fromJson(Map<String, dynamic> json) => _$RecipeCreateFromJson(json);
}
```
Use `@JsonSerializable(explicitToJson: true)` on any class that contains nested Freezed objects.

### Default List Pattern
```dart
@Default(<RecipeIngredientOut>[]) List<RecipeIngredientOut> ingredients,
```

### Enum @JsonKey Pattern (for RecipeReadinessStatus)
```dart
@JsonKey(
  fromJson: RecipeReadinessStatus.fromJson,
  toJson: _recipeReadinessStatusToJson,
)
required RecipeReadinessStatus status,
```
Private top-level helper:
```dart
String _recipeReadinessStatusToJson(RecipeReadinessStatus s) => s.toJson();
```

### MealSlot @JsonKey Pattern
```dart
@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)
required MealSlot mealSlot,
```
```dart
String _mealSlotToJson(MealSlot s) => s.toJson();
```

### Query Class Pattern (plain Dart with toQueryParameters)
```dart
class RecipeQuery {
  final String? categoryId;
  final String? q;
  final List<String>? tag;
  final bool? favorites;

  const RecipeQuery({this.categoryId, this.q, this.tag, this.favorites});

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (categoryId != null) params['categoryId'] = categoryId!;
    if (q != null) params['q'] = q!;
    if (tag != null && tag!.isNotEmpty) params['tag'] = tag!;
    if (favorites != null) params['favorites'] = favorites!;
    return params;
  }
}
```

---

## Model Inventory (complete, with confirmed TS field names)

### Helper Models (defined first, used by others)

**NutritionInfo** (Freezed, no fromJson needed — embedded via explicitToJson)
- `protein: num?`, `fat: num?`, `carbs: num?`, `fiber: num?`, `sugar: num?`, `sodium: num?`
- All use `@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)`

**SubStepData** (Freezed)
- `text: String`, `durationMinutes: int`, `position: int`

**FoodItemSummary** (Freezed — D-05, defined here not in shopping)
- `id: String`, `name: String`
- `quantity: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`
- `unit: String`, `categoryId: String?`

**SuppliesItemSummary** (Freezed — D-05, identical structure to FoodItemSummary)
- `id: String`, `name: String`
- `quantity: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`
- `unit: String`, `categoryId: String?`

**ScrapedIngredient** (Freezed)
- `quantity: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`
- `unit: String`, `name: String`

**IngredientSelection** (Freezed)
- `ingredientId: String`, `include: bool`
- `quantity: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`

### Tag Models

**TagOut** (Freezed)
- `id: String`, `name: String`, `recipeCount: int`
- `createdAt: DateTime` — `@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)`

**TagCreate** (Freezed)
- `name: String`

**TagUpdate** (Freezed)
- `name: String`

### Readiness

**RecipeReadiness** (Freezed)
- `status: RecipeReadinessStatus` — `@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson)`
- `coveragePercent: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`
- `missingCount: int`, `requiredCount: int`, `availableCount: int`, `unlinkedCount: int`

### Step Models

**RecipeStepCreate** (Freezed, explicitToJson)
- `title: String?`, `body: String?`, `durationMinutes: int?`
- `subSteps: List<SubStepData>?` — nullable, no @Default

**RecipeStepUpdate** (Freezed, explicitToJson)
- Same as RecipeStepCreate

**RecipeStepOut** (Freezed, explicitToJson)
- `id: String`, `title: String`, `body: String`, `position: int`, `durationMinutes: int`
- `imagePath: String` (may be empty string)
- `@Default(<SubStepData>[]) List<SubStepData> subSteps`
- `createdAt: DateTime`, `updatedAt: DateTime` — `@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)`

### Photo Models

**RecipePhotoOut** (Freezed)
- `id: String`, `filePath: String`, `fileUrl: String`
- `caption: String?`, `position: int`, `isCover: bool`
- `createdAt: DateTime` — `@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)`

**RecipePhotoUpdate** (Freezed)
- `caption: String?`

### Summary / Full Recipe

**RecipeOutSummary** (Freezed)
- `id: String`, `name: String`, `coverUrl: String?`

**RecipeCreate** (Freezed, explicitToJson)
- `name: String` (required)
- `description: String?`, `servings: num?`, `prepTime: num?`, `cookTime: num?`
- `instructions: String?`, `categoryId: String?`, `notes: String?`, `cuisine: String?`
- `calories: int?`
- `nutrition: NutritionInfo?`

**RecipeUpdate** (Freezed, explicitToJson)
- `name: String`, `description: String` (both required per TS)
- `servings: num?`, `prepTime: num?`, `cookTime: num?`, `instructions: String?`
- `categoryId: String?`, `notes: String?`, `cuisine: String?`, `calories: int?`
- `nutrition: NutritionInfo?`

**RecipeOut** (Freezed, explicitToJson)
- Required: `id: String`, `name: String`, `description: String`
- `servings: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`
- `prepTime: int`, `cookTime: int`, `instructions: String`
- `imagePath: String`, `sourceType: String`
- Optional strings: `sourceName: String?`, `sourceUrl: String?`, `notes: String?`, `cuisine: String?`
- `importedAt: DateTime?` — `@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson, includeIfNull: false)`
- `calories: int?`
- `nutrition: NutritionInfo?`
- `createdAt: DateTime`, `updatedAt: DateTime` — `@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)`
- `category: FoodCategoryOut?`
- `ingredientCount: int`
- `isFavorite: bool`
- `totalStepTime: int`
- `coverUrl: String?`
- `readiness: RecipeReadiness`
- `@Default(<RecipeIngredientOut>[]) List<RecipeIngredientOut> ingredients`
- `@Default(<TagOut>[]) List<TagOut> tags`
- `@Default(<RecipeStepOut>[]) List<RecipeStepOut> steps`
- `@Default(<RecipePhotoOut>[]) List<RecipePhotoOut> photos`
- `@Default(<RecipeOutSummary>[]) List<RecipeOutSummary> relatedRecipes`

### Query Classes (plain Dart — no Freezed, no fromJson)

**RecipeQuery**
- `categoryId: String?`, `q: String?`, `tag: List<String>?`, `favorites: bool?`

**MealPlanQuery**
- `from: String`, `to: String` (YYYY-MM-DD strings, not DateTime)

### Ingredient Models

**RecipeIngredientCreate** (Freezed)
- `name: String`
- `quantity: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`
- `unit: String` (NOT PantryUnit — D-04)
- `optional: bool`
- `foodItemId: String?`, `suppliesItemId: String?`

**RecipeIngredientUpdate** (Freezed)
- Same fields as RecipeIngredientCreate

**RecipeIngredientOut** (Freezed, explicitToJson)
- `id: String`, `name: String`
- `quantity: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`
- `unit: String`, `optional: bool`
- `createdAt: DateTime`, `updatedAt: DateTime` — `@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)`
- `foodItem: FoodItemSummary?`, `suppliesItem: SuppliesItemSummary?`
- `availabilityStatus: String`, `linkType: String`
- `availableQuantity: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`
- `requiredQuantity: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`

### Shopping Integration

**AddToListRequest** (Freezed, explicitToJson)
- `shoppingListId: String`, `servings: num` — `@JsonKey(fromJson: _numFromJson, toJson: _numToJson)`
- `mode: String?` (values: "all" | "missing-only" | "selected")
- `@Default(<IngredientSelection>[]) List<IngredientSelection> ingredientSelections`

**AddToListResponse** (Freezed, explicitToJson)
- Note: references `ShoppingItemOut` from shopping_models.dart — need import
- `@Default(<ShoppingItemOut>[]) List<ShoppingItemOut> created`
- `@Default(<RecipeIngredientOut>[]) List<RecipeIngredientOut> skipped`

### Import / Scrape Models

**ScrapedRecipeData** (Freezed, explicitToJson — handles TS intersection type per D-10)
- All RecipeCreate fields PLUS:
- `sourceUrl: String?`, `sourceType: String?`
- `ingredients: List<ScrapedIngredient>?`
- `steps: List<String>?`

**RecipeImportRequest** (Freezed, explicitToJson)
- `sourceType: String`, `sourceName: String?`, `sourceUrl: String?`, `imageUrl: String?`
- `recipe: RecipeCreate`
- `ingredients: List<RecipeIngredientCreate>?`
- `steps: List<String>?`, `tags: List<String>?`

**RecipeScrapeResponse** (Freezed, explicitToJson)
- `recipe: ScrapedRecipeData`
- `imageUrl: String`, `partial: bool`
- `tags: List<String>?`

### Meal Plan Models

**MealPlanCreate** (Freezed)
- `recipeId: String`
- `plannedDate: String` (YYYY-MM-DD — keep as String, not DateTime)
- `@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) required MealSlot mealSlot`
- `notes: String?`

**MealPlanOut** (Freezed)
- `id: String`, `recipeId: String`, `recipeName: String`
- `coverUrl: String?`
- `plannedDate: String` (YYYY-MM-DD — keep as String)
- `@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) required MealSlot mealSlot`
- `notes: String?`

---

## Bug Fix Required

**File:** `lib/core/pantry/pantry_enums.dart` lines 103–118

**Current (broken):**
```dart
case RecipeReadinessStatus.needsLinking:
  return 'needs_linking';  // BUG: underscore
```
Also, `fromJson` iterates `status.toJson() == value` — so if toJson returns `'needs_linking'`,
fromJson will never match backend's `'needs-linking'`.

**Fix:**
```dart
case RecipeReadinessStatus.needsLinking:
  return 'needs-linking';  // FIXED: hyphen matches backend
```
`fromJson` requires no other change — it loops `status.toJson() == value`, so fixing toJson
automatically fixes fromJson matching.

**Confirmed:** The TS source `RecipeReadiness.status` type is:
`"ready" | "partial" | "missing" | "needs-linking"` — hyphen confirmed.

---

## Integration Points

### Imports needed in recipe_models.dart
```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';       // MealSlot, RecipeReadinessStatus
import 'package:hoomi_app/features/food/models/food_models.dart'; // FoodCategoryOut
import 'package:hoomi_app/features/shopping/models/shopping_models.dart'; // ShoppingItemOut (AddToListResponse)
```

### No circular dependency risk
- food_models.dart does NOT import recipe_models
- shopping_models.dart does NOT import recipe_models
- recipe_models imports from both — one-way dependency only

### Enum import paths (confirmed from pantry_enums.dart)
- `MealSlot` — line 64: `enum MealSlot { breakfast, lunch, dinner, snack; }`
- `RecipeReadinessStatus` — line 97: `enum RecipeReadinessStatus { ready, partial, missing, needsLinking; }`
- Both have `toJson()` and `fromJson(String)` methods

### FoodCategoryOut import (confirmed from food_models.dart)
- Defined at line 34: `class FoodCategoryOut with _$FoodCategoryOut`
- Package path: `package:hoomi_app/features/food/models/food_models.dart`

---

## Private Serialization Helpers (copy verbatim from food_models.dart)

These are private top-level functions — copy the same implementations:

```dart
DateTime? _nullableDateTimeFromJson(Object? value) { ... }  // handles null, empty, zero-date
String? _nullableDateTimeToJson(DateTime? value) => value?.toIso8601String();
num? _nullableNumFromJson(Object? value) { ... }
Object? _nullableNumToJson(num? value) => value;
num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;
Object _numToJson(num value) => value;
```

Additional helpers needed (not in food_models — new for recipe_models):
```dart
String _recipeReadinessStatusToJson(RecipeReadinessStatus s) => s.toJson();
String _mealSlotToJson(MealSlot s) => s.toJson();
```

---

## Directory Structure to Create

```
lib/features/recipes/
├── models/
│   ├── recipe_models.dart          ← create (main deliverable)
│   ├── recipe_models.freezed.dart  ← generated (build_runner)
│   └── recipe_models.g.dart        ← generated (build_runner)
├── data/                           ← create empty dir (placeholder for Phase 59)
└── ui/                             ← create empty dir (placeholder for Phase 60)
```

---

## Build Steps

1. Create directory: `mkdir -p lib/features/recipes/{models,data,ui}`
2. Fix bug in pantry_enums.dart (RecipeReadinessStatus.needsLinking)
3. Create recipe_models.dart
4. Run build_runner:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
5. Verify generated files exist: `recipe_models.freezed.dart`, `recipe_models.g.dart`
6. Run `flutter analyze` — expect 0 errors in new files

---

## Existing Recipe Code (none — greenfield)

Dart files referencing "recipe" are:
- `pantry_api_paths.dart` — API paths already defined (no models)
- `pantry_enums.dart` — enums already defined (needs bug fix)
- l10n files — localization strings only
- `app_router.dart`, `navigation_destinations.dart`, `websocket_*` — routing/event stubs only

No `lib/features/recipes/` directory exists yet. No recipe Freezed models exist.

---

## Package Legitimacy Audit

No new packages required. All dependencies already in pubspec:
- `freezed_annotation` — existing
- `build_runner` + `freezed` — existing (used by food_models, shopping_models)
- `json_annotation` — existing

---

## Sources

- `lib/features/food/models/food_models.dart` — pattern source, confirmed [VERIFIED: direct read]
- `lib/features/shopping/models/shopping_models.dart` — secondary pattern, confirmed [VERIFIED: direct read]
- `lib/core/pantry/pantry_enums.dart` — enum source + bug location, confirmed [VERIFIED: direct read]
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/lib/api/types/recipe.ts` — TS interface source [VERIFIED: direct read]
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/lib/api/types/meal-plan.ts` — TS interface source [VERIFIED: direct read]
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/lib/api/types/shopping.ts` — FoodItemSummary/SuppliesItemSummary source [VERIFIED: direct read]
- `.planning/phases/58-recipe-models/58-CONTEXT.md` — locked decisions [VERIFIED: direct read]
