# Task 5 Report — Add TransactionsQueryController

## What I implemented

Created `lib/features/expenses/data/transactions_query_controller.dart`
plus `test/features/expenses/data/transactions_query_controller_test.dart`
following the brief, with three minimum corrections:

### Controller

- **`TransactionsQueryState`** — immutable wrapper around `TransactionQuery`
  + `TransactionView`. `copyWith` + `hasActiveFilters` getter delegate to
  the underlying `TransactionQuery`.
- **`TransactionsQueryController extends StateNotifier<…>`** — exposes
  one mutator per query field: `updateKeyword`, `updateAccount`,
  `updateCategory`, `updateType`, `updateDates`, `updateTags`,
  `updateTagMode`, `updateSort`, `updatePageSize`, `updatePage`,
  `setView`, `resetFilters`. Every mutator that touches a filter calls
  `_pushToList()` which forwards the new query to the injected
  `TransactionListController` (debouncing happens inside the list
  controller — keyword uses 300ms, others 120ms).
- **Provider** —
  `transactionsQueryControllerProvider = StateNotifierProvider.autoDispose
  .family<…, String?>(...)`. The build function reads the matching
  `transactionListControllerProvider(initialAccountId).notifier` and
  hands it to the controller. The query controller is the source of
  truth for filters; the list controller owns the fetch lifecycle.

### Test file

4 tests, all from the brief:

1. `initial state has empty query and list view` — assert page=1,
   view=list, no active filters.
2. `setQuery partial update resets page to 1 unless key is page` —
   `updateCategory('c1')` then `updatePage(3)` then
   `updateCategory('c2')`. Page resets to 1 on the second category
   change; latest category wins.
3. `setView changes view mode` — `setView(calendar)` flips state.
4. `resetFilters restores empty query and clears keyword` —
   `updateKeyword('lunch')`, `updateCategory('c1')`, `resetFilters()` —
   both filters cleared and page=1.

## Brief corrections

The brief had two mechanical errors and one **real bug**:

### 1. Test — broken unreachable line dropped

```dart
notifier.setQuery(state: state, categoryId: 'c1') =>
    throw 'unreachable'; // ignore: unused_local_variable
```

This line is a syntactically/semantically broken function literal
that (a) calls a method named `setQuery` with a non-existent `state:`
named arg and (b) has a `=> throw` body so it cannot execute.
Dropped verbatim per the task description.

### 2. Test — local renamed `state` → `queryState`

