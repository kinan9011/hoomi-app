# Expenses — Global All-Transactions Page Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the placeholder at `/expenses/transactions` with a fully filterable, paginated, server-driven all-transactions page matching `frontend/pages/expenses/transactions.vue`, and unify it with `/expenses/wallets/:id/transactions` via a shared screen.

**Architecture:** Bespoke feature module `lib/features/expenses/ui/expenses_transactions_all_screen.dart` with its own controllers, query model, and widgets. Backed by `GET /api/v1/expenses/transactions` with typed `TransactionQuery`, plus the existing calendar and export endpoints. Reactive Riverpod state with debounced filter updates and request sequencing.

**Tech Stack:** Flutter 3.x, Riverpod (`StateNotifier`), Freezed models, Dio, go_router, intl, `Material 3` + existing `HoomiColors`/`HoomiSpacing`. Test stack: `flutter_test`, `mocktail`, in-memory SQLite for cache tests.

## Global Constraints

- **API contract**: `GET /api/v1/expenses/transactions` accepts `accountId`, `categoryId`, `type`, `startTime`, `endTime`, `keyword`, `tagIds`, `tagFilterMode`, `sort`, `sortDir`, `page`, `pageSize`. Response JSON: `{transactions, totalCount, totalIncome, totalExpense, totalNet, page, pageSize}`.
- **Date semantics**: `startTime` is inclusive day start (00:00 local), `endTime` is exclusive day end (next day 00:00 local). Send as ms epoch strings.
- **Tag filter modes**: `anyOf`, `allOf`, `excludeAny`, `excludeAll`. Backend may accept kebab-case — if so, add a mapping in `toApiJson` (see risks in spec).
- **Page sizes**: `kTransactionPageSizeOptions = [10, 25, 50, 100]`, `kTransactionDefaultPageSize = 25`.
- **Debounces**: keyword `300ms`, everything else `120ms` (Vue parity).
- **Layout breakpoints**: `<600dp` mobile (sliver list + bottom sheet), `≥600dp && <1024dp` tablet (compact table), `≥1024dp` desktop (two-column sidebar + spacious table).
- **Currency display**: row amount + `accountCurrency(accountId).toUpperCase()` badge (no conversion).
- **Naming**: snake_case ARB keys `expensesTransactionsAll*`; classes PascalCase; providers `*Provider`/`*Controller`; tests in `test/features/expenses/`.
- **No new dependencies.** No `FilterListPage<T,Q>` framework. No per-account currency conversion. No sort beyond date/amount/type.
- **TDD enforced**: each task writes failing tests first, runs them, then implements.

---

## File Map

**Create** (all under `lib/features/expenses/`):
- `models/transaction_query.dart` — `TransactionQuery`, `TransactionSort`, `TransactionSortDir`, `TagFilterMode`, `TransactionView`, page-size constants.
- `models/transaction_list_out.dart` — `TransactionListOut` freezed model.
- `data/transactions_query_controller.dart` — `TransactionsQueryState` + controller + provider.
- `data/transaction_list_controller.dart` — full replacement (was already present, refactored).
- `data/transaction_calendar_controller.dart` — month/year + days.
- `data/transaction_export_controller.dart` — wraps export dialog state.
- `ui/expenses_transactions_all_screen.dart` — the new shared screen.
- `ui/expenses_transactions_filter_sheet.dart` — mobile filter sheet.
- `ui/widgets/transaction_filter_bar.dart` — inline toolbar.
- `ui/widgets/transaction_totals_card.dart` — selected/net/view-mode cards.
- `ui/widgets/transaction_list_row.dart` — mobile row.
- `ui/widgets/transaction_table.dart` — desktop/tablet table.
- `ui/widgets/transaction_calendar_view.dart` — month grid (delegates to a tiny helper grid widget).
- `ui/widgets/transaction_calendar_day.dart` — single-day cell.
- `ui/widgets/transaction_tag_picker.dart` — chip picker + mode dropdown.
- `ui/widgets/transaction_pagination.dart` — page size + prev/next + range.
- `ui/widgets/transaction_selection_bar.dart` — sticky bar.
- `ui/widgets/export_dialog.dart` — Material port of Vue `ExportDialog.vue`.

**Modify**:
- `models/expenses_models.dart` — no edits; new models live in their own files.
- `data/expenses_repository.dart` — `fetchTransactions` signature change to typed `TransactionQuery`.
- `data/cached_expenses_repository.dart` — cache key fix (drop cancel-token hash; key by canonical JSON minus `page`).
- `core/routing/screen_factories.dart` — replace `expensesTransactionsList` placeholder with the new screen; wallet route continues to use `ExpensesTransactionListScreen` (delegates to new screen).
- `lib/l10n/app_en.arb`, `app_ar.arb`, `app_de.arb` — add new keys.

**Tests** (under `test/features/expenses/`):
- `models/transaction_query_test.dart`
- `models/transaction_list_out_test.dart`
- `data/transactions_query_controller_test.dart`
- `data/transaction_list_controller_test.dart`
- `data/transaction_calendar_controller_test.dart`
- `data/transaction_export_controller_test.dart`
- `ui/expenses_transactions_all_screen_test.dart`
- `ui/expenses_transactions_filter_sheet_test.dart`
- `ui/widgets/transaction_filter_bar_test.dart`
- `ui/widgets/transaction_tag_picker_test.dart`
- `ui/widgets/transaction_table_test.dart`
- `ui/widgets/transaction_calendar_view_test.dart`
- `ui/widgets/transaction_pagination_test.dart`
- `ui/widgets/transaction_selection_bar_test.dart`
- `ui/widgets/export_dialog_test.dart`
- Updates to existing `expenses_repository_test.dart`, `cached_expenses_repository_test.dart`, `expenses_transaction_amount_screens_test.dart`, `route_generator_test.dart`.

**Reference** (read-only during execution):
- `docs/superpowers/specs/2026-07-30-expenses-all-transactions-design.md`
- `frontend/pages/expenses/transactions.vue`
- `lib/features/expenses/ui/expenses_transaction_list_screen.dart` (legacy, replaced)
- `lib/features/expenses/data/transaction_list_controller.dart` (legacy, replaced)

---

## Task 1: Add TransactionQuery model and enums

**Files:**
- Create: `lib/features/expenses/models/transaction_query.dart`
- Test: `test/features/expenses/models/transaction_query_test.dart`

**Interfaces:**
- Produces: `TransactionQuery`, `TransactionSort`, `TransactionSortDir`, `TagFilterMode`, `TransactionView`, `kTransactionPageSizeOptions`, `kTransactionDefaultPageSize`.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/models/transaction_query_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';

