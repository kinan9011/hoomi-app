---
status: issues_found
phase: 51-food-repository-controllers
depth: standard
reviewed: 2026-05-21
iteration: 2
findings:
  critical: 0
  warning: 2
  info: 2
  total: 4
files_reviewed: 4
files_reviewed_list:
  - lib/features/food/data/food_repository.dart
  - lib/features/food/data/food_controller.dart
  - lib/features/food/data/food_detail_controller.dart
  - lib/features/food/data/food_categories_controller.dart
---

# Phase 51: Code Review Report (Iteration 2 — Post-Fix Re-Review)

**Reviewed:** 2026-05-21
**Depth:** standard
**Files Reviewed:** 4
**Status:** issues_found (2 new warnings; all original 8 findings resolved)

## Summary

All 8 original findings (CR-01, CR-02, WR-01 through WR-06) are confirmed resolved. Two new warnings were introduced by the fixes. No new critical issues.

---

## Original Findings — Resolution Status

| ID | Status | Notes |
|----|--------|-------|
| CR-01 | RESOLVED | `_guard()` now calls `ApiErrorMapper.map(error)` directly; `error.error` branch removed |
| CR-02 | RESOLVED | `clearDetail` flag added to `copyWith()`; used in `deleteItem` success path |
| WR-01 | RESOLVED | `_loadDetail` has `if (!mounted) return` guards on both success and failure paths |
| WR-02 | RESOLVED | `_reload()`, `load()`, and all mutation catch blocks in `FoodCategoriesController` have `mounted` guards |
| WR-03 | RESOLVED | `loadMore()` now participates in `_requestId` protocol; stale responses dropped |
| WR-04 | RESOLVED (was non-finding) | Original analysis confirmed the `finally` path is always safe |
| WR-05 | RESOLVED | `consumeItem` now awaits `_loadDetail` before setting `consumeStatus: success` |
| WR-06 | RESOLVED (documented) | Comment at line 160-161 explicitly documents the `null = unchanged` behaviour |

---

## Warnings

### WR-01 (new): `_runBatchMutation` sets `batchStatus: success` even when `_loadDetail` fails internally

**File:** `lib/features/food/data/food_detail_controller.dart:261-263`

**Issue:** `_loadDetail` never rethrows — all errors are caught and absorbed into state (lines 233-250). In `_runBatchMutation`, after `await action()` succeeds and `await _loadDetail(refreshing: true)` is called, if `_loadDetail` encounters a network error it silently sets `state.status = failure` and returns normally. Execution continues to line 263: `state = state.copyWith(batchStatus: FoodMutationStatus.success)`. The state is now simultaneously `status: failure` (detail reload failed) and `batchStatus: success` (mutation succeeded). UI components observing both fields will show a success snackbar while the detail view shows an error screen — a contradictory UX. The WR-05 fix for `consumeItem` correctly sequenced the `await`, but the underlying problem (swallowed errors in `_loadDetail`) means success is still signalled unconditionally.

**Fix:** Either make `_loadDetail` rethrow after absorbing error into state, or check `state.status` after the call:
```dart
Future<void> _runBatchMutation(Future<void> Function() action) async {
  state = state.copyWith(
    batchStatus: FoodMutationStatus.submitting,
    clearBatchError: true,
  );

  try {
    await action();
    await _loadDetail(refreshing: true);
    if (!mounted) return;
    // Only emit success if the detail reload did not fail
    if (state.status != FoodDetailStatus.failure) {
      state = state.copyWith(batchStatus: FoodMutationStatus.success);
    } else {
      state = state.copyWith(
        batchStatus: FoodMutationStatus.failure,
        batchError: state.error,
      );
    }
  } catch (error) {
    if (!mounted) return;
    printError(error, null, '[FoodDetailController] _runBatchMutation failed');
    state = state.copyWith(
      batchStatus: FoodMutationStatus.failure,
      batchError: error,
    );
  }
}
```
Apply the same guard to `consumeItem` (line 181): check `state.status` before emitting `consumeStatus: success`.

---

### WR-02 (new): `createCategory`/`updateCategory`/`deleteCategory` emit `mutationStatus: success` before list reload — stale list visible on success

**File:** `lib/features/food/data/food_categories_controller.dart:102-104`, `127-129`, `150-152`

**Issue:** In all three mutation methods the sequence is:
1. `state = state.copyWith(mutationStatus: success)`
2. `await _reload()`

The UI observes `mutationStatus: success` while the category list is still the pre-mutation snapshot. If the UI closes the mutation dialog on `success` and renders the list, it briefly shows stale data. More critically, if `_reload()` fails (network error), `_reload` silently suppresses the error (lines 184-188 catch and log only), leaving the list permanently stale with no indication to the user. This is structurally identical to the original WR-05 pattern that was fixed in `food_detail_controller.dart`.

**Fix:** Move `mutationStatus: success` after `_reload()` completes:
```dart
Future<void> createCategory(FoodCategoryCreate request) async {
  state = state.copyWith(
    mutationStatus: FoodCategoryMutationStatus.submitting,
    clearMutationError: true,
  );
  try {
    await _repository.createCategory(request);
    await _reload();
    if (!mounted) return;
    state = state.copyWith(mutationStatus: FoodCategoryMutationStatus.success);
  } catch (error) {
    if (!mounted) return;
    printError(error, null, '[FoodCategoriesController] createCategory failed');
    state = state.copyWith(
      mutationStatus: FoodCategoryMutationStatus.failure,
      mutationError: error,
    );
  }
}
```
Apply the same reorder to `updateCategory` and `deleteCategory`. Note: `_reload` currently swallows its own errors, so `success` will still be emitted even if the list refresh fails — acceptable trade-off if documented.

---

## Info

### IN-01 (carried over): `retry()` in `FoodCategoriesController` flashes loading spinner on non-empty state

**File:** `lib/features/food/data/food_categories_controller.dart:68-71`, `93`

**Issue:** `retry()` delegates to `load()`, which unconditionally sets `status: loading` regardless of whether categories are already populated. This causes a loading spinner flash when retrying after a background refresh failure. `FoodController` preserves `state.status` when items exist.

**Fix:** `status: state.categories.isEmpty ? FoodCategoriesStatus.loading : state.status`

---

### IN-02 (new): `loadMore` `finally` block may emit spurious state write

**File:** `lib/features/food/data/food_controller.dart:153-157`

**Issue:** The `finally` block at lines 153-157 checks `state.isLoadingMore` before resetting it. Both the success path (line 147) and the catch path (line 152) already set `isLoadingMore: false`. The `finally` is a safety net for edge cases not reachable by those two paths. As written it is dead code under normal operation and triggers a redundant rebuild when the stale-request guard (`requestId != _requestId`) returns early — because neither the success nor catch path set `isLoadingMore: false` before returning on the stale guard, so `finally` is actually needed in those cases. However the `mounted` check inside `finally` is correct. This is low-risk but the intent is unclear — a comment would prevent future confusion.

**Fix:** Add a comment: `// Safety net: clear loading flag if stale-request guard returned early above.`

---

_Reviewed: 2026-05-21 (iteration 2)_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
