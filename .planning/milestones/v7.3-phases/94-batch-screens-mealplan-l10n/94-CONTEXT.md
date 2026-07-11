# Phase 94: Batch Screens + Meal-Plan Polish + L10n Cleanup - Context

**Gathered:** 2026-07-11
**Status:** Ready for planning
**Depends on:** Phase 93

<domain>
## Phase Boundary

Replace the two placeholder batch routes (`/pantry/food/:id/batches`, `/pantry/supplies/:id/batches`) with real screens; resolve meal-plan `coverUrl` divergence and add notes; clear hardcoded-string debt across `locations_screen.dart`, dashboard widgets, and navigation destinations.

No new backend dependencies. All paths and DTOs already in `pantry_api_paths.dart` and feature models.

</domain>

<decisions>
## Implementation Decisions

### Batch screens (food + supplies)
- New screens: `lib/features/food/ui/food_batches_screen.dart`, `lib/features/supplies/ui/supplies_batches_screen.dart`
- Shared widget refactor: extend `lib/core/pantry/widgets/pantry_batch_form_sheet.dart` to support both `FoodItemBatchOut` and `SupplyItemBatchOut` via a sealed-class payload or generic type parameter — pick whichever is shorter; default to sealed if both yield ~similar line count
- New repo methods on `FoodRepository` / `SuppliesRepository`: `fetchBatches(itemId)`, `addBatch`, `updateBatch`, `deleteBatch` (call `PantryApiPaths.foodBatches` / `suppliesBatches`)
- FEFO ordering enforced by the server response — display as-is, no client-side re-sort
- Empty state, loading state, error state all share the same skeleton as existing Food/Supplies list screens
- Replace placeholders in `lib/core/routing/app_router.dart:393` (food) and `:427` (supplies)

### Meal-plan polish
- Resolve divergence #9: `MealPlanOut.coverUrl` is a relative path or `null` — add `Uri.parse(currentBaseUrl + coverUrl)` resolution helper; render placeholder when null
- Add `notes` field to `MealPlanDaySheet` (backend already supports it; UI missed)
- Verify `meal_plan_calendar_screen.dart` create + delete round-trip succeeds against `https://hoomi-backend.kinan.me` test creds

### L10n cleanup
- Keys to add (en/de/ar):
  - `dashboardPantryExpiryTitle`
  - `dashboardNoActiveShoppingList`
  - `dashboardShoppingListItemsCount(int)`
  - `dashboardMaintenanceTitle`
  - `upgradeToUnlock`
  - `navTags`
  - 5 TODO strings in `lib/features/locations/ui/locations_screen.dart` (lines 40, 46, 61, 75, 89)
  - `foodWarningViewAll` already exists; verify no missing-key warnings
- Run `flutter gen-l10n`; verify en/de/ar have matching key counts
- No new translation content for German — selective German pattern matches existing utilities behavior (line 161 of STATE.md)

### Test additions
- `test/features/food/food_batches_controller_test.dart` (new): CRUD all four endpoints
- `test/features/supplies/supplies_batches_controller_test.dart` (new): CRUD
- `test/features/recipes/meal_plan_calendar_controller_test.dart` (extend): coverUrl resolution + notes round-trip

### Claude's Discretion
- Exact card layout for batch list rows (match `FoodBatchRow` / supply batch widget patterns)
- Whether to merge food and supplies batch screens behind a shared widget with a sealed type — default: no, keep two screens but share the form sheet

</decisions>

