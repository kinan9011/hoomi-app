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

