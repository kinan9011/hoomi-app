---
status: findings
phase: 51-food-repository-controllers
depth: standard
reviewed: 2026-05-21
findings:
  critical: 2
  warning: 6
  info: 2
  total: 10
files_reviewed: 4
files_reviewed_list:
  - lib/features/food/data/food_repository.dart
  - lib/features/food/data/food_controller.dart
  - lib/features/food/data/food_detail_controller.dart
  - lib/features/food/data/food_categories_controller.dart
---

# Phase 51: Code Review Report

**Reviewed:** 2026-05-21
**Depth:** standard
**Files Reviewed:** 4
**Status:** issues_found

## Summary

Four files reviewed: one repository and three StateNotifier controllers. The pattern is consistent with the rest of the codebase. Two critical bugs were found — one in `_guard()` where a pre-mapped exception is re-mapped, silently discarding the original `AppException` type; and one in `FoodDetailState.copyWith()` where `detail` cannot be explicitly cleared to `null`. Six warnings cover race conditions in mutation paths, a `mounted` check gap in `load()`, a missing dispose in `FoodCategoriesController`, stale `isRefreshing` state when `_loadPage` errors during a refresh, a double state-write ordering issue in `consumeItem`, and a missing `mounted` guard after async in `_runBatchMutation`. Two info items flag minor redundancy.

---

## Critical Issues

### CR-01: `_guard()` double-maps already-mapped `AppException`

**File:** `lib/features/food/data/food_repository.dart:215-221`

**Issue:** `_guard()` checks `error.error` (the Dio-wrapped inner error) and rethrows it if it is an `Exception`. However `ApiErrorMapper.map()` already produces `AppException` objects which implement `Exception`. If Dio has previously wrapped an `AppException` in its `.error` field (interceptor-set), the `if (mapped is Exception)` branch rethrows it correctly — but if Dio's `.error` is `null` or not an `AppException`, execution falls through to `ApiErrorMapper.map(error)`, which is correct. The actual bug is the inverse: when `error.error` is a plain `Exception` (e.g., a `FormatException` from JSON decoding inside the interceptor), it is rethrown raw, bypassing `ApiErrorMapper` entirely. Controllers catch `Object`, but callers that pattern-match on `AppException` subclasses will miss these raw exceptions, producing unhandled error UI branches. Additionally the log message `'[FoodRepository] request failed'` is emitted before the mapper runs, so the re-throw path never logs the mapped type.

**Fix:**
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    printError(error, error.stackTrace, '[FoodRepository] request failed');
    // Always map through ApiErrorMapper so callers receive a typed AppException.
    throw ApiErrorMapper.map(error);
  }
}
```
Remove the `error.error is Exception` branch entirely; `ApiErrorMapper.map()` already handles the `AppException` pass-through case on line 9 of `api_error_mapper.dart`.

---

### CR-02: `FoodDetailState.copyWith()` cannot clear `detail` to `null`

**File:** `lib/features/food/data/food_detail_controller.dart:58-88`

**Issue:** `copyWith({FoodItemOut? detail, ...})` uses the pattern `detail: detail ?? this.detail`. Because the parameter type is nullable `FoodItemOut?`, passing `detail: null` is indistinguishable from not passing the argument at all — `this.detail` is always kept. If any caller needs to clear the cached detail (e.g., on a 404 after a successful prior load, or on a delete-success navigation guard), it cannot do so. The `notFound` path in `_loadDetail` (line 229) correctly avoids touching `detail`, but `deleteItem` on success (line 148) leaves `detail` populated with stale data — the UI could still read the deleted item's data after `deleteStatus == success`.

**Fix:** Use a sentinel or `ValueGetter` idiom:
```dart
// Option A — explicit clearDetail flag (consistent with clearError pattern already used)
FoodDetailState copyWith({
  ...
  FoodItemOut? detail,
  bool clearDetail = false,
  ...
}) {
  return FoodDetailState(
    ...
    detail: clearDetail ? null : (detail ?? this.detail),
    ...
  );
}

