# Phase 53 Context: Supplies Models + Data

## Domain
Supplies data layer — Freezed models, `SuppliesRepository` (12 endpoints), and Riverpod controllers. Mirrors the Food feature structure (`lib/features/food/`) but simpler: no expiry/nutrition/warnings, no barcode, no consume/audit. Restock replaces consume.

## Decisions

### Claude's Discretion
All implementation choices are at Claude's discretion — pure infrastructure phase. Follow Food patterns exactly (naming conventions, error handling via `_guard`, provider naming, controller structure).

**Key divergences from Food (intentional):**
- No barcode field on items
- No expiry / nutrition fields
- No `warnings` list on items
- No `consume` endpoint — use `restock` instead
- No audit log endpoint
- No safety alerts endpoint
- No `firstBatch` required at creation (supply items created without initial batch)

## Code Context

### Existing patterns to mirror
- Models: `lib/features/food/models/food_models.dart` — Freezed @freezed classes, `_nullableDateTimeFromJson`/`_numFromJson` helpers, `part` directives
- Repository: `lib/features/food/data/food_repository.dart` — `_guard()` wrapper, `dioProvider`, `Provider<T>`
- Controllers: `lib/features/food/data/food_controller.dart`, `food_detail_controller.dart`, `food_categories_controller.dart` — Riverpod `StateNotifier` / `AsyncNotifier` pattern
- Stats provider: `lib/features/food/data/food_stats_provider.dart`
- API paths: `lib/core/api/pantry_api_paths.dart` — supplies section already defined
- Enums: `lib/core/pantry/pantry_enums.dart` — `PantryUnit` shared

### Supplies API paths (from PantryApiPaths)
- `suppliesItems` — GET list, POST create
- `suppliesCategories` — GET list, POST create
- `suppliesStats` — GET
- `suppliesLowStock` — GET
- `suppliesItem(id)` — GET, PATCH, DELETE
- `suppliesItemRestock(id)` — POST
- `suppliesItemBatches(id)` — GET list, POST create
- `suppliesItemBatch(itemId, batchId)` — GET, PATCH, DELETE
- `suppliesCategory(id)` — GET, PATCH, DELETE

### Target file locations
- `lib/features/supplies/models/supplies_models.dart`
- `lib/features/supplies/data/supplies_repository.dart`
- `lib/features/supplies/data/supplies_controller.dart`
- `lib/features/supplies/data/supplies_detail_controller.dart`
- `lib/features/supplies/data/supplies_categories_controller.dart`
- `lib/features/supplies/data/supplies_stats_provider.dart`

## Specifics
- Run `flutter pub run build_runner build --delete-conflicting-outputs` after models
- `SuppliesItemQuery` must support pagination (`page`, `pageSize`), filter by `categoryId`, `locationId`, search by `name`
- `SuppliesItemPaginatedResult` mirrors `FoodItemPaginatedResult`
- `SuppliesStats` includes: totalItems, totalValue, lowStockCount, categories (list with counts)
- `SuppliesLowStockResult` is a list of `SuppliesItemOut`
- `SuppliesRestockRequest` has: `quantity` (num), `notes` (String), `purchaseDate` (DateTime?)
- Batch models mirror Food batch models exactly (same fields, no expiry)

## Deferred
- Supplies UI screens → Phase 54
- Shared `PantryBatchCard`/`PantryBatchFormSheet` extraction → Phase 54
