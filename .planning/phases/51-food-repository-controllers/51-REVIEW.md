---
status: issues_found
phase: 51-food-repository-controllers
depth: standard
reviewed: 2026-05-21
iteration: 3
findings:
  critical: 0
  warning: 1
  info: 2
  total: 3
files_reviewed: 4
files_reviewed_list:
  - lib/features/food/data/food_repository.dart
  - lib/features/food/data/food_controller.dart
  - lib/features/food/data/food_detail_controller.dart
  - lib/features/food/data/food_categories_controller.dart
---

# Phase 51: Code Review Report (Iteration 3 — Post-Fix Re-Review)

**Reviewed:** 2026-05-21
**Depth:** standard
**Files Reviewed:** 4
**Status:** issues_found (1 warning remains; WR-02 from iteration 2 resolved)

## Summary

WR-02 (mutation success emitted before list reload in `food_categories_controller.dart`) is fully resolved — all three mutation methods (`createCategory`, `updateCategory`, `deleteCategory`) now correctly sequence `await _reload()` before emitting `mutationStatus: success`. WR-01 (`_runBatchMutation`/`consumeItem` success signalled despite silent `_loadDetail` failure) is still unresolved. No new regressions introduced.

---

## Iteration History

| ID | Iteration 2 Status | Iteration 3 Status |
|----|--------------------|--------------------|
| WR-01 (new in it-2) | OPEN | OPEN — unchanged |
| WR-02 (new in it-2) | OPEN | RESOLVED |
| IN-01 | OPEN | OPEN (info, no change) |
| IN-02 | OPEN | OPEN (info, no change) |

---

## Warnings

### WR-01: `_runBatchMutation` and `consumeItem` emit success even when `_loadDetail` fails silently

**File:** `lib/features/food/data/food_detail_controller.dart:261-263` (batch) and `:180-181` (consume)

**Issue:** `_loadDetail` never rethrows — all errors are caught internally and absorbed into state (lines 233-250). After `await action()` / `await _repository.consumeFoodItem()` succeeds and `await _loadDetail(refreshing: true)` is called, if `_loadDetail` encounters a network error it sets `state.status = FoodDetailStatus.failure` (line 244-248) and returns normally. Execution then continues to the `success` assignment:

- `_runBatchMutation` line 263: `state = state.copyWith(batchStatus: FoodMutationStatus.success)`
- `consumeItem` line 181: `state = state.copyWith(consumeStatus: FoodMutationStatus.success)`

The resulting state simultaneously holds `status: failure` (detail reload failed) and `batchStatus/consumeStatus: success` (mutation acknowledged). UI components observing both fields will show a success snackbar while the detail view displays an error screen — contradictory feedback to the user.

**Fix:** Check `state.status` after `_loadDetail` before emitting success, in both methods:

```dart
// _runBatchMutation (lines 259-272)
try {
  await action();
  await _loadDetail(refreshing: true);
  if (!mounted) return;
  if (state.status != FoodDetailStatus.failure) {
    state = state.copyWith(batchStatus: FoodMutationStatus.success);
  } else {
    state = state.copyWith(
      batchStatus: FoodMutationStatus.failure,
      batchError: state.error,
    );
  }
} catch (error) { ... }

// consumeItem (lines 177-189)
try {
  await _repository.consumeFoodItem(state.itemId, request);
  await _loadDetail(refreshing: true);
  if (!mounted) return;
  if (state.status != FoodDetailStatus.failure) {
    state = state.copyWith(consumeStatus: FoodMutationStatus.success);
  } else {
    state = state.copyWith(
      consumeStatus: FoodMutationStatus.failure,
      consumeError: state.error,
    );
  }
} catch (error) { ... }
```

---

## Info

### IN-01 (carried over): `retry()` in `FoodCategoriesController` flashes loading spinner on non-empty state

**File:** `lib/features/food/data/food_categories_controller.dart:68-71`, `93`

**Issue:** `retry()` delegates to `load()`, which unconditionally sets `status: loading` regardless of whether categories are already populated. This causes a loading-spinner flash when retrying after a background refresh failure. `FoodController` preserves `state.status` when items exist.

**Fix:** `status: state.categories.isEmpty ? FoodCategoriesStatus.loading : state.status`

---

### IN-02 (carried over): `loadMore` `finally` block intent is unclear

**File:** `lib/features/food/data/food_controller.dart:153-157`

**Issue:** Both the success path (line 147) and the catch path (line 152) already set `isLoadingMore: false`. The `finally` block is the safety net for the stale-request early-return paths (lines 140, 150) where neither path clears the flag. The block is correct but reads as dead code without a comment explaining its purpose.

**Fix:** Add a comment: `// Safety net: clear loading flag if stale-request guard returned early above.`

---

_Reviewed: 2026-05-21 (iteration 3)_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