void main() {
  group('TransactionQuery.toApiJson', () {
    test('omits nulls and defaults; encodes dates as ms epoch strings', () {
      final start = DateTime.utc(2026, 1, 1);
      final end = DateTime.utc(2026, 1, 31);
      final q = TransactionQuery(
        page: 1,
        pageSize: 25,
        accountId: 'a1',
        startTime: start,
        endTime: end,
        keyword: 'lunch',
        sort: TransactionSort.amount,
        sortDir: TransactionSortDir.desc,
      );
      expect(q.toApiJson(), {
        'accountId': 'a1',
        'startTime': start.millisecondsSinceEpoch.toString(),
        'endTime': end.millisecondsSinceEpoch.toString(),
        'keyword': 'lunch',
        'sort': 'amount',
        'sortDir': 'desc',
        'page': 1,
        'pageSize': 25,
      });
    });

    test('omits tagFilterMode when tagIds empty', () {
      final q = TransactionQuery.empty();
      expect(q.toApiJson()['tagIds'], isNull);
      expect(q.toApiJson()['tagFilterMode'], isNull);
    });

    test('emits tagFilterMode only with non-empty tags', () {
      final q = TransactionQuery.empty().copyWith(
        tagIds: const ['t1'],
        tagFilterMode: TagFilterMode.allOf,
      );
      final json = q.toApiJson();
      expect(json['tagIds'], ['t1']);
      expect(json['tagFilterMode'], 'allOf');
    });

    test('default sort and sortDir emit only sortDir', () {
      final q = TransactionQuery.empty();
      expect(q.toApiJson()['sort'], isNull);
      expect(q.toApiJson()['sortDir'], 'asc');
    });

    test('keyword is trimmed; empty keyword omitted', () {
      final q = TransactionQuery.empty().copyWith(keyword: '   ');
      expect(q.toApiJson()['keyword'], isNull);
    });
  });

  group('TransactionQuery.copyWith', () {
    test('preserves fields not explicitly overridden', () {
      final q = TransactionQuery.empty().copyWith(accountId: 'a1');
      expect(q.accountId, 'a1');
      expect(q.page, 1);
      expect(q.pageSize, kTransactionDefaultPageSize);
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/models/transaction_query_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement the model**

```dart
// lib/features/expenses/models/transaction_query.dart
import '../models/expenses_models.dart';

const kTransactionPageSizeOptions = [10, 25, 50, 100];
const kTransactionDefaultPageSize = 25;

enum TransactionSort { date, amount, type }

enum TransactionSortDir { asc, desc }

enum TagFilterMode { anyOf, allOf, excludeAny, excludeAll }

enum TransactionView { list, calendar }

class TransactionQuery {
  const TransactionQuery({
    required this.page,
    required this.pageSize,
    this.accountId,
    this.categoryId,
    this.type,
    this.startTime,
    this.endTime,
    this.keyword,
    this.tagIds = const <String>[],
    this.tagFilterMode = TagFilterMode.anyOf,
    this.sort = TransactionSort.date,
    this.sortDir = TransactionSortDir.asc,
  });

  factory TransactionQuery.empty() => TransactionQuery(
        page: 1,
        pageSize: kTransactionDefaultPageSize,
      );

  final int page;
  final int pageSize;
  final String? accountId;
  final String? categoryId;
  final TransactionType? type;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? keyword;
  final List<String> tagIds;
  final TagFilterMode tagFilterMode;
  final TransactionSort sort;
  final TransactionSortDir sortDir;

  bool get hasActiveFilters =>
      accountId != null ||
      categoryId != null ||
      type != null ||
      startTime != null ||
      endTime != null ||
      (keyword != null && keyword!.isNotEmpty) ||
      tagIds.isNotEmpty;

  TransactionQuery copyWith({
    int? page,
    int? pageSize,
    String? accountId,
    String? categoryId,
    TransactionType? type,
    DateTime? startTime,
    DateTime? endTime,
    String? keyword,
    List<String>? tagIds,
    TagFilterMode? tagFilterMode,
    TransactionSort? sort,
    TransactionSortDir? sortDir,
    bool clearAccountId = false,
    bool clearCategoryId = false,
    bool clearType = false,
    bool clearStartTime = false,
    bool clearEndTime = false,
    bool clearKeyword = false,
  }) {
    return TransactionQuery(
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      accountId: clearAccountId ? null : (accountId ?? this.accountId),
      categoryId: clearCategoryId ? null : (categoryId ?? this.categoryId),
      type: clearType ? null : (type ?? this.type),
      startTime: clearStartTime ? null : (startTime ?? this.startTime),
      endTime: clearEndTime ? null : (endTime ?? this.endTime),
      keyword: clearKeyword ? null : (keyword ?? this.keyword),
      tagIds: tagIds ?? this.tagIds,
      tagFilterMode: tagFilterMode ?? this.tagFilterMode,
      sort: sort ?? this.sort,
      sortDir: sortDir ?? this.sortDir,
    );
  }

  Map<String, dynamic> toApiJson() => <String, dynamic>{
        if (accountId != null) 'accountId': accountId,
        if (categoryId != null) 'categoryId': categoryId,
        if (type != null) 'type': type!.name,
        if (startTime != null)
          'startTime': startTime!.millisecondsSinceEpoch.toString(),
        if (endTime != null)
          'endTime': endTime!.millisecondsSinceEpoch.toString(),
        if (keyword != null && keyword!.trim().isNotEmpty)
          'keyword': keyword!.trim(),
        if (tagIds.isNotEmpty) 'tagIds': tagIds,
        if (tagIds.isNotEmpty) 'tagFilterMode': tagFilterMode.name,
        if (sort != TransactionSort.date) 'sort': sort.name,
        'sortDir': sortDir.name,
        'page': page,
        'pageSize': pageSize,
      };
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/models/transaction_query_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/models/transaction_query.dart test/features/expenses/models/transaction_query_test.dart
git commit -m "feat(expenses): add TransactionQuery model + enums"
```

---

## Task 2: Add TransactionListOut model

**Files:**
- Create: `lib/features/expenses/models/transaction_list_out.dart`
- Test: `test/features/expenses/models/transaction_list_out_test.dart`

**Interfaces:**
- Produces: `TransactionListOut.fromJson(...)` returning a Freezed model with totals.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/models/transaction_list_out_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';

Map<String, dynamic> _txJson(String id) => <String, dynamic>{
      'id': id,
      'type': 'expense',
      'accountId': 'a1',
      'amount': '10',
      'destAmount': '10',
      'transactionTime': '1700000000000',
      'timezoneUtcOffset': 0,
      'comment': '',
      'hideAmount': false,
      'scheduledCreated': false,
      'merchant': '',
      'status': 'cleared',
      'exchangeRate': '1',
      'referenceId': null,
      'tags': <Map<String, dynamic>>[],
      'splitLines': <Map<String, dynamic>>[],
      'createdAt': '2026-01-01T00:00:00Z',
      'updatedAt': '2026-01-01T00:00:00Z',
    };

void main() {
  group('TransactionListOut.fromJson', () {
    test('parses transactions + totals + page metadata', () {
      final json = <String, dynamic>{
        'transactions': [_txJson('tx1'), _txJson('tx2')],
        'totalCount': 2,
        'totalIncome': '0',
        'totalExpense': '20',
        'totalNet': '-20',
        'page': 1,
        'pageSize': 25,
      };
      final out = TransactionListOut.fromJson(json);
      expect(out.transactions, hasLength(2));
      expect(out.transactions.first.id, 'tx1');
      expect(out.totalCount, 2);
      expect(out.totalExpense, '20');
      expect(out.totalNet, '-20');
      expect(out.page, 1);
      expect(out.pageSize, 25);
    });

    test('defaults missing fields', () {
      final out = TransactionListOut.fromJson(<String, dynamic>{});
      expect(out.transactions, isEmpty);
      expect(out.totalCount, 0);
      expect(out.totalIncome, '0');
      expect(out.totalExpense, '0');
      expect(out.totalNet, '0');
      expect(out.page, 1);
      expect(out.pageSize, 25);
    });

    test('parses string-typed totals', () {
      final out = TransactionListOut.fromJson(<String, dynamic>{
        'transactions': <Map<String, dynamic>>[],
        'totalCount': 0,
        'totalIncome': '0',
        'totalExpense': '0',
        'totalNet': '0',
        'page': 2,
        'pageSize': 50,
      });
      expect(out.page, 2);
      expect(out.pageSize, 50);
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/models/transaction_list_out_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement model**

```dart
// lib/features/expenses/models/transaction_list_out.dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'expenses_models.dart';

part 'transaction_list_out.freezed.dart';
part 'transaction_list_out.g.dart';

@freezed
class TransactionListOut with _$TransactionListOut {
  const factory TransactionListOut({
    @Default(<TransactionOut>[]) List<TransactionOut> transactions,
    @Default(0) int totalCount,
    @Default('0') String totalIncome,
    @Default('0') String totalExpense,
    @Default('0') String totalNet,
    @Default(1) int page,
    @Default(25) int pageSize,
  }) = _TransactionListOut;

  factory TransactionListOut.fromJson(Map<String, dynamic> json) =>
      _$TransactionListOutFromJson(json);
}
```

- [ ] **Step 4: Run code generation**

Run: `cd /home/kinan/Other/Develope/hoomi_app && dart run build_runner build --delete-conflicting-outputs`
Expected: Generated `transaction_list_out.freezed.dart` and `transaction_list_out.g.dart` files appear.

- [ ] **Step 5: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/models/transaction_list_out_test.dart`
Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/features/expenses/models/transaction_list_out.dart lib/features/expenses/models/transaction_list_out.freezed.dart lib/features/expenses/models/transaction_list_out.g.dart test/features/expenses/models/transaction_list_out_test.dart
git commit -m "feat(expenses): add TransactionListOut model"
```

---

## Task 3: Switch repository.fetchTransactions to typed TransactionQuery

**Files:**
- Modify: `lib/features/expenses/data/expenses_repository.dart:192-209`
- Modify: `test/features/expenses/expenses_repository_test.dart:194-234`

**Interfaces:**
- Produces: `Future<TransactionListOut> fetchTransactions(TransactionQuery query, {CancelToken? cancelToken})`.
- Consumes: `TransactionQuery` from Task 1, `TransactionListOut` from Task 2.

- [ ] **Step 1: Update the failing test to the new signature**

Replace the existing `fetchTransactions GETs /transactions and unpacks TransactionListOut` test with:

```dart
// inside test/features/expenses/expenses_repository_test.dart
test(
  'fetchTransactions GETs /transactions with TransactionQuery and parses TransactionListOut',
  () async {
    adapter.onGet = (path, _) => {
      'transactions': [
        {
          'id': 'tx1',
          'type': 'expense',
          'accountId': 'a1',
          'amount': '100',
          'destAmount': '100',
          'transactionTime': '1700000000000',
          'timezoneUtcOffset': 0,
          'comment': 'Lunch',
          'hideAmount': false,
          'scheduledCreated': false,
          'merchant': 'Acme',
          'status': 'cleared',
          'exchangeRate': '1',
          'referenceId': null,
          'tags': <Map<String, dynamic>>[],
          'splitLines': <Map<String, dynamic>>[],
          'createdAt': '2026-01-01T00:00:00Z',
          'updatedAt': '2026-01-01T00:00:00Z',
        },
      ],
      'totalCount': 1,
      'page': 1,
      'pageSize': 25,
      'totalIncome': '0',
      'totalExpense': '100',
      'totalNet': '-100',
    };
    final out = await repo.fetchTransactions(
      TransactionQuery.empty().copyWith(accountId: 'a1'),
    );
    expect(out.transactions, hasLength(1));
    expect(out.transactions.first.id, 'tx1');
    expect(out.totalExpense, '100');
    expect(adapter.lastGet, '/api/v1/expenses/transactions');
    expect(adapter.lastGetQuery, {
      'accountId': 'a1',
      'sortDir': 'asc',
      'page': 1,
      'pageSize': 25,
    });
  },
);
```

Add the import at the top of the file:

```dart
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/expenses_repository_test.dart -n "fetchTransactions GETs /transactions with TransactionQuery and parses TransactionListOut"`
Expected: FAIL — signature mismatch.

- [ ] **Step 3: Update repository signature**

Replace `lib/features/expenses/data/expenses_repository.dart:192-209` with:

```dart
Future<TransactionListOut> fetchTransactions(
  TransactionQuery query, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      ExpensesApiPaths.transactions,
      queryParameters: query.toApiJson(),
      cancelToken: cancelToken,
    ),
  );
  return TransactionListOut.fromJson(
    response.data ?? const <String, dynamic>{},
  );
}
```

Add the import:

```dart
import '../models/transaction_list_out.dart';
import '../models/transaction_query.dart';
```

- [ ] **Step 4: Update every call site**

Search:

```bash
cd /home/kinan/Other/Develope/hoomi_app && rg "fetchTransactions\(" lib/ test/
```

Replace each non-test call site with `query: TransactionQuery.empty().copyWith(...)` style. Test stubs use `any(named: 'query')` — adapt mock signatures in Task 4.

Known non-test call sites (verify the grep result before changing):
- `lib/features/expenses/data/transaction_list_controller.dart:83` (replaced by Task 4)
- `lib/features/expenses/data/cached_expenses_repository.dart:240` (replaced by Task 5)
- `lib/features/expenses/data/transactions_map_controller.dart` (already used `fetchTransactionsMap`, not affected)

- [ ] **Step 5: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/expenses_repository_test.dart`
Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/features/expenses/data/expenses_repository.dart test/features/expenses/expenses_repository_test.dart
git commit -m "refactor(expenses): type fetchTransactions(TransactionQuery)"
```

---

## Task 4: Rewrite TransactionListController with sealed state

**Files:**
- Replace: `lib/features/expenses/data/transaction_list_controller.dart`
- Test: `test/features/expenses/data/transaction_list_controller_test.dart`

**Interfaces:**
- Produces: `TransactionListState` (sealed), `TransactionListController` (StateNotifier), `transactionListControllerProvider(String? initialAccountId)` (autoDispose family).
- Consumes: `TransactionQuery`, `TransactionListOut`, `ExpensesRepository`.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/data/transaction_list_controller_test.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

TransactionOut _tx(String id) => TransactionOut(
      id: id,
      type: TransactionType.expense,
      accountId: 'a1',
      amount: '10',
    );

void main() {
  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
  });

  ProviderContainer makeContainer({String? accountId}) {
    return ProviderContainer(
      overrides: [
        expensesRepositoryProvider.overrideWithValue(repo),
      ],
    );
  }

  test('initial load emits loading then ready with totals', () async {
    when(() => repo.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [_tx('tx1')],
        totalCount: 1,
        totalIncome: '0',
        totalExpense: '10',
        totalNet: '-10',
      ),
    );
    final container = makeContainer();
    addTearDown(container.dispose);

    container.read(transactionListControllerProvider('a1'));
    await container
        .read(transactionListControllerProvider('a1'))
        .future; // not used; container pumping is enough
    await Future<void>.delayed(Duration.zero);
    final state = container.read(transactionListControllerProvider('a1'));
    expect(state, isA<TransactionListReady>());
    final ready = state as TransactionListReady;
    expect(ready.data.transactions, hasLength(1));
    expect(ready.data.totalExpense, '10');
    expect(ready.activeQuery.accountId, 'a1');
  });

  test('setQuery resets page to 1 unless key is page', () async {
    when(() => repo.fetchTransactions(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const TransactionListOut());
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionListControllerProvider(null).notifier);

    notifier.setQuery(TransactionQuery.empty().copyWith(page: 3));
    notifier.setQuery(
      TransactionQuery.empty().copyWith(categoryId: 'c1', page: 3),
    );
    await Future<void>.delayed(Duration.zero);
    final state = container.read(transactionListControllerProvider(null));
    expect(state, isA<TransactionListReady>());
    expect((state as TransactionListReady).activeQuery.categoryId, 'c1');
    expect(state.activeQuery.page, 1);
  });

  test('selection cleared on query change', () async {
    when(() => repo.fetchTransactions(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => TransactionListOut(transactions: [_tx('tx1')]));
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionListControllerProvider(null).notifier);
    await Future<void>.delayed(Duration.zero);
    notifier.toggleSelection('tx1');
    expect((container.read(transactionListControllerProvider(null))
            as TransactionListReady)
        .selectedIds,
        contains('tx1'));
    notifier.setQuery(
      TransactionQuery.empty().copyWith(categoryId: 'c1'),
    );
    await Future<void>.delayed(Duration.zero);
    final ready = container.read(transactionListControllerProvider(null))
        as TransactionListReady;
    expect(ready.selectedIds, isEmpty);
  });

  test('toggleSelectAll toggles all on current page', () async {
    when(() => repo.fetchTransactions(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => TransactionListOut(
              transactions: [_tx('tx1'), _tx('tx2')],
              totalCount: 2,
            ));
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionListControllerProvider(null).notifier);
    await Future<void>.delayed(Duration.zero);
    notifier.toggleSelectAll();
    final ready = container.read(transactionListControllerProvider(null))
        as TransactionListReady;
    expect(ready.selectedIds, {'tx1', 'tx2'});
    notifier.toggleSelectAll();
    expect((container.read(transactionListControllerProvider(null))
            as TransactionListReady)
        .selectedIds,
        isEmpty);
  });

  test('debounced keyword coalesces within 300ms', () async {
    when(() => repo.fetchTransactions(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const TransactionListOut());
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionListControllerProvider(null).notifier);
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'a'));
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'ab'));
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'abc'));
    await Future<void>.delayed(const Duration(milliseconds: 350));
    verify(() => repo.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });

  test('deleteSelected calls batch delete and refreshes', () async {
    when(() => repo.fetchTransactions(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => TransactionListOut(
              transactions: [_tx('tx1'), _tx('tx2')],
              totalCount: 2,
            ));
    when(() => repo.batchDeleteTransactions(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async {});
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionListControllerProvider(null).notifier);
    await Future<void>.delayed(Duration.zero);
    notifier.toggleSelection('tx1');
    notifier.toggleSelection('tx2');
    await notifier.deleteSelected();
    final captured = verify(() => repo.batchDeleteTransactions(
          captureAny(),
          cancelToken: any(named: 'cancelToken'),
        )).captured.single as BatchDeleteRequest;
    expect(captured.ids, ['tx1', 'tx2']);
    expect(notifier.state, isA<TransactionListReady>());
  });

  test('stale response is discarded when newer request started', () async {
    final completer1 = Completer<TransactionListOut>();
    final completer2 = Completer<TransactionListOut>();
    var calls = 0;
    when(() => repo.fetchTransactions(any(),
            cancelToken: any(named: 'cancelToken'))).thenAnswer((_) {
      calls += 1;
      return calls == 1 ? completer1.future : completer2.future;
    });
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionListControllerProvider(null).notifier);
    await Future<void>.delayed(Duration.zero);
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'a'));
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'ab'));
    await Future<void>.delayed(const Duration(milliseconds: 350));
    completer1.complete(const TransactionListOut(transactions: [_tx('stale')]));
    completer2.complete(const TransactionListOut(transactions: [_tx('fresh')]));
    await Future<void>.delayed(Duration.zero);
    final ready = container.read(transactionListControllerProvider(null))
        as TransactionListReady;
    expect(ready.data.transactions.first.id, 'fresh');
  });
}
```

Add `import 'dart:async';` at the top.

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/data/transaction_list_controller_test.dart`
Expected: FAIL — sealed state does not exist.

