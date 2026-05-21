---
phase: 53-supplies-models-data
plan: "02"
subsystem: supplies/data
tags: [repository, controllers, providers, supplies]
key-files:
  created:
    - lib/features/supplies/data/supplies_repository.dart
    - lib/features/supplies/data/supplies_controller.dart
    - lib/features/supplies/data/supplies_detail_controller.dart
    - lib/features/supplies/data/supplies_categories_controller.dart
    - lib/features/supplies/data/supplies_stats_provider.dart
decisions:
  - SupplyItemQuery uses page/pageSize (not offset/limit like Food), so loadMore computes nextPage from items.length / pageSize
  - SuppliesMutationStatus defined in supplies_detail_controller.dart and imported by supplies_controller.dart
---

# Plan 53-02: Supplies Repository + Controllers

## Commits

| Task | Commit | Description |
|------|--------|-------------|
| 1+2  | 9a9c014 | feat(53): SuppliesRepository + controllers + stats provider |

## What Was Built

Five files completing the supplies data layer:

1. **supplies_repository.dart** — `SuppliesRepository` with 17 async methods covering all `PantryApiPaths.supplies*` endpoints: fetch/create/update/delete for items, batches, categories; `restockSupplyItem` (POST to `suppliesItemRestock`); `fetchStats` and `fetchLowStock`. `_guard` wraps every call with `ApiErrorMapper`.

2. **supplies_controller.dart** — `SuppliesController` (StateNotifier) with `SuppliesState` (query, items, total, pagination flags, createStatus). Supports `load`, `refresh`, `retry`, `loadMore`, `applyFilters` (categoryId, locationId, search, pageSize), `clearFilters`, `createItem`. Uses `_requestId` guard to cancel stale responses.

3. **supplies_detail_controller.dart** — `SuppliesDetailController` (StateNotifier.family) with `SuppliesDetailState` containing `restockStatus`/`restockError` (no consumeStatus). Methods: `load`, `refresh`, `retry`, `deleteItem`, `restockItem`, `addBatch`, `updateBatch`, `deleteBatch`. `_loadDetail` catches `NotFoundException` → `notFound` status.

4. **supplies_categories_controller.dart** — `SuppliesCategoriesController` with full CRUD: `load`, `retry`, `createCategory`, `updateCategory`, `deleteCategory`, `clearMutationFeedback`. `_reload` refreshes list after mutations.

5. **supplies_stats_provider.dart** — `suppliesStatsProvider = FutureProvider.autoDispose<SupplyStats>` using `ref.watch(suppliesRepositoryProvider).fetchStats()`.

## Deviations

1. **page/pageSize pagination** — `SupplyItemQuery` uses `page`/`pageSize` (not `offset`/`limit` like `FoodItemQuery`). `loadMore` computes `nextPage = items.length ~/ pageSize + 1`. Not a deviation from plan intent, just a structural difference noted.

## Self-Check

PASSED — `flutter analyze lib/features/supplies/data/` reports 0 errors; all 16 repository methods + `_guard` implemented (17 `Future<` occurrences); no `consume` anywhere in data layer; `restockItem` and `restockSupplyItem` both present; `suppliesRepositoryProvider` referenced in all four consumer files.