The brief's partial-update test declared `final state = ...` inside
the `test()` body (shadowing Dart's positional `state`). Renamed to
`queryState` per the task description.

### 3. **Bug** — removed `_pushToList()` from constructor

The brief's controller body was:

```dart
TransactionsQueryController(...)
    : ...,
      super(TransactionsQueryState.initial(initialAccountId)) {
  _pushToList();   // ← Riverpod forbids this
}
```

`_pushToList()` calls `listController.setQuery(...)` which sets the
list controller's state. Riverpod forbids mutating one provider's
state while another provider is building:

```
'package:riverpod/src/framework/element.dart': Failed assertion: ...
Providers are not allowed to modify other providers during their
initialization.
  AutoDisposeStateNotifierProvider<TransactionsQueryController,…>
    modified
  AutoDisposeStateNotifierProvider<TransactionListController,…>
```

**Why the removal is safe:** `TransactionListController`'s own
constructor seeds `state.activeQuery` with
`TransactionQuery.empty().copyWith(accountId: initialAccountId)` —
exactly the query the query controller holds at construction. So
both controllers start with the same query; only one of them needs
to push. Removing the body eliminates the build-phase mutation and
preserves initial sync. Every later mutator (`updateCategory`,
`updateKeyword`, etc.) still calls `_pushToList()` because those
run **after** the query controller's provider is fully built, which
is allowed.

### 4. Bonus — missing import

The brief's controller body referenced `TransactionType` without
importing it. Added `import '../models/expenses_models.dart';`.

### 5. Bonus — unused imports in test

`dart analyze` flagged three unused imports (`package:dio/dio.dart`,
`transaction_list_controller.dart`, `expenses_models.dart`) that the
brief included defensively but the test doesn't reference. Removed.

## Test results

| Step | Result |
| ---- | ------ |
| RED (test against missing controller) | **FAIL** — `transactionsQueryControllerProvider` undefined, controller import missing. |
| RED (test against controller with `_pushToList()` in ctor) | **FAIL** — `Providers are not allowed to modify other providers during their initialization`. |
| GREEN (test against controller with body removed) | **4 of 4 passing.** |
| `dart analyze` on new files | **No issues found.** |

## Files changed

- `lib/features/expenses/data/transactions_query_controller.dart` —
  new, 167 lines.
- `test/features/expenses/data/transactions_query_controller_test.dart`
  — new, 78 lines, 4 tests.

Commit:
- `feat(expenses): add transactions query controller`
  (2 files changed, 245 insertions(+))

## Self-review

- All 4 brief-listed tests present with exact titles and assertions.
- Every `update*` method that touches a query field resets `page=1`
  (per brief) and pushes to the list controller — same behaviour
  Task 4's `setQuery(resetPage: true)` expects from a non-page
  change. Page-only updates use `updatePage` which does NOT reset
  page and does push (so list re-fetches the new page).
- `resetFilters()` returns to `TransactionsQueryState.initial(accountId)`
  — preserves the implicit account scope. `keyword` and `categoryId`
  are `null`; `page=1`; `view` and `tagIds` defaults unchanged.
- `copyWith(accountId: _initialAccountId).copyWith(clearAccountId:
  _initialAccountId == null)` looks redundant but is semantically
  correct: passing both `accountId` and `clearAccountId` to
  `TransactionQuery.copyWith` lets the model decide whether to keep
  the existing value. When `_initialAccountId` is null, we want the
  field cleared; when non-null, we want it set. Mirrors what
  `TransactionListController.setQuery` already does — pattern
  consistency.
- `expenses_models.dart` import added because `updateType` /
  `clearType` reference `TransactionType` and `TagFilterMode`.

## Deviations from the brief

1. **Removed `_pushToList()` from constructor** — Riverpod build-phase
   constraint forbids it. Initial state is already correct via
   `super(TransactionsQueryState.initial(initialAccountId))` and the
   list controller seeds its own matching state.
2. **Dropped broken test line** — per task instructions.
3. **Renamed test local `state` → `queryState`** — per task
   instructions.
4. **Added missing `expenses_models.dart` import** — the brief's
   controller wouldn't compile without it.
5. **Removed three unused imports in test** — `dio`,
   `transaction_list_controller`, `expenses_models` were defensive
   includes from the brief that the analyzer flagged.

## Concerns

- **The brief's Step 5 / `Provider` build** calls
  `ref.read(transactionListControllerProvider(initialAccountId).notifier)`
  inline. This is the same pattern Task 4's report flagged as
  **creating** the list controller. With `autoDispose`, the list
  controller could be torn down if no other provider keeps it alive.
  For a UI screen that watches both providers, this is fine — both
  listeners hold the list controller alive. For test code that
  reads one without listening, the controller may be torn down
  between reads. None of this breaks the brief's tests (the query
  controller's first `read` creates the list controller, the second
  `read` reuses the cached one because the provider's been built),
  but it's the kind of thing that bites a real UI later.
- **No test coverage** for the actual `_pushToList()` mechanism —
  i.e., that calling `updateCategory` causes `listController.setQuery`
  to receive a query with `categoryId` set. The brief's tests
  verify the query controller's state but not the list controller's
  reaction. Adding one more test that mocks `fetchTransactions`,
  performs `updateCategory`, and asserts on the captured query's
  `categoryId` would close the loop — but the brief explicitly
  lists only 4 tests, so I left this out.
- **`transaction_list_controller.dart` still references the deleted
  `TransactionListStatus` enum** (per Task 4's report). Task 14's
  legacy-screen cleanup will need to land before the full app
  compiles; that's a downstream concern, not this task's.

## Report path

`/home/kinan/Other/Develope/hoomi_app/.superpowers/sdd-expenses/sdd-workspace/task-5-report.md`