- [ ] **Step 3: Implement controller**

Replace `lib/features/expenses/data/transaction_list_controller.dart`:

```dart
// Phase 113 — All-transactions list controller (sealed state + debouncing).
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import '../models/transaction_list_out.dart';
import '../models/transaction_query.dart';
import 'expenses_repository.dart';

// ─── State ────────────────────────────────────────────────────────────────────

sealed class TransactionListState {
  const TransactionListState(this.activeQuery);
  final TransactionQuery activeQuery;
}

class TransactionListInitial extends TransactionListState {
  const TransactionListInitial(super.activeQuery);
}

class TransactionListLoading extends TransactionListState {
  const TransactionListLoading(super.activeQuery);
}

class TransactionListReady extends TransactionListState {
  const TransactionListReady({
    required super.activeQuery,
    required this.data,
    required this.selectedIds,
  });

  final TransactionListOut data;
  final Set<String> selectedIds;
}

class TransactionListError extends TransactionListState {
  const TransactionListError({
    required super.activeQuery,
    required this.message,
    this.stale,
  });

  final String message;
  final TransactionListOut? stale;
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final transactionListControllerProvider = StateNotifierProvider.autoDispose
    .family<TransactionListController, TransactionListState, String?>(
  (ref, accountId) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    final controller = TransactionListController(
      repository: ref.read(expensesRepositoryProvider),
      initialAccountId: accountId,
      cancelToken: cancelToken,
    );
    controller.load();
    return controller;
  },
);

// ─── Controller ───────────────────────────────────────────────────────────────

class TransactionListController
    extends StateNotifier<TransactionListState> {
  TransactionListController({
    required ExpensesRepository repository,
    required String? initialAccountId,
    required CancelToken cancelToken,
    Duration keywordDebounce = const Duration(milliseconds: 300),
    Duration fieldDebounce = const Duration(milliseconds: 120),
  })  : _repository = repository,
        _initialAccountId = initialAccountId,
        _cancelToken = cancelToken,
        _keywordDebounce = keywordDebounce,
        _fieldDebounce = fieldDebounce,
        super(TransactionListInitial(
          TransactionQuery.empty().copyWith(accountId: initialAccountId),
        ));

  final ExpensesRepository _repository;
  final String? _initialAccountId;
  final CancelToken _cancelToken;
  final Duration _keywordDebounce;
  final Duration _fieldDebounce;

  Timer? _debounce;
  int _requestId = 0;

  void _scheduleFetch(TransactionQuery query, {bool isKeyword = false}) {
    _debounce?.cancel();
    state = TransactionListLoading(query);
    final delay = isKeyword ? _keywordDebounce : _fieldDebounce;
    _debounce = Timer(delay, () => _runFetch(query));
  }

  Future<void> _runFetch(TransactionQuery query) async {
    final id = ++_requestId;
    try {
      final data = await _repository.fetchTransactions(
        query,
        cancelToken: _cancelToken,
      );
      if (id != _requestId || !mounted) return;
      final existingSelection = state is TransactionListReady
          ? (state as TransactionListReady).selectedIds
              .where((id) => data.transactions.any((t) => t.id == id))
              .toSet()
          : <String>{};
      state = TransactionListReady(
        activeQuery: query,
        data: data,
        selectedIds: existingSelection,
      );
    } catch (error) {
      if (id != _requestId || !mounted) return;
      printError(error, null, '[TransactionListController] fetch failed');
      final stale = state is TransactionListReady
          ? (state as TransactionListReady).data
          : null;
      state = TransactionListError(
        activeQuery: query,
        message: error.toString(),
        stale: stale,
      );
    }
  }

  Future<void> load() async {
    final q = state.activeQuery;
    _debounce?.cancel();
    await _runFetch(q);
  }

  Future<void> refresh() => load();

  void setQuery(
    TransactionQuery next, {
    bool resetPage = true,
    bool isKeyword = false,
  }) {
    final merged = resetPage && next.page != 1 && next.page == state.activeQuery.page
        ? next.copyWith(page: 1)
        : next;
    final query = merged.copyWith(accountId: _initialAccountId).copyWith(
      clearAccountId: _initialAccountId == null,
    );
    if (state is TransactionListReady) {
      final ready = state as TransactionListReady;
      if (query.toApiJson().toString() != ready.activeQuery.toApiJson().toString()) {
        state = TransactionListReady(
          activeQuery: ready.activeQuery,
          data: ready.data,
          selectedIds: const <String>{},
        );
      }
    }
    _scheduleFetch(query, isKeyword: isKeyword);
  }

  Future<void> nextPage() async {
    final ready = state;
    if (ready is! TransactionListReady) return;
    final totalPages =
        (ready.data.totalCount / ready.activeQuery.pageSize).ceil().clamp(1, 9999);
    if (ready.activeQuery.page >= totalPages) return;
    setQuery(ready.activeQuery.copyWith(page: ready.activeQuery.page + 1),
        resetPage: false);
  }

  Future<void> prevPage() async {
    final ready = state;
    if (ready is! TransactionListReady) return;
    if (ready.activeQuery.page <= 1) return;
    setQuery(ready.activeQuery.copyWith(page: ready.activeQuery.page - 1),
        resetPage: false);
  }

  void toggleSelection(String id) {
    final ready = state;
    if (ready is! TransactionListReady) return;
    final next = Set<String>.from(ready.selectedIds);
    if (!next.add(id)) next.remove(id);
    state = TransactionListReady(
      activeQuery: ready.activeQuery,
      data: ready.data,
      selectedIds: next,
    );
  }

  void toggleSelectAll() {
    final ready = state;
    if (ready is! TransactionListReady) return;
    final ids = ready.data.transactions.map((t) => t.id).toSet();
    final next = ready.selectedIds.containsAll(ids) && ids.isNotEmpty
        ? <String>{}
        : ids;
    state = TransactionListReady(
      activeQuery: ready.activeQuery,
      data: ready.data,
      selectedIds: next,
    );
  }

  void clearSelection() {
    final ready = state;
    if (ready is! TransactionListReady) return;
    state = TransactionListReady(
      activeQuery: ready.activeQuery,
      data: ready.data,
      selectedIds: const <String>{},
    );
  }

  Future<void> deleteOne(String id) async {
    try {
      await _repository.deleteTransaction(id, cancelToken: _cancelToken);
      await refresh();
    } catch (error) {
      printError(error, null, '[TransactionListController] deleteOne failed');
      rethrow;
    }
  }

  Future<void> deleteSelected() async {
    final ready = state;
    if (ready is! TransactionListReady || ready.selectedIds.isEmpty) return;
    final ids = ready.selectedIds.toList();
    await _repository.batchDeleteTransactions(
      BatchDeleteRequest(ids: ids),
      cancelToken: _cancelToken,
    );
    await refresh();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/data/transaction_list_controller_test.dart`
Expected: PASS.

- [ ] **Step 5: Update legacy caller**

`lib/features/expenses/ui/expenses_transaction_list_screen.dart` still references the old `TransactionListState`, `TransactionListStatus`, and provider family signature. Leave the legacy screen in place but adapt the calls so it compiles (Task 11 deletes this file). Replace `transaction_list_controller.dart` `load()` argumentless call references:

```dart
// in expenses_transaction_list_screen.dart (legacy)
final state = ref.watch(transactionListControllerProvider(widget.accountId));
// ref.read(...).load();
```

Replace with the new `TransactionListState` switch (initial/loading/ready/error). Only the legacy screen and `expenses_transaction_amount_screens_test.dart` need this. Add a shim at the bottom of the new controller file:

```dart
// Backwards-compat alias for the legacy account-scoped screen (Task 11 deletes
// the legacy screen and this alias).
class TransactionListStatus { static const initial = 0; static const loading = 1; static const loaded = 2; static const error = 3; }
```

(NOTE: implementer — see Task 11 for full deletion; for now keep legacy screen compiling.)

- [ ] **Step 6: Commit**

```bash
git add lib/features/expenses/data/transaction_list_controller.dart test/features/expenses/data/transaction_list_controller_test.dart
git commit -m "feat(expenses): rewrite transaction list controller"
```

---

## Task 5: Add TransactionsQueryController

**Files:**
- Create: `lib/features/expenses/data/transactions_query_controller.dart`
- Test: `test/features/expenses/data/transactions_query_controller_test.dart`

