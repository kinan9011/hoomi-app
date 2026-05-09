---
phase: 5
plan: 05-03-add-items-controller
type: execute
wave: 3
depends_on:
  - 05-02-add-items-repository
files_modified:
  - lib/features/items/data/items_controller.dart
  - test/features/items/items_controller_test.dart
autonomous: true
requirements:
  - ITEM-03
  - ITEM-05
must_haves:
  truths:
    - "ITEM-03: Items controller manages list state, search query, active filters, sort order, and pagination."
    - "D-05: Search is debounced before backend reload."
    - "D-10: Pagination is explicit load-more, not infinite scroll."
    - "D-11: Default page size is 25 items."
    - "D-12: Search, filter, and sort changes reset results to page 1."
    - "D-13: Append failure preserves existing items and exposes retry state."
    - "D-16: Selection mode starts from long-press and taps toggle selected cards."
    - "D-19: Successful bulk edit exits selection mode, clears selected IDs, and refreshes current query."
  artifacts:
    - path: "lib/features/items/data/items_controller.dart"
      provides: "Riverpod controller and ItemsState"
    - path: "test/features/items/items_controller_test.dart"
      provides: "State transition tests"
  key_links:
    - from: "lib/features/items/data/items_controller.dart"
      to: "ItemsRepository.fetchItems"
      via: "load, refresh, applyQuery, loadMore"
      pattern: "fetchItems"
    - from: "lib/features/items/data/items_controller.dart"
      to: "ItemsRepository.bulkEdit"
      via: "applyBulkEdit"
      pattern: "bulkEdit"
---

<objective>
Add the Riverpod controller and state machine for item query loading, debounced search, filter/sort/page reset, explicit load-more pagination, refresh, selection mode, and bulk edit lifecycle.
</objective>

<requirements_addressed>
ITEM-03, ITEM-05
</requirements_addressed>

<threat_model>
<assets>
- current query state
- loaded item list
- selected item IDs
- bulk edit response state
</assets>
<threats>
- T-05-06: MEDIUM integrity risk if stale query responses overwrite newer query results.
- T-05-07: MEDIUM availability risk if append failures clear already loaded items.
- T-05-08: MEDIUM tampering risk if unsupported bulk field names are submitted.
</threats>
<mitigations>
- Reset page and clear append error on every query-changing action.
- Preserve `items` when `loadMore` fails and store error in `appendError`.
- Validate bulk `set_field` to `quantity:value` before repository submission.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute" tdd="true">
<title>Create query, pagination, and refresh state</title>
<files>lib/features/items/data/items_controller.dart, test/features/items/items_controller_test.dart</files>
<read_first>
- `lib/features/dashboard/data/dashboard_controller.dart`
- `test/features/dashboard/dashboard_controller_test.dart`
- `lib/features/items/data/items_repository.dart`
- `lib/features/items/models/item_models.dart`
- `.planning/phases/05-items-list-and-search/05-CONTEXT.md`
</read_first>
<behavior>
- Initial `load()` fetches page 1 with page size 25.
- `updateSearchDebounced("lamp")` waits before calling repository with `q=lamp`.
- Applying filters or sort resets `page=1`, replaces items, clears `appendError`, and reloads.
- `ItemsSort.valueHigh` and `ItemsSort.valueLow` sort the loaded result set by item value in the controller because the backend does not expose value `orderBy`.
- `loadMore()` requests next page and appends items.
- `loadMore()` failure keeps existing items and sets `appendError`.
- `refresh()` reloads page 1 using current query.
</behavior>
<action>
Create `lib/features/items/data/items_controller.dart`.

Define:
- `ItemsStatus { initial, loading, loaded, empty, failure }`.
- `BulkEditStatus { idle, submitting, success, partialSuccess, failure }`.
- `ItemsState` with `ItemsQuery query`, `List<ItemSummary> items`, `int total`, `ItemsStatus status`, `bool isRefreshing`, `bool isLoadingMore`, `Object? error`, `Object? appendError`, `Set<String> selectedItemIds`, `BulkEditStatus bulkEditStatus`, `BulkEditResult? lastBulkEditResult`, and `Object? bulkEditError`.
- Getters `hasActiveQuery`, `hasMore`, `isSelectionMode`, and `shownCount`.
- `itemsControllerProvider = StateNotifierProvider<ItemsController, ItemsState>`.

