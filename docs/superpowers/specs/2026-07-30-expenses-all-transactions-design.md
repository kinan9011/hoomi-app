# Expenses — Global All-Transactions Page (Vue Parity)

Date: 2026-07-30
Scope: Flutter feature parity with `frontend/pages/expenses/transactions.vue`.

## Goal

Replace the placeholder at `/expenses/transactions` with a real, fully filterable
all-transactions page that matches the Vue web implementation. The same screen
also backs `/expenses/wallets/:id/transactions` (wallet id becomes a fixed
`accountId` filter).

Filter, search, sort, paginate, select, batch-delete, switch between list and
calendar, and export — all from one screen, with the same data shape as the Vue
page.

## Non-Goals

- New generic `FilterListPage<T, Q>` framework (existing per-feature patterns stay).
- Per-account currency conversion.
- Sort fields beyond `date`, `amount`, `type`.
- Offline editing / sync queue.
- Notification badges on filters.
- Translations beyond existing ARB coverage (English + Arabic); German is
  improved where strings currently fall back.

## Architecture

```
lib/features/expenses/
  models/
    expenses_models.dart                # add TransactionListOut, TransactionQuery,
                                        #     TransactionSort, TagFilterMode,
                                        #     TransactionView
  data/
    expenses_repository.dart            # fetchTransactions(Map) -> fetchTransactions(TransactionQuery)
    cached_expenses_repository.dart     # cache key = canonical query JSON (skip page)
    transaction_list_controller.dart    # StateNotifier family<TransactionQuery>
                                        #     + TransactionListState (sealed)
    transactions_query_controller.dart  # owns active query + view mode
    transaction_calendar_controller.dart # owns month/year + days map
    transaction_export_controller.dart  # wraps ExportDialog
  ui/
    expenses_transactions_all_screen.dart   # responsive, shared by both routes
    expenses_transactions_filter_sheet.dart # mobile bottom sheet
    widgets/
      transaction_filter_bar.dart       # inline toolbar
      transaction_totals_card.dart      # selected / filtered net / view-mode cards
      transaction_list_row.dart         # mobile row
      transaction_table.dart            # desktop/tablet table
      transaction_calendar_view.dart    # month grid
      transaction_calendar_day.dart     # single-day cell
      transaction_tag_picker.dart       # chips + mode dropdown
      transaction_pagination.dart       # page size + prev/next + range
      transaction_selection_bar.dart    # sticky bar above list when selection > 0
      export_dialog.dart                # Material port of Vue ExportDialog
```

Routes:
- `/expenses/transactions` (premium, drawer-visible) → `ExpensesTransactionsAllScreen()`.
- `/expenses/wallets/:id/transactions` → `ExpensesTransactionsAllScreen(initialAccountId: :id)`.
- Both share screen, controller, and providers. Wallet id is forwarded as a
  fixed `accountId` filter; clearing it (only possible from the global route)
  returns to all-accounts view.

The existing `ExpensesTransactionFormScreen` and `ExpensesTransactionDetailScreen`
are reused. The screen listens for save events and refreshes.

## Data + Query Model

```dart
enum TransactionSort { date, amount, type }
enum TransactionSortDir { asc, desc }
enum TagFilterMode { anyOf, allOf, excludeAny, excludeAll }
enum TransactionView { list, calendar }

const kTransactionPageSizeOptions = [10, 25, 50, 100];
const kTransactionDefaultPageSize = 25;

class TransactionQuery {
  final int page;
  final int pageSize;
  final String? accountId;
  final String? categoryId;
  final TransactionType? type;
  final DateTime? startTime;     // inclusive (00:00 local)
  final DateTime? endTime;       // exclusive (next day 00:00 local)
  final String? keyword;
  final List<String> tagIds;
  final TagFilterMode tagFilterMode;
  final TransactionSort sort;
  final TransactionSortDir sortDir;

  Map<String, dynamic> toApiJson() => <String, dynamic>{
        if (accountId != null) 'accountId': accountId,
        if (categoryId != null) 'categoryId': categoryId,
        if (type != null) 'type': type!.name,
        if (startTime != null)
          'startTime': startTime!.millisecondsSinceEpoch.toString(),
        if (endTime != null)
          'endTime': endTime!.millisecondsSinceEpoch.toString(),
        if (keyword != null && keyword!.isNotEmpty) 'keyword': keyword,
        if (tagIds.isNotEmpty) 'tagIds': tagIds,
        if (tagIds.isNotEmpty) 'tagFilterMode': tagFilterMode.name,
        if (sort != TransactionSort.date) 'sort': sort.name,
        'sortDir': sortDir.name,
        'page': page,
        'pageSize': pageSize,
      };
}

class TransactionListOut {
  final List<TransactionOut> transactions;
  final int totalCount;
  final int totalIncome;
  final int totalExpense;
  final int totalNet;
  final int page;
  final int pageSize;

  factory TransactionListOut.fromJson(Map<String, dynamic> json) { ... }
}
```

