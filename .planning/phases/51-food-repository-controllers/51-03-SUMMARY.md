---
phase: 51-food-repository-controllers
plan: "03"
subsystem: food-data-layer
tags: [food, controller, riverpod, state-notifier, batch, consume]
dependency_graph:
  requires: [51-01]
  provides: [food-detail-controller]
  affects: [phase-52-food-ui]
tech_stack:
  added: []
  patterns: [StateNotifier.family, re-fetch-after-mutation, clear-flag-copyWith]
key_files:
  created:
    - lib/features/food/data/food_detail_controller.dart
  modified: []
decisions:
  - "FoodMutationStatus single enum used for delete, batch, and consume — reduces boilerplate vs separate enums"
  - "consumeItem() calls _loadDetail(refreshing: true) after success — no optimistic update per D-02"
  - "_runBatchMutation() private helper centralises batchStatus transitions and re-fetch for all 3 batch ops"
metrics:
  duration: "10m"
  completed_date: "2026-05-21"
  tasks_completed: 2
  tasks_total: 2
  files_created: 1
  files_modified: 0
---

# Phase 51 Plan 03: FoodDetailController Summary

FoodDetailController — StateNotifier.family keyed by itemId with batch CRUD (addBatch/updateBatch/deleteBatch), consume action, and full re-fetch after every mutation.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Define enums, FoodDetailState, and provider | c489d03 | lib/features/food/data/food_detail_controller.dart |
| 2 | Implement FoodDetailController with load, refresh, delete, batch CRUD, consume | c489d03 | lib/features/food/data/food_detail_controller.dart |

## What Was Built

- `FoodDetailStatus` enum: initial, loading, loaded, notFound, failure
- `FoodMutationStatus` enum: idle, submitting, success, failure (single enum for delete/batch/consume)
- `FoodDetailState` plain Dart class with fields for itemId, detail (FoodItemOut?), isRefreshing, error, deleteStatus/deleteError, batchStatus/batchError, consumeStatus/consumeError; `FoodDetailState.initial(this.itemId)` const constructor; `copyWith()` with clear-flag booleans
- `foodDetailControllerProvider` as `StateNotifierProvider.family<FoodDetailController, FoodDetailState, String>` (D-06)
- `FoodDetailController.load()` / `refresh()` / `retry()` — load detail with status guard
- `FoodDetailController.deleteItem()` / `clearDeleteFeedback()` — submitting/success/failure pattern
- `FoodDetailController.consumeItem(ConsumeRequest)` — calls `_repository.consumeFoodItem()` then `_loadDetail(refreshing: true)` on success (D-01, D-02)
- `FoodDetailController.addBatch()`, `updateBatch()`, `deleteBatch()` via `_runBatchMutation()` helper — re-fetches full item after each op (D-05)
- `FoodDetailController._loadDetail()` — handles NotFoundException → notFound status
- `dart analyze` passes with zero issues

## Deviations from Plan

None — plan executed exactly as written. The `prefer_initializing_formals` info from `dart analyze` was resolved by using `const FoodDetailState.initial(this.itemId)` initializing formal.

## Threat Mitigations Applied

- T-51-05: `consumeStatus == submitting` state guard is naturally in place — UI can read this to prevent concurrent consume mutations.

## Known Stubs

None — pure data layer, no UI rendering.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes beyond what the plan specified.

## Self-Check: PASSED

- File exists: lib/features/food/data/food_detail_controller.dart — FOUND
- Commit c489d03 — FOUND
- `dart analyze` — zero issues confirmed