Implement controller methods:
- `load()`
- `refresh()`
- `retry()`
- `loadMore()`
- `retryLoadMore()`
- `updateSearch(String value)` with debounce using `Timer`.
- `applyFilters({List<String>? locationIds, List<String>? tagIds, bool? includeArchived, PhotoFilter? photoFilter, int? pageSize})`
- `applySort(ItemsSort sort)`
- `clearFilters()`

Per D-05, D-10, D-11, D-12, D-13, and D-14, query-changing methods must reset to page 1, default page size must be 25, and append failure must not clear `items`. Per D-09, `ItemsSort.valueHigh` and `ItemsSort.valueLow` must remain visible product sort options; implement them as controller-side sorting by `insuranceValue ?? purchasePrice ?? 0` after each page load because the backend currently supports only `createdAt`, `updatedAt`, `assetId`, and default name ordering.
</action>
<verify>
<automated>flutter test test/features/items/items_controller_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "StateNotifierProvider<ItemsController, ItemsState>" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "Timer" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "appendError" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "loadMore" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "valueHigh" lib/features/items/data/items_controller.dart` exits 0.
- `flutter test test/features/items/items_controller_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute" tdd="true">
<title>Add selection and bulk edit state transitions</title>
<files>lib/features/items/data/items_controller.dart, test/features/items/items_controller_test.dart</files>
<read_first>
- `lib/features/items/data/items_controller.dart`
- `lib/features/items/data/items_repository.dart`
- `lib/features/items/models/item_models.dart`
- `.planning/phases/05-items-list-and-search/05-CONTEXT.md`
- `.planning/phases/05-items-list-and-search/05-RESEARCH.md`
</read_first>
<behavior>
- `enterSelection(itemId)` selects the item and enters selection mode.
- `toggleSelection(itemId)` toggles selected IDs while selection mode is active.
- `clearSelection()` exits selection mode.
- Full bulk success clears selected IDs, exits selection mode, and refreshes page 1.
- Partial bulk success exposes updated count and errors.
- Total bulk failure keeps selected IDs and exposes retryable error.
</behavior>
<action>
Extend `ItemsController` with:
- `enterSelection(String itemId)`
- `toggleSelection(String itemId)`
- `clearSelection()`
- `applyBulkEdit(BulkEditAction action, String value)`

Validation rules:
- `itemIds` sent to repository come from `state.selectedItemIds`.
- `BulkEditAction.setField` accepts only `quantity:value`; reject other field names locally with an error state because backend supports only `quantity`.
- Empty selected ID set does not call repository.
- Full success is `result.errors.isEmpty`; it clears selection, sets `bulkEditStatus=success`, and calls `refresh()`.
- Partial success is `result.errors.isNotEmpty && result.updated > 0`; it sets `bulkEditStatus=partialSuccess`, clears selection only after preserving `lastBulkEditResult`, and calls `refresh()`.
- Total failure sets `bulkEditStatus=failure` and keeps selected IDs.

Per D-15 through D-19, do not add bulk delete, export, share, detail, create, or attachment actions.
</action>
<verify>
<automated>flutter test test/features/items/items_controller_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "enterSelection" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "toggleSelection" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "applyBulkEdit" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "quantity" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "partialSuccess" test/features/items/items_controller_test.dart` exits 0.
- `! grep -q "bulkDelete" lib/features/items/data/items_controller.dart` exits 0.
- `flutter test test/features/items/items_controller_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/items/items_controller_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Items query lifecycle is deterministic and tested.
- Pagination preserves old data on append failure.
- Selection and bulk edit state obey D-15 through D-19.
</success_criteria>

<output>
After completion, create `.planning/phases/05-items-list-and-search/05-03-SUMMARY.md`.
</output>
