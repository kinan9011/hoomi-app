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