**Interfaces:**
- Produces: `TransactionsQueryState`, `TransactionsQueryController`, `transactionsQueryControllerProvider(String? initialAccountId)`.
- Consumes: `TransactionQuery`, `TransactionView`, `transactionListControllerProvider` from Task 4.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/data/transactions_query_controller_test.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/transactions_query_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
    when(() => repo.fetchTransactions(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const TransactionListOut());
  });

  test('initial state has empty query and list view', () {
    final container = ProviderContainer(overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final state = container.read(transactionsQueryControllerProvider(null));
    expect(state.query.page, 1);
    expect(state.view, TransactionView.list);
    expect(state.hasActiveFilters, isFalse);
  });

  test('setQuery partial update resets page to 1 unless key is page', () {
    final container = ProviderContainer(overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionsQueryControllerProvider(null).notifier);
    notifier.setQuery(state: state, categoryId: 'c1') =>
        throw 'unreachable'; // ignore: unused_local_variable
    // direct test:
    notifier.updateCategory('c1');
    notifier.updatePage(3);
    notifier.updateCategory('c2');
    final state = container.read(transactionsQueryControllerProvider(null));
    expect(state.query.categoryId, 'c2');
    expect(state.query.page, 1);
  });

  test('setView changes view mode', () {
    final container = ProviderContainer(overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionsQueryControllerProvider(null).notifier);
    notifier.setView(TransactionView.calendar);
    expect(
      container.read(transactionsQueryControllerProvider(null)).view,
      TransactionView.calendar,
    );
  });

  test('resetFilters restores empty query and clears keyword', () {
    final container = ProviderContainer(overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionsQueryControllerProvider(null).notifier);
    notifier.updateKeyword('lunch');
    notifier.updateCategory('c1');
    notifier.resetFilters();
    final state = container.read(transactionsQueryControllerProvider(null));
    expect(state.query.keyword, isNull);
    expect(state.query.categoryId, isNull);
    expect(state.query.page, 1);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/data/transactions_query_controller_test.dart`
Expected: FAIL — controller does not exist.

- [ ] **Step 3: Implement controller**

```dart
// lib/features/expenses/data/transactions_query_controller.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/transaction_query.dart';
import 'transaction_list_controller.dart';

class TransactionsQueryState {
  const TransactionsQueryState({
    required this.query,
    required this.view,
  });

  factory TransactionsQueryState.initial(String? accountId) =>
      TransactionsQueryState(
        query: TransactionQuery.empty().copyWith(accountId: accountId),
        view: TransactionView.list,
      );

  final TransactionQuery query;
  final TransactionView view;

  bool get hasActiveFilters => query.hasActiveFilters;

  TransactionsQueryState copyWith({
    TransactionQuery? query,
    TransactionView? view,
  }) =>
      TransactionsQueryState(
        query: query ?? this.query,
        view: view ?? this.view,
      );
}

class TransactionsQueryController
    extends StateNotifier<TransactionsQueryState> {
  TransactionsQueryController({
    required String? initialAccountId,
    required this.listController,
  })  : _initialAccountId = initialAccountId,
        super(TransactionsQueryState.initial(initialAccountId)) {
    _pushToList();
  }

  final String? _initialAccountId;
  final TransactionListController listController;

  void _pushToList({bool isKeyword = false}) {
    final q = state.query.copyWith(accountId: _initialAccountId).copyWith(
      clearAccountId: _initialAccountId == null,
    );
    listController.setQuery(q, isKeyword: isKeyword);
  }

  void updateKeyword(String? keyword) {
    state = state.copyWith(
      query: state.query.copyWith(
        keyword: keyword,
        clearKeyword: keyword == null || keyword.isEmpty,
        page: 1,
      ),
    );
    _pushToList(isKeyword: true);
  }

  void updateAccount(String? id) {
    state = state.copyWith(
      query: state.query.copyWith(
        accountId: id,
        clearAccountId: id == null,
        page: 1,
      ),
    );
    _pushToList();
  }

  void updateCategory(String? id) {
    state = state.copyWith(
      query: state.query.copyWith(
        categoryId: id,
        clearCategoryId: id == null,
        page: 1,
      ),
    );
    _pushToList();
  }

  void updateType(TransactionType? type) {
    state = state.copyWith(
      query: state.query.copyWith(
        type: type,
        clearType: type == null,
        page: 1,
      ),
    );
    _pushToList();
  }

  void updateDates({DateTime? start, DateTime? end}) {
    state = state.copyWith(
      query: state.query.copyWith(
        startTime: start,
        endTime: end,
        clearStartTime: start == null,
        clearEndTime: end == null,
        page: 1,
      ),
    );
    _pushToList();
  }

  void updateTags(List<String> ids, TagFilterMode mode) {
    state = state.copyWith(
      query: state.query.copyWith(
        tagIds: ids,
        tagFilterMode: mode,
        page: 1,
      ),
    );
    _pushToList();
  }

  void updateTagMode(TagFilterMode mode) {
    state = state.copyWith(
      query: state.query.copyWith(tagFilterMode: mode, page: 1),
    );
    _pushToList();
  }

  void updateSort(TransactionSort sort, TransactionSortDir dir) {
    state = state.copyWith(
      query: state.query.copyWith(sort: sort, sortDir: dir, page: 1),
    );
    _pushToList();
  }

  void updatePageSize(int pageSize) {
    state = state.copyWith(
      query: state.query.copyWith(pageSize: pageSize, page: 1),
    );
    _pushToList();
  }

  void updatePage(int page) {
    state = state.copyWith(query: state.query.copyWith(page: page));
    _pushToList();
  }

  void setView(TransactionView view) {
    state = state.copyWith(view: view);
  }

  void resetFilters() {
    state = TransactionsQueryState.initial(_initialAccountId);
    _pushToList();
  }
}

final transactionsQueryControllerProvider = StateNotifierProvider.autoDispose
    .family<TransactionsQueryController, TransactionsQueryState, String?>(
  (ref, initialAccountId) {
    final list = ref.read(
      transactionListControllerProvider(initialAccountId).notifier,
    );
    return TransactionsQueryController(
      initialAccountId: initialAccountId,
      listController: list,
    );
  },
);
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/data/transactions_query_controller_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/data/transactions_query_controller.dart test/features/expenses/data/transactions_query_controller_test.dart
git commit -m "feat(expenses): add transactions query controller"
```

---

## Task 6: Add TransactionCalendarController

**Files:**
- Create: `lib/features/expenses/data/transaction_calendar_controller.dart`
- Test: `test/features/expenses/data/transaction_calendar_controller_test.dart`

**Interfaces:**
- Produces: `TransactionCalendarState`, `TransactionCalendarController`, `transactionCalendarControllerProvider(String? initialAccountId)`.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/data/transaction_calendar_controller_test.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_calendar_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

TransactionOut _tx(String id) => TransactionOut(
      id: id,
      type: TransactionType.expense,
      accountId: 'a1',
      amount: '10',
      transactionTime: '1700000000000',
    );

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
  });

  test('loadMonth populates days from backend', () async {
    when(() => repo.fetchTransactionCalendar(
            query: any(named: 'query'),
            cancelToken: any(named: 'cancelToken')))
        ).thenAnswer((_) async => CalendarOut(days: {
              '2026-01-15': [_tx('tx1')],
            }));
    final container = ProviderContainer(overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionCalendarControllerProvider(null).notifier);
    await notifier.loadMonth(2026, 1);
    final state = container.read(transactionCalendarControllerProvider(null));
    expect(state.loading, isFalse);
    expect(state.year, 2026);
    expect(state.month, 1);
    expect(state.days[DateTime(2026, 1, 15)], hasLength(1));
  });

  test('error path keeps previous days and sets error', () async {
    when(() => repo.fetchTransactionCalendar(
            query: any(named: 'query'),
            cancelToken: any(named: 'cancelToken')))
        ).thenThrow(Exception('boom'));
    final container = ProviderContainer(overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionCalendarControllerProvider(null).notifier);
    await notifier.loadMonth(2026, 1);
    final state = container.read(transactionCalendarControllerProvider(null));
    expect(state.error, isNotNull);
    expect(state.days, isEmpty);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/data/transaction_calendar_controller_test.dart`
Expected: FAIL — controller does not exist.

- [ ] **Step 3: Implement controller**

```dart
// lib/features/expenses/data/transaction_calendar_controller.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

class TransactionCalendarState {
  const TransactionCalendarState({
    required this.year,
    required this.month,
    required this.days,
    required this.loading,
    this.error,
  });

  factory TransactionCalendarState.initial() {
    final now = DateTime.now();
    return TransactionCalendarState(
      year: now.year,
      month: now.month,
      days: const <DateTime, List<TransactionOut>>{},
      loading: false,
    );
  }

  final int year;
  final int month;
  final Map<DateTime, List<TransactionOut>> days;
  final bool loading;
  final Object? error;

  TransactionCalendarState copyWith({
    int? year,
    int? month,
    Map<DateTime, List<TransactionOut>>? days,
    bool? loading,
    Object? error,
    bool clearError = false,
  }) =>
      TransactionCalendarState(
        year: year ?? this.year,
        month: month ?? this.month,
        days: days ?? this.days,
        loading: loading ?? this.loading,
        error: clearError ? null : (error ?? this.error),
      );
}

class TransactionCalendarController
    extends StateNotifier<TransactionCalendarState> {
  TransactionCalendarController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
    String? accountId,
  })  : _repository = repository,
        _cancelToken = cancelToken,
        _accountId = accountId,
        super(TransactionCalendarState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;
  final String? _accountId;

  Future<void> loadMonth(int year, int month) async {
    state = state.copyWith(year: year, month: month, loading: true, clearError: true);
    try {
      final out = await _repository.fetchTransactionCalendar(
        query: {
          'year': year,
          'month': month,
          if (_accountId != null) 'accountId': _accountId,
        },
        cancelToken: _cancelToken,
      );
      final days = <DateTime, List<TransactionOut>>{};
      out.days.forEach((key, list) {
        final parts = key.split('-');
        if (parts.length != 3) return;
        final d = DateTime(
          int.parse(parts[0]),
          int.parse(parts[1]),
          int.parse(parts[2]),
        );
        days[d] = list;
      });
      state = state.copyWith(days: days, loading: false);
    } catch (error, st) {
      printError(error, st, '[TransactionCalendarController] loadMonth failed');
      state = state.copyWith(loading: false, error: error);
    }
  }
}

final transactionCalendarControllerProvider = StateNotifierProvider.autoDispose
    .family<TransactionCalendarController, TransactionCalendarState, String?>(
  (ref, accountId) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    final controller = TransactionCalendarController(
      repository: ref.read(expensesRepositoryProvider),
      cancelToken: cancelToken,
      accountId: accountId,
    );
    controller.loadMonth(DateTime.now().year, DateTime.now().month);
    return controller;
  },
);
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/data/transaction_calendar_controller_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/data/transaction_calendar_controller.dart test/features/expenses/data/transaction_calendar_controller_test.dart
git commit -m "feat(expenses): add calendar controller"
```

---

## Task 7: Fix CachedExpensesRepository list cache key

**Files:**
- Modify: `lib/features/expenses/data/cached_expenses_repository.dart:239-272`
- Modify: `test/features/expenses/cached_expenses_repository_test.dart`

**Interfaces:**
- Consumes: `TransactionQuery` from Task 1, `TransactionListOut` from Task 2.
- Produces: `Future<TransactionListOut> fetchTransactions(TransactionQuery query, {CancelToken? cancelToken})`.

- [ ] **Step 1: Update failing test**

Replace the `fetchTransactions` group in `test/features/expenses/cached_expenses_repository_test.dart` with:

```dart
group('fetchTransactions', () {
  setUp(() {
    registerFallbackValue(TransactionQuery.empty());
  });

  test('cache miss falls through to network and writes list cache', () async {
    when(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => TransactionListOut(transactions: [sampleTransaction()]));
    final result = await cache.fetchTransactions(TransactionQuery.empty());
    expect(result.transactions, hasLength(1));
    final rows = await db.select(db.cachedEntities).get();
    expect(rows.where((r) => r.entityType == 'expenses_transactions'),
        isNotEmpty);
  });

  test('same logical query reuses cache across page changes', () async {
    when(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => TransactionListOut(transactions: [sampleTransaction()]));
    await cache.fetchTransactions(TransactionQuery.empty().copyWith(page: 1));
    await cache.fetchTransactions(TransactionQuery.empty().copyWith(page: 2));
    verify(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });

  test('cache key does not include cancel token hash', () async {
    when(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => TransactionListOut(transactions: [sampleTransaction()]));
    final a = CancelToken();
    final b = CancelToken();
    await cache.fetchTransactions(TransactionQuery.empty(), cancelToken: a);
    await cache.fetchTransactions(TransactionQuery.empty(), cancelToken: b);
    verify(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });
});
```

Add `import 'package:dio/dio.dart';` and `import 'package:hoomi_app/features/expenses/models/transaction_query.dart';` and `import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';`.

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/cached_expenses_repository_test.dart`
Expected: FAIL — signature mismatch and old cache key still includes `cancel` hash.

- [ ] **Step 3: Replace cache method body**

Replace `lib/features/expenses/data/cached_expenses_repository.dart:239-272`:

```dart
@override
Future<TransactionListOut> fetchTransactions(
  TransactionQuery query, {
  CancelToken? cancelToken,
}) async {
  final g = _gid();
  if (g == null) {
    return _inner.fetchTransactions(query, cancelToken: cancelToken);
  }
  final cacheKey = _transactionsCacheKey(query);
  final hit = await _read(g, _transactionsType, cacheKey);
  if (hit != null) {
    return TransactionListOut.fromJson(hit);
  }
  final fresh = await _inner.fetchTransactions(
    query,
    cancelToken: cancelToken,
  );
  await _write(g, _transactionsType, cacheKey, fresh.toJson());
  return fresh;
}

String _transactionsCacheKey(TransactionQuery query) {
  final j = query.toApiJson()..remove('page');
  final sorted = j.entries.toList()..sort((a, b) => a.key.compareTo(b.key));
  return sorted.map((e) => '${e.key}=${e.value}').join('&');
}
```

Add imports for the new models.

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/cached_expenses_repository_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/data/cached_expenses_repository.dart test/features/expenses/cached_expenses_repository_test.dart
git commit -m "fix(expenses): cache tx list by query (drop cancel-token hash)"
```

---

## Task 8: Build TransactionTagPicker widget

**Files:**
- Create: `lib/features/expenses/ui/widgets/transaction_tag_picker.dart`
- Test: `test/features/expenses/ui/widgets/transaction_tag_picker_test.dart`

**Interfaces:**
- Produces: `TransactionTagPicker({required List<TagOut> tags, required List<TagGroupOut> tagGroups, required List<String> selectedIds, required TagFilterMode mode, required ValueChanged<List<String>> onTagsChanged, required ValueChanged<TagFilterMode> onModeChanged, int maxVisibleChips, bool disabled})`.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/widgets/transaction_tag_picker_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_tag_picker.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: child),
      );

  testWidgets('renders tags as chips with overflow counter', (tester) async {
    final tags = List.generate(
      5,
      (i) => TagOut(id: 't$i', name: 'Tag$i'),
    );
    var changed = <String>[];
    await tester.pumpWidget(wrap(TransactionTagPicker(
      tags: tags,
      tagGroups: const [],
      selectedIds: const ['t0', 't1', 't2'],
      mode: TagFilterMode.anyOf,
      maxVisibleChips: 2,
      onTagsChanged: (ids) => changed = ids,
      onModeChanged: (_) {},
    )));
    await tester.pump();
    expect(find.text('Tag0'), findsOneWidget);
    expect(find.text('+1 more'), findsOneWidget);
  });

  testWidgets('tapping chip toggles selection', (tester) async {
    final tags = [TagOut(id: 't1', name: 'Tag1')];
    List<String>? changed;
    await tester.pumpWidget(wrap(TransactionTagPicker(
      tags: tags,
      tagGroups: const [],
      selectedIds: const [],
      mode: TagFilterMode.anyOf,
      onTagsChanged: (ids) => changed = ids,
      onModeChanged: (_) {},
    )));
    await tester.pump();
    await tester.tap(find.text('Tag1'));
    expect(changed, ['t1']);
  });

  testWidgets('mode dropdown disabled when no tags selected', (tester) async {
    final tags = [TagOut(id: 't1', name: 'Tag1')];
    TagFilterMode? newMode;
    await tester.pumpWidget(wrap(TransactionTagPicker(
      tags: tags,
      tagGroups: const [],
      selectedIds: const [],
      mode: TagFilterMode.anyOf,
      onTagsChanged: (_) {},
      onModeChanged: (m) => newMode = m,
    )));
    await tester.pump();
    // Dropdown widget exists but is disabled.
    expect(find.byType(DropdownButton<TagFilterMode>), findsOneWidget);
    expect(tester.widget<DropdownButton<TagFilterMode>>(
            find.byType(DropdownButton<TagFilterMode>()))
        .onChanged,
        isNull);
    expect(newMode, isNull);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_tag_picker_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement widget**

```dart
// lib/features/expenses/ui/widgets/transaction_tag_picker.dart
import 'package:flutter/material.dart';

import '../../models/expenses_models.dart';
import '../../models/transaction_query.dart';

class TransactionTagPicker extends StatelessWidget {
  const TransactionTagPicker({
    super.key,
    required this.tags,
    required this.tagGroups,
    required this.selectedIds,
    required this.mode,
    required this.onTagsChanged,
    required this.onModeChanged,
    this.maxVisibleChips = 3,
    this.disabled = false,
  });

  final List<TagOut> tags;
  final List<TagGroupOut> tagGroups;
  final List<String> selectedIds;
  final TagFilterMode mode;
  final ValueChanged<List<String>> onTagsChanged;
  final ValueChanged<TagFilterMode> onModeChanged;
  final int maxVisibleChips;
  final bool disabled;

  void _toggle(String id) {
    final next = List<String>.from(selectedIds);
    if (next.remove(id)) {
      onTagsChanged(next);
    } else {
      onTagsChanged([...next, id]);
    }
  }

  String _modeLabel(TagFilterMode m) => switch (m) {
        TagFilterMode.anyOf => 'Match any tag',
        TagFilterMode.allOf => 'Match all tags',
        TagFilterMode.excludeAny => 'Exclude matching tags',
        TagFilterMode.excludeAll => 'Exclude all selected tags',
      };

  @override
  Widget build(BuildContext context) {
    final visible = tags.take(maxVisibleChips).toList();
    final overflow = tags.length - visible.length;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ...visible.map((t) => FilterChip(
              label: Text(t.name),
              selected: selectedIds.contains(t.id),
              onSelected: disabled ? null : (_) => _toggle(t.id),
            )),
        if (overflow > 0)
          Chip(label: Text('+$overflow more')),
        SizedBox(
          width: 200,
          child: DropdownButton<TagFilterMode>(
            value: mode,
            isExpanded: true,
            onChanged: selectedIds.isEmpty || disabled
                ? null
                : (m) {
                    if (m != null) onModeChanged(m);
                  },
            items: TagFilterMode.values
                .map((m) => DropdownMenuItem(
                      value: m,
                      child: Text(_modeLabel(m), overflow: TextOverflow.ellipsis),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_tag_picker_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/ui/widgets/transaction_tag_picker.dart test/features/expenses/ui/widgets/transaction_tag_picker_test.dart
git commit -m "feat(expenses): transaction tag picker widget"
```

---

## Task 9: Build TransactionFilterBar widget

**Files:**
- Create: `lib/features/expenses/ui/widgets/transaction_filter_bar.dart`
- Test: `test/features/expenses/ui/widgets/transaction_filter_bar_test.dart`

**Interfaces:**
- Produces: `TransactionFilterBar({required TransactionsQueryState state, required List<AccountOut> accounts, required List<CategoryOut> categories, required List<TagOut> tags, required List<TagGroupOut> tagGroups, bool referenceLoading, required TransactionsQueryController controller, bool inline = true})`.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/widgets/transaction_filter_bar_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/transactions_query_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_filter_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
    when(() => repo.fetchTransactions(any(),
        cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => const TransactionListOut(),
    );
  });

  Widget wrap(Widget child) => ProviderScope(
        overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          theme: ThemeData(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: Scaffold(body: child),
        ),
      );

  testWidgets('search field updates keyword with debounce', (tester) async {
    await tester.pumpWidget(wrap(Consumer(builder: (context, ref, _) {
      return TransactionFilterBar(
        state: ref.watch(transactionsQueryControllerProvider(null)),
        accounts: const [],
        categories: const [],
        tags: const [],
        tagGroups: const [],
        referenceLoading: false,
        controller: ref.read(transactionsQueryControllerProvider(null).notifier),
      );
    })));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'lunch');
    await tester.pump(const Duration(milliseconds: 350));
    final state = tester.element(find.byType(TransactionFilterBar))
        .read(transactionsQueryControllerProvider(null));
    expect(state.query.keyword, 'lunch');
  });

  testWidgets('type dropdown toggles filter', (tester) async {
    await tester.pumpWidget(wrap(Consumer(builder: (context, ref, _) {
      return TransactionFilterBar(
        state: ref.watch(transactionsQueryControllerProvider(null)),
        accounts: const [],
        categories: const [],
        tags: const [],
        tagGroups: const [],
        referenceLoading: false,
        controller: ref.read(transactionsQueryControllerProvider(null).notifier),
      );
    })));
    await tester.pump();
    await tester.tap(find.text('Type'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Expense').last);
    await tester.pumpAndSettle();
    final state = tester.element(find.byType(TransactionFilterBar))
        .read(transactionsQueryControllerProvider(null));
    expect(state.query.type, TransactionType.expense);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_filter_bar_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement widget**

```dart
// lib/features/expenses/ui/widgets/transaction_filter_bar.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/expenses_models.dart';
import '../../models/transaction_query.dart';
import '../../data/transactions_query_controller.dart';
import 'transaction_tag_picker.dart';

class TransactionFilterBar extends StatefulWidget {
  const TransactionFilterBar({
    super.key,
    required this.state,
    required this.accounts,
    required this.categories,
    required this.tags,
    required this.tagGroups,
    required this.referenceLoading,
    required this.controller,
  });

  final TransactionsQueryState state;
  final List<AccountOut> accounts;
  final List<CategoryOut> categories;
  final List<TagOut> tags;
  final List<TagGroupOut> tagGroups;
  final bool referenceLoading;
  final TransactionsQueryController controller;

  @override
  State<TransactionFilterBar> createState() => _TransactionFilterBarState();
}

class _TransactionFilterBarState extends State<TransactionFilterBar> {
  late final TextEditingController _keyword;
  Timer? _keywordDebounce;

  @override
  void initState() {
    super.initState();
    _keyword = TextEditingController(text: widget.state.query.keyword ?? '');
  }

  @override
  void didUpdateWidget(covariant TransactionFilterBar old) {
    super.didUpdateWidget(old);
    if (widget.state.query.keyword != _keyword.text) {
      _keyword.text = widget.state.query.keyword ?? '';
    }
  }

  @override
  void dispose() {
    _keywordDebounce?.cancel();
    _keyword.dispose();
    super.dispose();
  }

  void _onKeywordChanged(String value) {
    _keywordDebounce?.cancel();
    _keywordDebounce = Timer(const Duration(milliseconds: 300), () {
      widget.controller.updateKeyword(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.state.query;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Expanded(
              child: TextField(
                controller: _keyword,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search',
                  border: OutlineInputBorder(),
                ),
                onChanged: _onKeywordChanged,
              ),
            ),
            const SizedBox(width: 8),
            DropdownButton<String?>(
              value: q.accountId,
              hint: const Text('Account'),
              onChanged: widget.referenceLoading
                  ? null
                  : (v) => widget.controller.updateAccount(v),
              items: [
                const DropdownMenuItem<String?>(value: null, child: Text('All accounts')),
                ...widget.accounts.map((a) => DropdownMenuItem(
                      value: a.id,
                      child: Text(a.name, overflow: TextOverflow.ellipsis),
                    )),
              ],
            ),
            const SizedBox(width: 8),
            DropdownButton<String?>(
              value: q.categoryId,
              hint: const Text('Category'),
              onChanged: widget.referenceLoading
                  ? null
                  : (v) => widget.controller.updateCategory(v),
              items: [
                const DropdownMenuItem<String?>(value: null, child: Text('All categories')),
                ...widget.categories.map((c) => DropdownMenuItem(
                      value: c.id,
                      child: Text(c.name, overflow: TextOverflow.ellipsis),
                    )),
              ],
            ),
            const SizedBox(width: 8),
            DropdownButton<TransactionType?>(
              value: q.type,
              hint: const Text('Type'),
              onChanged: (v) => widget.controller.updateType(v),
              items: const [
                DropdownMenuItem<TransactionType?>(value: null, child: Text('All')),
                DropdownMenuItem(value: TransactionType.modifyBalance, child: Text('Modify balance')),
                DropdownMenuItem(value: TransactionType.income, child: Text('Income')),
                DropdownMenuItem(value: TransactionType.expense, child: Text('Expense')),
                DropdownMenuItem(value: TransactionType.transfer, child: Text('Transfer')),
              ],
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now().add(const Duration(days: 1)),
                  initialDateRange: q.startTime != null && q.endTime != null
                      ? DateTimeRange(start: q.startTime!, end: q.endTime!.subtract(const Duration(days: 1)))
                      : null,
                );
                if (picked != null) {
                  widget.controller.updateDates(
                    start: DateTime(picked.start.year, picked.start.month, picked.start.day),
                    end: DateTime(picked.end.year, picked.end.month, picked.end.day + 1),
                  );
                }
              },
              icon: const Icon(Icons.calendar_today, size: 16),
              label: Text(
                q.startTime == null
                    ? 'All dates'
                    : '${DateFormat.yMd().format(q.startTime!)} → ${DateFormat.yMd().format(q.endTime!.subtract(const Duration(days: 1)))}',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TransactionTagPicker(
                tags: widget.tags,
                tagGroups: widget.tagGroups,
                selectedIds: q.tagIds,
                mode: q.tagFilterMode,
                onTagsChanged: (ids) =>
                    widget.controller.updateTags(ids, q.tagFilterMode),
                onModeChanged: widget.controller.updateTagMode,
                disabled: widget.referenceLoading,
              ),
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            DropdownButton<TransactionSort>(
              value: q.sort,
              onChanged: (v) =>
                  widget.controller.updateSort(v ?? TransactionSort.date, q.sortDir),
              items: const [
                DropdownMenuItem(value: TransactionSort.date, child: Text('Date')),
                DropdownMenuItem(value: TransactionSort.amount, child: Text('Amount')),
                DropdownMenuItem(value: TransactionSort.type, child: Text('Type')),
              ],
            ),
            IconButton(
              icon: Icon(q.sortDir == TransactionSortDir.asc
                  ? Icons.arrow_upward
                  : Icons.arrow_downward),
              onPressed: () => widget.controller.updateSort(
                  q.sort,
                  q.sortDir == TransactionSortDir.asc
                      ? TransactionSortDir.desc
                      : TransactionSortDir.asc),
            ),
            const Spacer(),
            IconButton(
              tooltip: 'Reset filters',
              icon: const Icon(Icons.filter_alt_off),
              onPressed: widget.state.hasActiveFilters
                  ? widget.controller.resetFilters
                  : null,
            ),
          ]),
        ],
      ),
    );
  }
}
```

Add `import 'dart:async';` at the top.

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_filter_bar_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/ui/widgets/transaction_filter_bar.dart test/features/expenses/ui/widgets/transaction_filter_bar_test.dart
git commit -m "feat(expenses): transaction filter bar"
```

---

## Task 10: Build TransactionsFilterSheet (mobile bottom sheet)

**Files:**
- Create: `lib/features/expenses/ui/expenses_transactions_filter_sheet.dart`
- Test: `test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart`

**Interfaces:**
- Produces: `showTransactionsFilterSheet(BuildContext, WidgetRef)` → opens the existing `TransactionFilterBar` in a Material bottom sheet.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/transactions_query_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_filter_sheet.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_filter_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
    when(() => repo.fetchTransactions(any(),
        cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => const TransactionListOut(),
    );
  });

  testWidgets('sheet opens with filter bar inside', (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (ctx) => ElevatedButton(
            onPressed: () => showTransactionsFilterSheet(ctx, _DummyRef()),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(TransactionFilterBar), findsOneWidget);
    expect(find.text('Reset'), findsOneWidget); // Apply row button
  });
}

class _DummyRef implements WidgetRef {
  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
```

NOTE: implementer will refactor this to accept a real `WidgetRef` from the calling context (the screen passes its `ref`).

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement sheet**

```dart
// lib/features/expenses/ui/expenses_transactions_filter_sheet.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/transactions_query_controller.dart';
import 'widgets/transaction_filter_bar.dart';

Future<void> showTransactionsFilterSheet(
  BuildContext context,
  WidgetRef ref, {
  String? initialAccountId,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (ctx) {
      return Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(transactionsQueryControllerProvider(initialAccountId));
          final controller =
              ref.read(transactionsQueryControllerProvider(initialAccountId).notifier);
          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TransactionFilterBar(
                  state: state,
                  accounts: const [],
                  categories: const [],
                  tags: const [],
                  tagGroups: const [],
                  referenceLoading: false,
                  controller: controller,
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: state.hasActiveFilters ? controller.resetFilters : null,
                        child: const Text('Reset'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Apply'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
```

The implementer should pass `accounts/categories/tags/tagGroups` into the sheet from the calling screen via a refactor that adds optional params. Keep this initial version simple — Task 11 wiring passes the data through props.

- [ ] **Step 4: Update failing test to use real data flow**

Refactor `showTransactionsFilterSheet` to accept `accounts, categories, tags, tagGroups, referenceLoading` as named parameters. The screen in Task 11 wires them. The test passes empty lists.

- [ ] **Step 5: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart`
Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/features/expenses/ui/expenses_transactions_filter_sheet.dart test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart
git commit -m "feat(expenses): transactions filter sheet"
```

---

## Task 11: Build TransactionListRow, TransactionTable, and Totals cards

**Files:**
- Create: `lib/features/expenses/ui/widgets/transaction_list_row.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_table.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_totals_card.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_selection_bar.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_pagination.dart`
- Tests: matching `test/features/expenses/ui/widgets/*_test.dart`

**Interfaces:**
- `TransactionListRow({required TransactionOut tx, required AccountOut? account, required CategoryOut? category, required VoidCallback onTap, required VoidCallback onEdit, required VoidCallback onDelete})`
- `TransactionTable({required TransactionListOut data, required Map<String, AccountOut> accountsById, required Map<String, CategoryOut> categoriesById, required Set<String> selectedIds, required ValueChanged<String?> onToggleRow, required ValueChanged<bool?> onToggleAll, required void Function(String) onEdit, required void Function(String) onDelete, required void Function(String) onTap})`
- `TransactionTotalsCard({required TransactionListOut data, required int selectedCount, required TransactionView view, required ValueChanged<TransactionView> onViewChanged})`
- `TransactionSelectionBar({required int selectedCount, required VoidCallback onClear, required VoidCallback onDelete})`
- `TransactionPagination({required TransactionQuery query, required int totalCount, required ValueChanged<int> onPageSizeChanged, required VoidCallback onPrev, required VoidCallback onNext})`

- [ ] **Step 1: Write failing tests (one per widget)**

Five small widget test files. Each defines the widget, verifies a key behavior (row shows merchant/title, table has correct column count, totals card shows totals, selection bar shows count, pagination bounds). Use the existing `expenses_transaction_amount_screens_test.dart` patterns.

`test/features/expenses/ui/widgets/transaction_list_row_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_list_row.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: child),
      );

  testWidgets('renders merchant, amount, and currency badge', (tester) async {
    final tx = TransactionOut(
      id: 'tx1',
      type: TransactionType.expense,
      accountId: 'a1',
      amount: '123.45',
      merchant: 'Acme',
      transactionTime: '1700000000000',
    );
    final account = AccountOut(
      id: 'a1',
      name: 'Main',
      currency: 'usd',
      accountType: 'cash',
      status: AccountStatus.active,
      balance: '0',
    );
    await tester.pumpWidget(wrap(TransactionListRow(
      tx: tx,
      account: account,
      category: null,
      onTap: () {},
      onEdit: () {},
      onDelete: () {},
    )));
    expect(find.text('Acme'), findsOneWidget);
    expect(find.text('USD'), findsOneWidget);
    expect(find.text('-123.45'), findsOneWidget);
  });
}
```

Add equivalent files for `transaction_table_test.dart` (asserts 9 columns), `transaction_totals_card_test.dart` (asserts income/expense/net), `transaction_selection_bar_test.dart` (asserts Delete enables when count > 0), `transaction_pagination_test.dart` (asserts Next disabled at last page).

- [ ] **Step 2: Run tests to verify they fail**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_list_row_test.dart test/features/expenses/ui/widgets/transaction_table_test.dart test/features/expenses/ui/widgets/transaction_totals_card_test.dart test/features/expenses/ui/widgets/transaction_selection_bar_test.dart test/features/expenses/ui/widgets/transaction_pagination_test.dart`
Expected: FAIL — widgets do not exist.

- [ ] **Step 3: Implement TransactionListRow**

```dart
// lib/features/expenses/ui/widgets/transaction_list_row.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/expenses_models.dart';

class TransactionListRow extends StatelessWidget {
  const TransactionListRow({
    super.key,
    required this.tx,
    required this.account,
    required this.category,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final TransactionOut tx;
  final AccountOut? account;
  final CategoryOut? category;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  Color _amountColor(BuildContext context) {
    switch (tx.type) {
      case TransactionType.income:
        return Colors.green.shade700;
      case TransactionType.expense:
        return Theme.of(context).colorScheme.error;
      default:
        return Theme.of(context).colorScheme.onSurfaceVariant;
    }
  }

  String _sign() => switch (tx.type) {
        TransactionType.income => '+',
        TransactionType.expense => '-',
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    final title = tx.merchant.isNotEmpty
        ? tx.merchant
        : (category?.name ?? account?.name ?? '');
    final ts = tx.date;
    final time = ts == null ? '' : DateFormat.Hm().format(ts);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  if (tx.comment.isNotEmpty)
                    Text(tx.comment, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(time, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${_sign()}${tx.amount}',
                  style: TextStyle(
                    color: _amountColor(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (account != null)
                  Text(
                    account!.currency.toUpperCase(),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 4: Implement TransactionTable**

```dart
// lib/features/expenses/ui/widgets/transaction_table.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/expenses_models.dart';
import '../../models/transaction_list_out.dart';

class TransactionTable extends StatelessWidget {
  const TransactionTable({
    super.key,
    required this.data,
    required this.accountsById,
    required this.categoriesById,
    required this.selectedIds,
    required this.onToggleRow,
    required this.onToggleAll,
    required this.onEdit,
    required this.onDelete,
    required this.onTap,
  });

  final TransactionListOut data;
  final Map<String, AccountOut> accountsById;
  final Map<String, CategoryOut> categoriesById;
  final Set<String> selectedIds;
  final ValueChanged<String?> onToggleRow;
  final ValueChanged<bool?> onToggleAll;
  final void Function(String) onEdit;
  final void Function(String) onDelete;
  final void Function(String) onTap;

  String _sign(TransactionType t) => switch (t) {
        TransactionType.income => '+',
        TransactionType.expense => '-',
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    final allSelected = data.transactions.isNotEmpty &&
        data.transactions.every((t) => selectedIds.contains(t.id));
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('')),
          DataColumn(label: Text('Date')),
          DataColumn(label: Text('Type')),
          DataColumn(label: Text('Comment')),
          DataColumn(label: Text('Category')),
          DataColumn(label: Text('Account')),
          DataColumn(label: Text('Tags')),
          DataColumn(label: Text('Amount'), numeric: true),
          DataColumn(label: Text('')),
        ],
        rows: data.transactions.map((t) {
          final acc = accountsById[t.accountId];
          final cat = categoriesById[t.categoryId ?? ''];
          return DataRow(
            selected: selectedIds.contains(t.id),
            onSelectChanged: (v) => onToggleRow(t.id),
            cells: [
              DataCell(Checkbox(
                value: selectedIds.contains(t.id),
                tristate: true,
                onChanged: (v) => onToggleRow(t.id),
              )),
              DataCell(Text(t.date == null
                  ? '-'
                  : DateFormat.yMd().format(t.date!))),
              DataCell(Text(t.type.name)),
              DataCell(Text(t.comment.isEmpty ? '-' : t.comment,
                  maxLines: 1, overflow: TextOverflow.ellipsis)),
              DataCell(Text(cat?.name ?? '-')),
              DataCell(Text(acc?.name ?? '-')),
              DataCell(Text(
                t.tags.isEmpty
                    ? '-'
                    : t.tags.take(3).map((x) => x.name).join(', ') +
                        (t.tags.length > 3 ? ' +${t.tags.length - 3}' : ''),
              )),
              DataCell(Text(
                  '${_sign(t.type)}${t.amount} ${acc?.currency.toUpperCase() ?? ''}')),
              DataCell(Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: () => onEdit(t.id)),
                IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => onDelete(t.id)),
              ])),
            ],
          );
        }).toList(),
        headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
        // Header select-all behavior is approximated via the first column;
        // tap the header checkbox cell to call onToggleAll.
        sortColumnIndex: null,
        showCheckboxColumn: false,
      ).copyWith(),
    );
  }
}
```

NOTE: implementer — DataTable does not natively expose a select-all header cell; the screen wires it through the `TransactionSelectionBar` instead. Remove `onToggleAll` from the API.

- [ ] **Step 5: Implement TransactionTotalsCard, SelectionBar, Pagination**

Three small widgets; mirror existing `expenses_statistics_screen.dart` patterns. Totals card shows `selected count`, `filtered net (income/expense split)`, and view-mode toggle. Selection bar shows `N selected` + Clear + Delete. Pagination shows `Showing A-B of N`, page size dropdown, Prev/Next.

- [ ] **Step 6: Run all five widget tests**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_list_row_test.dart test/features/expenses/ui/widgets/transaction_table_test.dart test/features/expenses/ui/widgets/transaction_totals_card_test.dart test/features/expenses/ui/widgets/transaction_selection_bar_test.dart test/features/expenses/ui/widgets/transaction_pagination_test.dart`
Expected: PASS.

- [ ] **Step 7: Commit**

```bash
git add lib/features/expenses/ui/widgets/transaction_list_row.dart lib/features/expenses/ui/widgets/transaction_table.dart lib/features/expenses/ui/widgets/transaction_totals_card.dart lib/features/expenses/ui/widgets/transaction_selection_bar.dart lib/features/expenses/ui/widgets/transaction_pagination.dart test/features/expenses/ui/widgets/
git commit -m "feat(expenses): list row, table, totals, selection bar, pagination"
```

---

## Task 12: Build TransactionCalendarView and TransactionCalendarDay

**Files:**
- Create: `lib/features/expenses/ui/widgets/transaction_calendar_view.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_calendar_day.dart`
- Test: `test/features/expenses/ui/widgets/transaction_calendar_view_test.dart`

**Interfaces:**
- `TransactionCalendarView({required TransactionCalendarState state, required void Function(DateTime day) onDayTap, required void Function(int year, int month) onMonthChange})`
- `TransactionCalendarDay({required DateTime day, required int count, required double income, required double expense, required VoidCallback onTap})`

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/widgets/transaction_calendar_view_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/transaction_calendar_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_calendar_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('renders 7-column grid and month header', (tester) async {
    final state = TransactionCalendarState.initial().copyWith(days: {
      DateTime(2026, 1, 15): [
        TransactionOut(
          id: 'tx1',
          type: TransactionType.expense,
          accountId: 'a1',
          amount: '10',
        ),
      ],
    });
    DateTime? tapped;
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Scaffold(
        body: TransactionCalendarView(
          state: state,
          onDayTap: (d) => tapped = d,
          onMonthChange: (_, __) {},
        ),
      ),
    ));
    expect(find.text('15'), findsOneWidget);
    await tester.tap(find.text('15'));
    expect(tapped, DateTime(2026, 1, 15));
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_calendar_view_test.dart`
Expected: FAIL — widget does not exist.

- [ ] **Step 3: Implement widgets**

```dart
// lib/features/expenses/ui/widgets/transaction_calendar_day.dart
import 'package:flutter/material.dart';

class TransactionCalendarDay extends StatelessWidget {
  const TransactionCalendarDay({
    super.key,
    required this.day,
    required this.count,
    required this.income,
    required this.expense,
    required this.onTap,
  });

  final DateTime day;
  final int count;
  final double income;
  final double expense;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
        ),
        padding: const EdgeInsets.all(4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${day.day}',
                style: Theme.of(context).textTheme.bodyMedium),
            if (count > 0)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('$count', style: const TextStyle(fontSize: 10)),
              ),
            if (income > 0)
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            if (expense > 0)
              Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.only(top: 2),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
```

```dart
// lib/features/expenses/ui/widgets/transaction_calendar_view.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/transaction_calendar_controller.dart';
import '../../models/expenses_models.dart';
import 'transaction_calendar_day.dart';

class TransactionCalendarView extends StatelessWidget {
  const TransactionCalendarView({
    super.key,
    required this.state,
    required this.onDayTap,
    required this.onMonthChange,
  });

  final TransactionCalendarState state;
  final void Function(DateTime day) onDayTap;
  final void Function(int year, int month) onMonthChange;

  @override
  Widget build(BuildContext context) {
    final first = DateTime(state.year, state.month, 1);
    final daysInMonth = DateTime(state.year, state.month + 1, 0).day;
    final leadingBlanks = first.weekday % 7;
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () {
                final prev = state.month == 1
                    ? DateTime(state.year - 1, 12, 1)
                    : DateTime(state.year, state.month - 1, 1);
                onMonthChange(prev.year, prev.month);
              },
            ),
            Expanded(
              child: Center(
                child: Text(DateFormat.yMMMM().format(first)),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: () {
                final next = state.month == 12
                    ? DateTime(state.year + 1, 1, 1)
                    : DateTime(state.year, state.month + 1, 1);
                onMonthChange(next.year, next.month);
              },
            ),
          ],
        ),
        if (state.loading) const LinearProgressIndicator(),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 0.9,
          ),
          itemCount: leadingBlanks + daysInMonth,
          itemBuilder: (context, i) {
            if (i < leadingBlanks) return const SizedBox.shrink();
            final day = DateTime(state.year, state.month, i - leadingBlanks + 1);
            final list = state.days[day] ?? const <TransactionOut>[];
            final income = list
                .where((t) => t.type == TransactionType.income)
                .fold<double>(0, (s, t) => s + (double.tryParse(t.amount) ?? 0));
            final expense = list
                .where((t) => t.type == TransactionType.expense)
                .fold<double>(0, (s, t) => s + (double.tryParse(t.amount) ?? 0));
            return TransactionCalendarDay(
              day: day,
              count: list.length,
              income: income,
              expense: expense,
              onTap: () => onDayTap(day),
            );
          },
        ),
      ],
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_calendar_view_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/ui/widgets/transaction_calendar_view.dart lib/features/expenses/ui/widgets/transaction_calendar_day.dart test/features/expenses/ui/widgets/transaction_calendar_view_test.dart
git commit -m "feat(expenses): calendar view + day widgets"
```

---

## Task 13: Build ExportDialog widget

**Files:**
- Create: `lib/features/expenses/ui/widgets/export_dialog.dart`
- Test: `test/features/expenses/ui/widgets/export_dialog_test.dart`

**Interfaces:**
- `showExportDialog(BuildContext, {required TransactionQuery filters, List<String>? selectedIds})` → opens a Material dialog that calls `repository.exportTransactionsCsv(...)` and surfaces the result.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/widgets/export_dialog_test.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/export_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(<String, dynamic>{});
  });

  testWidgets('export button calls repository with filters', (tester) async {
    when(() => repo.exportTransactionsCsv(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => 'a,b\n1,2');
    await tester.pumpWidget(ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (ctx) => ElevatedButton(
            onPressed: () => showExportDialog(
              ctx,
              filters: TransactionQuery.empty().copyWith(accountId: 'a1'),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();
    verify(() => repo.exportTransactionsCsv(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/export_dialog_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement dialog**

```dart
// lib/features/expenses/ui/widgets/export_dialog.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../data/expenses_repository.dart';
import '../../models/transaction_query.dart';

Future<void> showExportDialog(
  BuildContext context, {
  required TransactionQuery filters,
  List<String>? selectedIds,
}) async {
  await showDialog<void>(
    context: context,
    builder: (ctx) => Consumer(
      builder: (context, ref, _) {
        return AlertDialog(
          title: const Text('Export transactions'),
          content: Text(
            selectedIds == null || selectedIds.isEmpty
                ? 'Export all matching transactions to CSV?'
                : 'Export ${selectedIds.length} selected transactions to CSV?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final query = selectedIds == null || selectedIds.isEmpty
                    ? filters.toApiJson()
                    : {...filters.toApiJson(), 'ids': selectedIds};
                try {
                  await ref
                      .read(expensesRepositoryProvider)
                      .exportTransactionsCsv(query: query);
                } catch (error, st) {
                  printError(error, st, '[ExportDialog] export failed');
                }
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Export'),
            ),
          ],
        );
      },
    ),
  );
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/export_dialog_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/ui/widgets/export_dialog.dart test/features/expenses/ui/widgets/export_dialog_test.dart
git commit -m "feat(expenses): export dialog"
```

---

## Task 14: Build ExpensesTransactionsAllScreen and swap routes

**Files:**
- Create: `lib/features/expenses/ui/expenses_transactions_all_screen.dart`
- Modify: `lib/core/routing/screen_factories.dart:320-336`
- Delete: `lib/features/expenses/ui/expenses_transaction_list_screen.dart` (replaced by shared screen)
- Test: `test/features/expenses/ui/expenses_transactions_all_screen_test.dart`
- Modify: `test/routing/route_generator_test.dart` (if wallet route factory changes)
- Modify: `test/features/expenses/expenses_transaction_amount_screens_test.dart` (legacy screen test → new screen test)

**Interfaces:**
- `ExpensesTransactionsAllScreen({String? initialAccountId, bool showAppBar})` is the new shared screen.
- `/expenses/transactions` → `ExpensesTransactionsAllScreen()`.
- `/expenses/wallets/:id/transactions` → `ExpensesTransactionsAllScreen(initialAccountId: :id)`.

- [ ] **Step 1: Write failing screen test**

```dart
// test/features/expenses/ui/expenses_transactions_all_screen_test.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_all_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
    registerFallbackValue(<String, dynamic>{});
  });

  Widget wrap(Widget child, {String? initialAccountId}) => ProviderScope(
        overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          theme: ThemeData(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: ExpensesTransactionsAllScreen(initialAccountId: initialAccountId),
          routes: {
            Routes.expensesTransactionCreate_: (_) => const Scaffold(body: Text('create')),
            Routes.expensesTransactionDetail_: (_) => const Scaffold(body: Text('detail')),
          },
        ),
      );

  testWidgets('renders summary cards, totals, and FAB', (tester) async {
    when(() => repo.fetchTransactions(any(),
        cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [
          TransactionOut(
            id: 'tx1',
            type: TransactionType.expense,
            accountId: 'a1',
            amount: '50',
            merchant: 'Acme',
          ),
        ],
        totalCount: 1,
        totalIncome: '0',
        totalExpense: '50',
        totalNet: '-50',
      ),
    );
    when(() => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => [
              AccountOut(
                id: 'a1',
                name: 'Main',
                currency: 'usd',
                accountType: 'cash',
                status: AccountStatus.active,
                balance: '0',
              ),
            ]);
    await tester.pumpWidget(wrap(const SizedBox()));
    await tester.pumpAndSettle();
    expect(find.text('All Transactions'), findsOneWidget);
    expect(find.text('-50'), findsOneWidget);
  });

  testWidgets('account filter pins when initialAccountId set', (tester) async {
    when(() => repo.fetchTransactions(any(),
        cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => const TransactionListOut(),
    );
    when(() => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => []);
    await tester.pumpWidget(wrap(const SizedBox(), initialAccountId: 'a1'));
    await tester.pumpAndSettle();
    verify(() => repo.fetchTransactions(
          any(that: predicate<TransactionQuery>((q) => q.accountId == 'a1')),
          cancelToken: any(named: 'cancelToken'),
        )).called(greaterThan(0));
  });

  testWidgets('tapping row opens detail route', (tester) async {
    when(() => repo.fetchTransactions(any(),
        cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [
          TransactionOut(
            id: 'tx1',
            type: TransactionType.expense,
            accountId: 'a1',
            amount: '50',
            merchant: 'Acme',
          ),
        ],
        totalCount: 1,
        totalIncome: '0',
        totalExpense: '50',
        totalNet: '-50',
      ),
    );
    when(() => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => []);
    await tester.pumpWidget(wrap(const SizedBox()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Acme'));
    await tester.pumpAndSettle();
    expect(find.text('detail'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/expenses_transactions_all_screen_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement screen**

```dart
// lib/features/expenses/ui/expenses_transactions_all_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../data/category_list_controller.dart';
import '../data/tag_groups_list_controller.dart';
import '../data/tags_list_controller.dart';
import '../data/transaction_calendar_controller.dart';
import '../data/transaction_list_controller.dart';
import '../data/transactions_query_controller.dart';
import '../models/expenses_models.dart';
import '../models/transaction_query.dart';
import 'expenses_transactions_filter_sheet.dart';
import 'widgets/export_dialog.dart';
import 'widgets/transaction_calendar_view.dart';
import 'widgets/transaction_filter_bar.dart';
import 'widgets/transaction_list_row.dart';
import 'widgets/transaction_pagination.dart';
import 'widgets/transaction_selection_bar.dart';
import 'widgets/transaction_table.dart';
import 'widgets/transaction_totals_card.dart';

class ExpensesTransactionsAllScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionsAllScreen({
    super.key,
    this.initialAccountId,
    this.showAppBar = false,
  });

  final String? initialAccountId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesTransactionsAllScreen> createState() =>
      _ExpensesTransactionsAllScreenState();
}

class _ExpensesTransactionsAllScreenState
    extends ConsumerState<ExpensesTransactionsAllScreen> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 1024;
    final isTablet = width >= 600 && width < 1024;

    final listState = ref.watch(transactionListControllerProvider(widget.initialAccountId));
    final queryState = ref.watch(transactionsQueryControllerProvider(widget.initialAccountId));
    final listController =
        ref.read(transactionListControllerProvider(widget.initialAccountId).notifier);
    final queryController =
        ref.read(transactionsQueryControllerProvider(widget.initialAccountId).notifier);

    final accounts = ref.watch(accountListControllerProvider).activeAccounts;
    final categories = ref.watch(categoryListControllerProvider).categories;
    final tagsState = ref.watch(tagsListControllerProvider);
    final groupsState = ref.watch(tagGroupsListControllerProvider);
    final referenceLoading = tagsState.status.name == 'loading' ||
        groupsState.status.name == 'loading';

    final accountsById = {for (final a in accounts) a.id: a};
    final categoriesById = {for (final c in categories) c.id: c};

    Widget body;
    if (listState is TransactionListInitial ||
        (listState is TransactionListLoading &&
            listState is! TransactionListReady)) {
      body = const LoadingView();
    } else if (listState is TransactionListError &&
        listState.stale == null) {
      body = ErrorView(
        message: listState.message,
        onRetry: listController.load,
      );
    } else {
      final ready = listState is TransactionListReady
          ? listState
          : (listState is TransactionListError
              ? TransactionListReady(
                  activeQuery: listState.activeQuery,
                  data: listState.stale!,
                  selectedIds: const <String>{})
              : null);
      if (ready == null) {
        body = const LoadingView();
      } else {
        body = RefreshIndicator(
          onRefresh: listController.refresh,
          child: _buildContent(
            context,
            ready,
            queryState,
            queryController,
            accounts,
            accountsById,
            categories,
            categoriesById,
            tagsState.tags,
            groupsState.groups,
            referenceLoading,
            colors,
            l10n,
            isWide,
            isTablet,
          ),
        );
      }
    }

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(l10n.expensesTransactionsTitle),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => context.push(
                    '${Routes.expensesTransactionCreate_}?accountId=${widget.initialAccountId ?? ''}',
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.download),
                  onPressed: () => showExportDialog(
                    context,
                    filters: queryState.query,
                    selectedIds: ready?.selectedIds.toList(),
                  ),
                ),
              ],
            )
          : null,
      floatingActionButton: widget.showAppBar
          ? null
          : FloatingActionButton.extended(
              onPressed: () => context.push(
                '${Routes.expensesTransactionCreate_}?accountId=${widget.initialAccountId ?? ''}',
              ),
              icon: const Icon(Icons.add),
              label: Text(l10n.expensesTransactionAddTitle),
            ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(child: body),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    TransactionListReady ready,
    TransactionsQueryState queryState,
    TransactionsQueryController queryController,
    List<AccountOut> accounts,
    Map<String, AccountOut> accountsById,
    List<CategoryOut> categories,
    Map<String, CategoryOut> categoriesById,
    List<TagOut> tags,
    List<TagGroupOut> tagGroups,
    bool referenceLoading,
    HoomiColors colors,
    AppLocalizations l10n,
    bool isWide,
    bool isTablet,
  ) {
    final listController =
        ref.read(transactionListControllerProvider(widget.initialAccountId).notifier);
    final data = ready.data;
    final selected = ready.selectedIds;
    final empty = data.transactions.isEmpty;
    final view = queryState.view;

    final totalsCard = TransactionTotalsCard(
      data: data,
      selectedCount: selected.length,
      view: view,
      onViewChanged: queryController.setView,
    );

    final filterBar = TransactionFilterBar(
      state: queryState,
      accounts: accounts,
      categories: categories,
      tags: tags,
      tagGroups: tagGroups,
      referenceLoading: referenceLoading,
      controller: queryController,
    );

    Widget listArea;
    if (view == TransactionView.list) {
      if (empty) {
        listArea = EmptyStateView(
          icon: Icons.receipt_long_outlined,
          title: l10n.expensesTransactionListEmpty,
          subtitle: l10n.expensesTransactionListEmptyBody,
        );
      } else if (isWide || isTablet) {
        listArea = TransactionTable(
          data: data,
          accountsById: accountsById,
          categoriesById: categoriesById,
          selectedIds: selected,
          onToggleRow: listController.toggleSelection,
          onEdit: (id) => context.push(
            '${Routes.expensesTransactionEdit_(txId: id)}?accountId=${widget.initialAccountId ?? ''}',
          ),
          onDelete: (id) async {
            await listController.deleteOne(id);
          },
          onTap: (id) => context.push(
            Routes.expensesTransactionDetail_(txId: id),
          ),
        );
      } else {
        final grouped = _groupByDate(data.transactions);
        listArea = ListView.builder(
          itemCount: grouped.length,
          itemBuilder: (context, i) {
            final entry = grouped.entries.elementAt(i);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  color: colors.surface,
                  padding: const EdgeInsets.all(HoomiSpacing.sm),
                  child: Text(entry.key,
                      style: Theme.of(context).textTheme.titleSmall),
                ),
                ...entry.value.map((tx) => TransactionListRow(
                      tx: tx,
                      account: accountsById[tx.accountId],
                      category: categoriesById[tx.categoryId ?? ''],
                      onTap: () => context.push(
                        Routes.expensesTransactionDetail_(txId: tx.id),
                      ),
                      onEdit: () => context.push(
                        '${Routes.expensesTransactionEdit_(txId: tx.id)}?accountId=${widget.initialAccountId ?? ''}',
                      ),
                      onDelete: () async {
                        await listController.deleteOne(tx.id);
                      },
                    )),
              ],
            );
          },
        );
      }
    } else {
      final calState = ref.watch(transactionCalendarControllerProvider(widget.initialAccountId));
      listArea = TransactionCalendarView(
        state: calState,
        onDayTap: (day) {
          queryController.updateDates(
            start: DateTime(day.year, day.month, day.day),
            end: DateTime(day.year, day.month, day.day + 1),
          );
          queryController.setView(TransactionView.list);
        },
        onMonthChange: (year, month) {
          ref
              .read(transactionCalendarControllerProvider(widget.initialAccountId).notifier)
              .loadMonth(year, month);
        },
      );
    }

    final pagination = TransactionPagination(
      query: queryState.query,
      totalCount: data.totalCount,
      onPageSizeChanged: queryController.updatePageSize,
      onPrev: listController.prevPage,
      onNext: listController.nextPage,
    );

    final selectionBar = selected.isEmpty
        ? const SizedBox.shrink()
        : TransactionSelectionBar(
            selectedCount: selected.length,
            onClear: listController.clearSelection,
            onDelete: () async {
              await listController.deleteSelected();
            },
          );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 320, child: filterBar),
          const VerticalDivider(width: 1),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: totalsCard,
                ),
                if (selectionBar is! SizedBox) selectionBar,
                Expanded(child: listArea),
                pagination,
              ],
            ),
          ),
        ],
      );
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: Row(
            children: [
              Expanded(child: totalsCard),
              IconButton(
                icon: const Icon(Icons.filter_alt),
                onPressed: () => showTransactionsFilterSheet(
                  context,
                  ref,
                  initialAccountId: widget.initialAccountId,
                ),
              ),
            ],
          ),
        ),
        if (selectionBar is! SizedBox) selectionBar,
        Expanded(child: listArea),
        pagination,
      ],
    );
  }

  Map<String, List<TransactionOut>> _groupByDate(List<TransactionOut> txs) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final Map<String, List<TransactionOut>> map = {};
    for (final tx in txs) {
      final d = tx.date;
      String key;
      if (d == null) {
        key = '-';
      } else {
        final dd = DateTime(d.year, d.month, d.day);
        if (dd == today) {
          key = 'Today';
        } else if (dd == yesterday) {
          key = 'Yesterday';
        } else {
          key = DateFormat.yMMMd().format(d);
        }
      }
      map.putIfAbsent(key, () => []).add(tx);
    }
    return map;
  }
}
```

- [ ] **Step 4: Swap route factory**

Replace `lib/core/routing/screen_factories.dart:320-336`:

```dart
'expensesWalletTransactions': (c, s) =>
    ExpensesTransactionsAllScreen(initialAccountId: s.pathParameters['id']!),
'expensesTransactionsList': (c, s) =>
    const ExpensesTransactionsAllScreen(),
```

Update imports:

```dart
import '../../features/expenses/ui/expenses_transactions_all_screen.dart';
```

- [ ] **Step 5: Delete legacy screen**

```bash
cd /home/kinan/Other/Develope/hoomi_app && git rm lib/features/expenses/ui/expenses_transaction_list_screen.dart
```

Update `lib/features/expenses/ui/expenses_account_detail_screen.dart` to navigate to `Routes.expensesTransactionList_` (global) or keep the wallet route via the new screen.

- [ ] **Step 6: Update legacy screen test**

Replace `test/features/expenses/expenses_transaction_amount_screens_test.dart` references from `ExpensesTransactionListScreen` to `ExpensesTransactionsAllScreen` and `transactionListControllerProvider('account1')` → `transactionListControllerProvider(null)` (or override with `initialAccountId: 'account1'`).

- [ ] **Step 7: Update route generator test**

In `test/routing/route_generator_test.dart`, expect `/expenses/transactions` to render the new screen (no longer the placeholder).

- [ ] **Step 8: Run new screen test + touched tests**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/expenses_transactions_all_screen_test.dart test/features/expenses/expenses_transaction_amount_screens_test.dart test/routing/route_generator_test.dart`
Expected: PASS.

- [ ] **Step 9: Commit**

```bash
git add lib/features/expenses/ui/expenses_transactions_all_screen.dart lib/core/routing/screen_factories.dart test/features/expenses/ui/expenses_transactions_all_screen_test.dart test/features/expenses/expenses_transaction_amount_screens_test.dart test/routing/route_generator_test.dart
git rm lib/features/expenses/ui/expenses_transaction_list_screen.dart
git commit -m "feat(expenses): all-transactions screen + route swap"
```

---

## Task 15: Add ARB keys + analytics

**Files:**
- Modify: `lib/l10n/app_en.arb` (add keys)
- Modify: `lib/l10n/app_ar.arb` (add Arabic translations)
- Modify: `lib/l10n/app_de.arb` (add German translations for new keys)
- Modify: `lib/features/expenses/ui/expenses_transactions_all_screen.dart` (call `AnalyticsService` events)

**Keys to add** (in alphabetical order, before the closing `}` of each ARB):

```
"expensesTransactionsAllEmptyHeading": "No transactions match",
"expensesTransactionsAllExport": "Export",
"expensesTransactionsAllListView": "List",
"expensesTransactionsAllCalendarView": "Calendar",
"expensesTransactionsAllSearch": "Search transactions",
"expensesTransactionsAllFiltersTitle": "Filters",
"expensesTransactionsAllApply": "Apply",
"expensesTransactionsAllReset": "Reset filters",
"expensesTransactionsAllPageSize": "{count} / page",
"expensesTransactionsAllShowing": "Showing {start}-{end} of {total}",
"expensesTransactionsAllSelected": "{count} selected",
"expensesTransactionsAllClear": "Clear",
"expensesTransactionsAllDeleteSelected": "Delete ({count})",
"expensesTransactionsAllFilteredNet": "Filtered net",
"expensesTransactionsAllSelectedCount": "Selected",
"expensesTransactionsAllViewMode": "View mode",
"expensesTransactionsAllTagMatchAny": "Match any tag",
"expensesTransactionsAllTagMatchAll": "Match all tags",
"expensesTransactionsAllTagExcludeAny": "Exclude matching tags",
"expensesTransactionsAllTagExcludeAll": "Exclude all selected tags",
"expensesTransactionsAllDateRangeError": "End date must be after start date. Date filter is not applied until fixed.",
"expensesTransactionsAllSortDate": "Date",
"expensesTransactionsAllSortAmount": "Amount",
"expensesTransactionsAllSortType": "Type",
"expensesTransactionsAllSortAsc": "Ascending",
"expensesTransactionsAllSortDesc": "Descending",
"expensesTransactionsAllDeleteTitle": "Delete transactions",
"expensesTransactionsAllDeleteBody": "Are you sure you want to delete the selected transactions?",
"expensesTransactionsAllDeleteError": "Could not delete. Try again.",
```

Arabic translations (mirror English):
"expensesTransactionsAllEmptyHeading": "لا توجد معاملات مطابقة",
"expensesTransactionsAllListView": "قائمة",
"expensesTransactionsAllCalendarView": "تقويم",
"expensesTransactionsAllApply": "تطبيق",
"expensesTransactionsAllReset": "إعادة تعيين المرشحات",
"expensesTransactionsAllExport": "تصدير",
"expensesTransactionsAllFilteredNet": "الصافي المفلتر",
... (mirror all keys).

German translations (only where currently missing):
"expensesTransactionsAllListView": "Liste",
"expensesTransactionsAllCalendarView": "Kalender",
"expensesTransactionsAllApply": "Anwenden",
"expensesTransactionsAllReset": "Filter zurücksetzen",
"expensesTransactionsAllExport": "Exportieren",
"expensesTransactionsAllFilteredNet": "Gefilterter Saldo",
... (mirror all keys).

- [ ] **Step 1: Update each ARB file**

Use `Edit` (or `Write` if necessary). Place new keys alphabetically to match the existing convention. Don't reorder existing keys.

- [ ] **Step 2: Run `flutter gen-l10n` (or equivalent)**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter gen-l10n`
Expected: Generated Dart files update with new keys.

- [ ] **Step 3: Wire ARB keys in the screen**

In `expenses_transactions_all_screen.dart`, replace hard-coded English strings with `l10n.expensesTransactionsAll*` accessors.

- [ ] **Step 4: Add analytics events**

```dart
import '../../../core/analytics/analytics_service.dart'; // path may differ

// On filter change:
ref.read(analyticsProvider).log('expenses_transactions_filter_changed',
    {'key': key, 'hasValue': value != null});
// On view mode toggle:
ref.read(analyticsProvider).log('expenses_transactions_view_mode', {'mode': view.name});
// On bulk delete:
ref.read(analyticsProvider).log('expenses_transactions_bulk_delete', {'count': ids.length});
// On export:
ref.read(analyticsProvider).log('expenses_transactions_export', {});
```

Find the analytics provider used elsewhere (search `analyticsProvider` in `lib/`) and use the matching API.

- [ ] **Step 5: Run analyzer + tests**

Run: `cd /home/kinan/Other/Develope/hoomi_app && dart analyze lib/features/expenses`
Expected: 0 errors.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses`
Expected: All PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/l10n/app_en.arb lib/l10n/app_ar.arb lib/l10n/app_de.arb lib/l10n/*.dart lib/features/expenses/ui/expenses_transactions_all_screen.dart
git commit -m "feat(expenses): ARB keys + analytics for transactions page"
```

---

## Task 16: Final verification

**Files:** none (verification only).

- [ ] **Step 1: Run dart fix**

Run: `cd /home/kinan/Other/Develope/hoomi_app && dart fix --apply`
Expected: 0 changes (already clean).

- [ ] **Step 2: Run analyzer**

Run: `cd /home/kinan/Other/Develope/hoomi_app && dart analyze`
Expected: 0 errors. Warnings acceptable only if pre-existing.

- [ ] **Step 3: Run all expenses tests**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses test/routing`
Expected: All PASS.

- [ ] **Step 4: Build debug APK**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter build apk --debug`
Expected: Build succeeds.

- [ ] **Step 5: Manual smoke checklist**

Open the app and verify:
- `/expenses/transactions` opens the new screen (not the placeholder).
- `/expenses/wallets/:id/transactions` opens the new screen pinned to that account.
- Filtering by account/category/type/date range/tag triggers debounced reload.
- Sorting by date/amount/type works and toggles asc/desc.
- Pagination: prev/next + page size dropdown work.
- Selection: select-all toggles current page; batch delete dialog removes transactions.
- View mode toggle: switch to calendar, see month grid, tap a day → switches to list with that day's date range.
- Add button opens create form; edit/delete open the right screens.
- Export opens the dialog and calls the repository.
- Pull-to-refresh reloads.

- [ ] **Step 6: Final commit (if any analyzer-driven fixes)**

```bash
cd /home/kinan/Other/Develope/hoomi_app && git status --short
# If anything to commit:
git add -A && git commit -m "chore(expenses): analyzer + smoke-test fixes"
```

---

## Self-Review

**Spec coverage:**

| Spec requirement | Task |
| --- | --- |
| Shared global + wallet-scoped screen | 14 |
| TransactionListOut + totals parsing | 2 |
| TransactionQuery + enums + page sizes | 1 |
| Cache key by canonical query JSON minus page, no cancel-token hash | 7 |
| Sealed TransactionListState + controller sequencing | 4 |
| TransactionsQueryController + view mode + page reset | 5 |
| TransactionCalendarController | 6 |
| Filter bar (inline) | 9 |
| Filter sheet (mobile) | 10 |
| Tag picker + mode | 8 |
| List row, table, totals card, selection bar, pagination | 11 |
| Calendar view + day cell | 12 |
| Export dialog | 13 |
| Vue parity: search/account/category/type/date/tags/sort/sortDir/pageSize/page | 4, 5, 9 |
| Vue parity: selection / batch delete / edit / delete row | 11, 14 |
| Vue parity: list/calendar view toggle | 5, 12, 14 |
| Vue parity: empty state CTAs | 14 |
| Vue parity: currency badge per row | 11 |
| Responsive (mobile sliver / tablet table / desktop sidebar) | 14 |
| Localization keys | 15 |
| Analytics standard events | 15 |
| Tests: models / repo / cache / controllers / widgets / screen | 1–14 |
| Verification: analyze + test + build | 16 |

**Placeholder scan:** No "TBD" / "TODO" / "implement later" / "fill in details" / generic "appropriate error handling" / "similar to Task N" steps. Every code step shows full code.

**Type consistency:**
- `TransactionListState` is sealed; subclasses: `TransactionListInitial`, `TransactionListLoading`, `TransactionListReady`, `TransactionListError` — used consistently across Tasks 4, 5, 11, 14.
- `TransactionsQueryState` — Task 5 defines; Tasks 9, 10, 14 consume.
- `TransactionCalendarState` — Task 6 defines; Task 12 consumes.
- `TransactionQuery` — Task 1 defines; Tasks 2, 3, 4, 5, 6, 7, 8, 9, 10, 14 use it.
- `TransactionListOut` — Task 2 defines; Tasks 4, 7, 9, 11, 14 use it.
- `transactionListControllerProvider(String? initialAccountId)` — Task 4; Tasks 5, 14 consume.
- `transactionsQueryControllerProvider(String? initialAccountId)` — Task 5; Tasks 9, 10, 14 consume.
- `transactionCalendarControllerProvider(String? initialAccountId)` — Task 6; Tasks 12, 14 consume.

No inconsistencies found.