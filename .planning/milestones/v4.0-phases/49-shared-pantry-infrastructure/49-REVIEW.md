---
phase: 49
reviewed: 2026-05-21T00:00:00Z
depth: standard
files_reviewed: 6
files_reviewed_list:
  - lib/core/pantry/pantry_enums.dart
  - lib/core/api/pantry_api_paths.dart
  - lib/core/websocket/websocket_event.dart
  - lib/core/routing/app_router.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
findings:
  critical: 1
  warning: 2
  info: 3
  total: 6
status: issues_found
---

# Phase 49: Code Review Report

**Reviewed:** 2026-05-21
**Depth:** standard
**Files Reviewed:** 6
**Status:** issues_found

## Summary

Phase 49 introduces shared pantry infrastructure: 4 enums, 66 API path constants, 4 new WebSocket event variants, pantry/shopping/recipes route scaffolding in the app router, and 48 l10n keys per locale. The structure is sound and consistent with existing patterns. One critical defect exists in enum deserialization (crash on unknown server values); two warnings cover a type-safety gap in `PantryApiPaths` and a missing l10n key. Three informational items are also noted.

---

## Critical Issues

### CR-01: All four `fromJson` methods throw on unrecognised server values — runtime crash

**File:** `lib/core/pantry/pantry_enums.dart:42` (and lines 57, 73, 97)

**Issue:** Every `fromJson` ends with `throw ArgumentError(...)`. If the backend adds a new enum variant (e.g. a future `PantryUnit.stone` or `RecipeReadinessStatus.calculating`) before the client is updated, the entire deserialization of any model containing that field will throw an unhandled exception. Because these enums are intended to be embedded in Freezed JSON models that are called from repositories, the exception will propagate uncaught through the Riverpod provider and render the screen in an error state — or crash in release builds depending on the error boundary.

**Fix:** Return a safe sentinel instead of throwing, or at minimum convert to a `null`-returning `tryFromJson` and let callers decide:

```dart
// Option A — null-safe helper (preferred for API-consumed enums)
static PantryUnit? tryFromJson(String value) {
  for (final unit in PantryUnit.values) {
    if (unit.toJson() == value) return unit;
  }
  return null; // caller falls back to a default or filters the item
}

// Option B — keep fromJson but use a fallback instead of throw
static PantryUnit fromJson(String value) {
  for (final unit in PantryUnit.values) {
    if (unit.toJson() == value) return unit;
  }
  // Log the unknown value; return a safe default rather than crashing.
  assert(false, 'Unknown PantryUnit: $value');
  return PantryUnit.piece; // or a dedicated `.unknown` sentinel
}
```

Apply the same fix to `MealSlot`, `ShoppingListStatus`, and `RecipeReadinessStatus`.

---

## Warnings

### WR-01: `PantryApiPaths.recipe(id)` shadows static sub-path constants — no type guard

**File:** `lib/core/api/pantry_api_paths.dart:149`

**Issue:** `recipe(id)` returns `/api/v1/pantry/recipes/$id`. Calling it with a reserved string — `recipe('categories')`, `recipe('search')`, `recipe('import')`, `recipe('tags')` — silently produces the same URL as the corresponding static constants (`recipeCategories`, `recipeSearch`, `recipeImport`, `recipeTags`). This is identical to the collision that bit similar REST clients historically and is undetectable at compile time. There is no type or assertion preventing the call.

**Fix:** Add a debug assertion to guard against known reserved path segments:

```dart
static const _reservedSegments = {'categories', 'tags', 'import', 'search'};

static String recipe(String id) {
  assert(
    !_reservedSegments.contains(id),
    'recipe() called with reserved segment "$id" — use the dedicated constant instead.',
  );
  return '/api/v1/pantry/recipes/$id';
}
```

Apply the same pattern to `suppliesItem`, `shoppingList`, and `mealPlan` where static sub-paths exist alongside the dynamic helper.

---

### WR-02: Missing `suppliesBatchesTitle` l10n key — supplies batches screen has no label

**File:** `lib/l10n/app_en.arb:1686` (and `lib/l10n/app_ar.arb`)

**Issue:** The food module defines `foodBatchesTitle` ("Batches") and the API exposes `suppliesItemBatches`/`suppliesItemBatch` endpoints, implying a supplies-batches screen will be built. The l10n file has `foodBatchesTitle` but no `suppliesBatchesTitle`. When the supplies-batches screen is built it will either silently reuse `foodBatchesTitle` (wrong label) or the developer will discover the gap and add a key mid-feature, breaking the string-freeze contract.

**Fix:** Add to both ARB files now while the pantry keys are being defined:

```json
// app_en.arb
"suppliesBatchesTitle": "Batches",

// app_ar.arb
"suppliesBatchesTitle": "الدفعات",
```

---

## Info

### IN-01: File-level comment in `pantry_api_paths.dart` says "4 domains" but defines 5

**File:** `lib/core/api/pantry_api_paths.dart:1`

**Issue:** `// Pantry module REST API path constants — all 4 domains (food, supplies, shopping, recipes, meal-plans).` lists five domains. Minor documentation inaccuracy.

**Fix:** Change to `all 5 domains` or `(food, supplies, shopping, recipes, meal-plans)` without the count.

---

### IN-02: `_buildPlaceholderScreen` called with `:id` template strings that never match a destination

**File:** `lib/core/routing/app_router.dart:277`

**Issue:** Lines 277, 279, 291, 293 pass literal strings like `'/pantry/food/:id'` and `'/pantry/food/:id/batches'` to `_buildPlaceholderScreen`. `destinationByRoute` will never match these strings, so the placeholder always falls back to the generic `Icons.apps_outlined` icon and `featureComingNext` / `modulePlaceholderBody` strings. This is acceptable scaffolding behaviour but is not self-documenting — a reader might expect these to resolve.

**Fix:** Either pass a `null` route to signal "no destination lookup needed" and let the helper handle it, or add a comment noting the intentional fallback:

```dart
// No navigation destination registered for detail routes — generic placeholder.
GoRoute(path: ':id', builder: (c, s) => _buildPlaceholderScreen(c, null)),
```

---

### IN-03: `AppRoutes.tags` (`/tags`) missing from `_protectedPaths` set

**File:** `lib/core/routing/app_router.dart:722`

**Issue:** The `_protectedPaths` set does not contain `AppRoutes.tags`. The tags list route at line 487 renders `SizedBox.shrink()` (scoped-out screen) but is not guarded. An unauthenticated user who navigates directly to `/tags` will not be redirected to login — `_isProtectedPath` returns `false` for the exact path `/tags` (line 799 only checks the set; the `path.startsWith('${AppRoutes.tags}/')` prefix check on line 803 does not match the bare `/tags` path without a trailing slash). This is pre-existing, not introduced by Phase 49, but the same omission pattern was not corrected when pantry routes were added, suggesting it will recur.

**Fix:** Add `AppRoutes.tags` to `_protectedPaths`:

```dart
const _protectedPaths = <String>{
  // ... existing entries ...
  AppRoutes.tags,     // add this
};
```

---

_Reviewed: 2026-05-21_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
