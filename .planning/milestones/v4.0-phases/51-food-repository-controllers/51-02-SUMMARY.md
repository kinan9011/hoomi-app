---
phase: 51-food-repository-controllers
plan: "02"
subsystem: food
tags: [controller, riverpod, state-notifier, pagination, food, pantry]
dependency_graph:
  requires:
    - lib/features/food/data/food_repository.dart
    - lib/features/food/models/food_models.dart
    - lib/core/logging/logs.dart
  provides:
    - lib/features/food/data/food_controller.dart
  affects: []
tech_stack:
  added: []
  patterns:
    - StateNotifier<FoodState> with _requestId stale-response guard
    - FoodState plain Dart class with clearError/clearAppendError copyWith flags
    - offset/limit pagination (not page-based) with loadMore() guard
key_files:
  created:
    - lib/features/food/data/food_controller.dart
  modified: []
decisions:
  - "FoodItemQuery has no search field per food_models.dart — updateSearch() omitted per plan spec (plan explicitly noted: 'FoodItemQuery has no search field — skip this method')"
  - "Single commit for both task 1 (FoodState/FoodStatus) and task 2 (FoodController/provider) since both write to the same file"
metrics:
  duration: "~5 minutes"
  completed: "2026-05-21"
---

# Phase 51 Plan 02: FoodController Summary

FoodController StateNotifier with paginated list, pull-to-refresh, infinite scroll, and full FoodItemQuery filter support using offset/limit pagination.

## What Was Built

`lib/features/food/data/food_controller.dart` — Riverpod StateNotifier controller for the Food list domain.

- `FoodStatus` enum: 5 values — initial, loading, loaded, empty, failure
- `FoodState` plain Dart class with all required fields, `hasMore` getter (`items.length < total`), `copyWith()` with `clearError`/`clearAppendError` bool flags
- `FoodController extends StateNotifier<FoodState>`:
  - `_requestId` stale-response guard in `_loadPage()`
  - `load()` — fresh load at offset 0
  - `refresh()` — sets isRefreshing=true, try/finally clears it
  - `retry()` — delegates to `load()`
  - `loadMore()` — guard: `if (state.isLoadingMore || !state.hasMore) return;`, appends items, uses `items.length` as next offset
  - `applyFilters(categoryId, locationId, expired, expiringSoon, lowStock, limit)` — merges fields + offset=0
  - `clearFilters()` — resets to `const FoodItemQuery()`
  - `_applyQuery()` / `_loadPage()` private helpers
  - `dispose()` cancels `_searchDebounce` timer
- `foodControllerProvider` — `StateNotifierProvider<FoodController, FoodState>` calling `..load()` on creation
- `dart analyze`: zero errors

## Task Commits

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1+2 | FoodStatus enum, FoodState class, FoodController, foodControllerProvider | 162bd75 | lib/features/food/data/food_controller.dart |

## Deviations from Plan

None — plan executed exactly as written. `updateSearch()` was explicitly omitted by the plan spec (FoodItemQuery has no search field).

## Known Stubs

None — pure data layer, no UI rendering.

## Threat Flags

None. T-51-03 mitigated: `isLoadingMore` guard in `loadMore()` prevents concurrent page fetches. T-51-04 accepted: error objects stay in Riverpod state.

## Self-Check: PASSED

- `lib/features/food/data/food_controller.dart` — FOUND
- Commit 162bd75 — FOUND
- `dart analyze` — zero errors
- `foodControllerProvider` present — YES (1 occurrence)
- `_requestId` present — YES (4 occurrences)
- `hasMore` getter — YES
- `isLoadingMore || !state.hasMore` guard — YES