### Repository

`ExpensesRepository.fetchTransactions(TransactionQuery)` returns
`TransactionListOut` and forwards the JSON above. The endpoint stays
`GET /api/v1/expenses/transactions`.

`CachedExpensesRepository` keys by canonicalized JSON minus `page`. The cancel-
token hash is removed from the key (existing drift; see `cached_expenses_repository.dart:248-250`).

### Existing endpoints reused (no API changes)

- `fetchTransactionCalendar(year, month)` — month grid.
- `deleteTransaction(id)`, `deleteTransactionsBatch(ids)`.
- `exportTransactionsCsv(query)` — wires into `ExportDialog`.

## State

```dart
sealed class TransactionListState {}
class TransactionListInitial extends TransactionListState {}
class TransactionListLoading extends TransactionListState {
  final TransactionQuery activeQuery;
}
class TransactionListReady extends TransactionListState {
  final TransactionQuery activeQuery;
  final TransactionListOut data;
  final Set<String> selectedIds; // page-scoped
}
class TransactionListError extends TransactionListState {
  final TransactionQuery activeQuery;
  final String message;
  final TransactionListOut? staleData;
}
```

`TransactionListController` (family by `initialAccountId?`):
- `setQuery(next)` — resets page to 1 unless key is `page`. Debounces
  `keyword` by 300 ms and the rest by 120 ms (Vue parity).
- `refresh()`, `nextPage()`, `prevPage()`.
- `toggleSelection(id)`, `toggleSelectAll()`, `clearSelection()`.
- `deleteOne(id)`, `deleteSelected()`.
- Request sequencing: monotonically increasing `requestId`; older responses
  discarded (matches Vue `fetchRequestId`).

`TransactionsQueryController` (family by `initialAccountId?`):
- Owns active `TransactionQuery` + `TransactionView`.
- Pushes changes into `TransactionListController`.
- Selection cleared whenever the query changes.

`TransactionCalendarController`:
- `{int year, int month, Map<DateTime, List<TransactionOut>> days, bool loading}`.
- `loadMonth(year, month)` calls repository, updates state.

## UI + Responsive Layout

Breakpoints: `<600dp` mobile, `≥600dp && <1024dp` tablet (compact table),
`≥1024dp` desktop (spacious table).

### Mobile (list view)

- AppBar: title + `Add`, `Export`, segmented `View mode` (list / calendar).
- Sliver header pinned: active-filter chip with count + `Reset` ghost icon when
  `hasActiveFilters`.
- `TransactionFilterBar` collapses to a single `Filters` button opening
  `TransactionsFilterSheet` (Material bottom sheet, mirrors Vue toolbar).
- Sliver list grouped by formatted day (`Today`, `Yesterday`,
  `DateFormat.yMMMd()`), sticky day headers, `TransactionListRow` items.
- `TransactionListRow`: leading avatar (type-colored icon), title = merchant
  (or category/account fallback), subtitle = comment + time, trailing amount
  with currency badge (account currency uppercased).
- Pull-to-refresh, FAB `+`, floating selection bar when `selectedIds.isNotEmpty`.
- Pagination footer: page size dropdown + visible range + Prev/Next.

### Mobile (calendar view)

- Month header with `<` `>` arrows + month/year title; summary row with
  filtered net + income/expense counts.
- 7-column grid; each `TransactionCalendarDay` shows day number + count badge +
  income/expense dots.
- Tap a day → switch to list view with `startTime = day 00:00`,
  `endTime = next day 00:00` (matches Vue `onDayClick`).
- `calendarLoading` overlay during month fetch.

### Tablet / Desktop (≥1024dp)

- Two-column layout: filter sidebar (always-expanded toolbar) + main column.
- Main column order: 3 summary cards (Selected count, Filtered net + income/
  expense split, View mode toggle) → either `TransactionTable` or
  `TransactionCalendarView`.
- `TransactionTable` columns: checkbox, date, type chip, comment + merchant +
  reference + status dot, category chip, account name, tags (chips + `+N more`),
  amount + currency, row actions (edit/delete).
- Selection bar sticky inside the table.
- Pagination footer below the table (same controls as mobile).

### Filter sheet (`TransactionsFilterSheet`)

Sections in the same order as the Vue toolbar: search, account, category, type,
dates, tags + mode, sort + dir, page size. Reset and Apply buttons. Apply only
commits state — controls already reflect state changes through Riverpod,
matching Vue's `scheduleFetchTransactions` flow.

Invalid date range (start > end) shows an inline error and the date filter is
not applied until fixed.