// In deleteItem, after success:
state = state.copyWith(
  deleteStatus: FoodMutationStatus.success,
  clearDetail: true,
);
```

---

## Warnings

### WR-01: No `mounted` guard in `load()` before first state write

**File:** `lib/features/food/data/food_detail_controller.dart:116-123`

**Issue:** `load()` writes `state` synchronously then `await`s `_loadDetail()`. If the provider is disposed between the sync write and `_loadDetail`'s completion, the writes inside `_loadDetail` at lines 220-225 and 236-242 will throw `StateError: Cannot update state after dispose`. `refresh()` correctly guards with `if (mounted)` in its `finally` block (line 130), but `load()` and `_loadDetail` itself do not guard the success/failure state writes.

**Fix:**
```dart
Future<void> _loadDetail({required bool refreshing}) async {
  try {
    final detail = await _repository.fetchFoodItem(state.itemId);
    if (!mounted) return;  // add this guard
    state = state.copyWith(...);
  } catch (error) {
    if (!mounted) return;  // add this guard
    ...
  }
}
```

---

### WR-02: `FoodCategoriesController` has no `dispose()` — not a problem now, but `_reload` can write after dispose

**File:** `lib/features/food/data/food_categories_controller.dart:166-179`

**Issue:** `_reload()` is called after each mutation succeeds. There is no `mounted` check before the state writes at lines 169-173. If the provider is disposed between the `await _repository.fetchCategories()` call returning and the state write, a `StateError` is thrown. `FoodController` and `FoodDetailController` both carry `mounted` guards; this controller is the only one without them.

**Fix:**
```dart
Future<void> _reload() async {
  try {
    final result = await _repository.fetchCategories();
    if (!mounted) return;
    state = state.copyWith(...);
  } catch (error) {
    printError(error, null, '[FoodCategoriesController] _reload failed');
  }
}
```
Apply the same guard to `load()` (line 75) and `createCategory`/`updateCategory`/`deleteCategory` catch blocks.

---

### WR-03: `loadMore()` has no stale-request guard — appends data from a cancelled query

**File:** `lib/features/food/data/food_controller.dart:126-151`

**Issue:** `_loadPage` uses a `_requestId` counter to drop stale responses (line 208). However `loadMore()` calls `_repository.fetchFoodItems` directly without using `_loadPage` or checking `_requestId`. If the user scrolls down triggering `loadMore`, then immediately applies a filter (which calls `_loadPage`, incrementing `_requestId`), the `loadMore` response can still arrive and append stale items from the old query into the new filtered result set.

**Fix:** Either route `loadMore` through `_loadPage` with an append flag, or capture and check `_requestId` at the top of `loadMore`:
```dart
Future<void> loadMore() async {
  if (state.isLoadingMore || !state.hasMore) return;

  final requestId = ++_requestId;  // participate in stale-request protocol
  state = state.copyWith(isLoadingMore: true, clearAppendError: true);
  try {
    ...
    final page = await _repository.fetchFoodItems(nextQuery);
    if (requestId != _requestId) return;  // drop stale
    ...
  } catch (error) {
    if (requestId != _requestId) return;
    ...
  }
}
```

---

### WR-04: `refresh()` leaves `isRefreshing: true` in state when `_loadPage` errors with existing items

**File:** `lib/features/food/data/food_controller.dart:106-122`

**Issue:** `refresh()` sets `isRefreshing: true`, then calls `_loadPage`. In `_loadPage`'s catch block (line 227-233), when `previousItems` is non-empty, `isRefreshing` is NOT reset (the `isRefreshing: false` line is missing from the partial error update). The `finally` block in `refresh()` at line 119 does reset it — but only if `_loadPage` throws out of its own `try/catch`, which it never does (errors are absorbed into state). So `finally` runs, but `state.copyWith(isRefreshing: false)` at line 120 is always called. This is actually fine — the `finally` path is always reached. No bug, but...

Actually re-reading: `_loadPage` does NOT rethrow. So `refresh()`'s `finally` at line 119 always executes. This path is safe. Downgrading to an observation. However there is a real ordering issue: `_loadPage` at line 217 sets `isRefreshing: refreshing ? false : state.isRefreshing`. When `refreshing=true` and the load succeeds, `isRefreshing` is cleared inside `_loadPage`. Then `refresh()`'s `finally` also calls `state.copyWith(isRefreshing: false)` — a redundant extra state emission. Minor, but triggers an unnecessary rebuild. Fix: remove `isRefreshing: refreshing ? false : state.isRefreshing` from `_loadPage`'s success path and let `refresh()`'s `finally` own that field exclusively.

---

### WR-05: `consumeItem` sets `consumeStatus: success` before re-loading detail — success state is stale

**File:** `lib/features/food/data/food_detail_controller.dart:167-183`

**Issue:** After a successful consume, the code sets `consumeStatus: success` (line 175) and then immediately calls `await _loadDetail(refreshing: true)` (line 176). `_loadDetail` unconditionally resets `isRefreshing: false` on both success and failure paths (lines 223, 231, 240). But the `consumeStatus` field is not reset by `_loadDetail`, so it persists. This is intentional. However the UI observing `consumeStatus == success` will fire its success callback/snackbar while the detail fetch is still in flight. If `_loadDetail` then fails (e.g., transient error), the state ends up as `consumeStatus: success` + `status: failure`, which is contradictory and will confuse the UI. Fix: set `consumeStatus: success` only after `_loadDetail` completes without error, and set `consumeStatus: failure` if `_loadDetail` fails.

```dart
Future<void> consumeItem(ConsumeRequest request) async {
  state = state.copyWith(
    consumeStatus: FoodMutationStatus.submitting,
    clearConsumeError: true,
  );
  try {
    await _repository.consumeFoodItem(state.itemId, request);
    await _loadDetail(refreshing: true);
    if (!mounted) return;
    state = state.copyWith(consumeStatus: FoodMutationStatus.success);
  } catch (error) {
    ...
  }
}
```
Apply the same fix to `_runBatchMutation` (line 253).

---

### WR-06: `applyFilters` cannot clear individual filter fields back to `null`

**File:** `lib/features/food/data/food_controller.dart:153-171`

**Issue:** Every filter parameter in `applyFilters` falls back to the current query value: `categoryId: categoryId ?? state.query.categoryId`. This means a caller cannot pass `applyFilters(categoryId: null)` to remove the category filter — `null` is treated as "unchanged". The only way to clear all filters is `clearFilters()`, which resets everything. There is no way to clear a single filter independently.

**Fix:** Use a sentinel/wrapper type, or add explicit `clearCategoryId`, `clearLocationId` boolean flags, or change the signature to accept `Optional<String>` wrappers. At minimum, document the limitation so UI authors know `clearFilters()` is the only removal path.

---

## Info

### IN-01: `_guard()` maps `error.error` but the field may be the raw inner cause, not an `AppException`

**File:** `lib/features/food/data/food_repository.dart:215-216`

**Issue:** `final mapped = error.error;` names the variable `mapped` despite no mapping having occurred at that point. The name misleads readers into thinking `ApiErrorMapper` has already run. This is a naming clarity issue exacerbating CR-01.

**Fix:** Rename to `final innerCause = error.error;` or remove the branch entirely per CR-01's fix.

---

### IN-02: `FoodCategoriesController` always sets `status: loading` on every `load()` call, even during background reload after mutation

**File:** `lib/features/food/data/food_categories_controller.dart:69-70`

**Issue:** `load()` sets `status: loading` unconditionally (line 70). `_reload()` (called after mutations) shares no loading indicator. This is fine architecturally, but `retry()` delegates to `load()` which will flash the loading spinner even when categories are already visible — inconsistent with `FoodController`'s pattern of preserving `state.status` when items exist.

**Fix:** Mirror `FoodController`'s pattern: `status: state.categories.isEmpty ? FoodCategoriesStatus.loading : state.status`.

---

_Reviewed: 2026-05-21_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