### Empty state

Heading + body + Reset filters (when `hasActiveFilters`) + Add transaction
(always present). Matches Vue.

### Currency display

`accountCurrency(accountId).toUpperCase()` rendered next to amount on each row,
mirroring Vue row layout.

### Accessibility + i18n

- All strings go through ARB (`expenses.v2.transactions.*`,
  `expenses.v2.common.*`).
- Search input: `Semantics(label: 'Search transactions')`.
- Filter sheet: `Semantics(header: true)`.
- Date pickers localized via `intl` date_format preference hook.
- German / Arabic localizations filled in where currently missing (Add
  transaction, list view, calendar view, etc.).

## Analytics

Standard events (`AnalyticsService`):
- `screen_view` (auto) — `expenses_transactions_all`.
- `filter_changed` — `{key, hasValue}`.
- `view_mode_toggled` — `{mode}`.
- `bulk_delete` — `{count}`.
- `export_opened`.

## Testing + Verification

### Unit tests

- `TransactionQuery.toApiJson` — encodes only non-default fields; date
  conversions (inclusive start, exclusive end); tag mode emitted only when tags
  present; sort defaults omitted; `sortDir` always emitted.
- `TransactionListOut.fromJson` — totals + page + transactions round-trip;
  missing fields default to 0 / empty.
- `TransactionListController` — request sequencing discards older responses;
  debounced keyword updates; `setQuery` resets page unless key is `page`;
  `refresh` reloads current query; `nextPage` / `prevPage` honor bounds;
  selection cleared on filter change; `deleteSelected` and `deleteOne` call
  repository and refresh.
- `TransactionsQueryController` — partial updates, page reset semantics.
- `TransactionCalendarController` — month change fetches `/calendar`,
  populates `days`, clears loading, errors surface.

### Repository tests

- `ExpensesRepository.fetchTransactions(query)` — forwards all params;
  parses totals + page.
- `CachedExpensesRepository.fetchTransactions(query)` — second identical
  request is a hit; `page` does not split cache buckets; cancel-token hash no
  longer affects key.
- `fetchTransactionCalendar`, `deleteTransaction`, `deleteTransactionsBatch`,
  `exportTransactionsCsv` covered where currently missing.

### Widget tests

- `ExpensesTransactionsAllScreen`:
  - Renders summary cards with totals from controller state.
  - Mobile: sticky day groups and rows for populated state.
  - Desktop: `TransactionTable` with columns and currency badge.
  - Tap row → opens detail route.
  - Row overflow menu → delete dialog → confirm → calls `deleteTransaction`
    and refreshes.
  - FAB opens create form.
- `TransactionsFilterSheet`:
  - Account picker disabled while reference data is loading.
  - Changing account / category / type / keyword / dates / tags triggers
    debounced refresh.
  - Invalid date range shows inline error and does not apply.
  - Reset clears filters and reloads.
- `TransactionTagPicker`:
  - Chip selection, mode dropdown disabled when no tags selected, mode change
    emits new mode.
- `TransactionTable`:
  - Checkbox states (unchecked / checked / mixed), row hover reveals actions.
- `TransactionCalendarView`:
  - Day tap pushes start / end filters and switches view to list.

### Integration / route tests

- `/expenses/transactions` reaches the new screen; drawer + premium gate
  preserved.
- `/expenses/wallets/:id/transactions` pins `accountId`; removing the pin
  reverts to all-accounts when opened from the global route.
- `onSaved` from create / edit / detail screens refreshes the list.

### TDD ordering (enforced)

1. Models (`TransactionQuery`, `TransactionListOut`, enums).
2. Repository signature change + cache key fix (RED → GREEN).
3. Controllers (`TransactionListController`, `TransactionsQueryController`,
   `TransactionCalendarController`).
4. Toolbar, sheet, tag picker, table, calendar widgets.
5. Screen wiring + route swap + integration tests.

### Verification before completion

- `dart fix --apply` clean.
- `dart analyze` 0 errors.
- `flutter test test/features/expenses` all pass.
- `flutter test test/routing/route_generator_test.dart` passes.
- `flutter build apk --debug` succeeds.
- Manual smoke: open `/expenses/transactions`, filter by account + type + date
  range + tag, paginate, select + batch delete, switch to calendar, tap day,
  edit, export — all match Vue behavior.

## Risks

- Backend `tagFilterMode` enum names must match (`anyOf` / `allOf` /
  `excludeAny` / `excludeAll`); if backend uses kebab-case, add a mapping in
  `toApiJson`.
- Wallet route currently constructs `ExpensesTransactionListScreen` directly;
  switching the route factory must keep the back-button behavior intact.
- Premium gate is applied at the route shell — the new screen must not bypass
  the gate.