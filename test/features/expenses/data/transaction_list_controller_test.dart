import 'dart:async';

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
    registerFallbackValue(BatchDeleteRequest());
  });

  ProviderContainer makeContainer({String? accountId}) {
    final container = ProviderContainer(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    container.listen<TransactionListState>(
      transactionListControllerProvider(accountId),
      (_, _) {},
    );
    return container;
  }

  test('initial load emits loading then ready with totals', () async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [_tx('tx1')],
        totalCount: 1,
        totalIncome: '0',
        totalExpense: '10',
        totalNet: '-10',
      ),
    );
    final container = makeContainer(accountId: 'a1');
    addTearDown(container.dispose);

    container.read(transactionListControllerProvider('a1'));
    await Future<void>.delayed(Duration.zero);
    final state = container.read(transactionListControllerProvider('a1'));
    expect(state, isA<TransactionListReady>());
    final ready = state as TransactionListReady;
    expect(ready.data.transactions, hasLength(1));
    expect(ready.data.totalExpense, '10');
    expect(ready.activeQuery.accountId, 'a1');
  });

  test('setQuery resets page to 1 unless key is page', () async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const TransactionListOut());
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionListControllerProvider(null).notifier,
    );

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
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => TransactionListOut(transactions: [_tx('tx1')]));
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionListControllerProvider(null).notifier,
    );
    await Future<void>.delayed(Duration.zero);
    notifier.toggleSelection('tx1');
    expect(
      (container.read(transactionListControllerProvider(null))
              as TransactionListReady)
          .selectedIds,
      contains('tx1'),
    );
    notifier.setQuery(TransactionQuery.empty().copyWith(categoryId: 'c1'));
    await Future<void>.delayed(Duration.zero);
    final ready =
        container.read(transactionListControllerProvider(null))
            as TransactionListReady;
    expect(ready.selectedIds, isEmpty);
  });

  test('toggleSelectAll toggles all on current page', () async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [_tx('tx1'), _tx('tx2')],
        totalCount: 2,
      ),
    );
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionListControllerProvider(null).notifier,
    );
    await Future<void>.delayed(Duration.zero);
    notifier.toggleSelectAll();
    final ready =
        container.read(transactionListControllerProvider(null))
            as TransactionListReady;
    expect(ready.selectedIds, {'tx1', 'tx2'});
    notifier.toggleSelectAll();
    expect(
      (container.read(transactionListControllerProvider(null))
              as TransactionListReady)
          .selectedIds,
      isEmpty,
    );
  });

  test('debounced keyword coalesces within 300ms', () async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const TransactionListOut());
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionListControllerProvider(null).notifier,
    );
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'a'));
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'ab'));
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'abc'));
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final capturedQueries = verify(
      () => repo.fetchTransactions(
        captureAny(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).captured.cast<TransactionQuery>();
    expect(capturedQueries.length, 2);
    expect(capturedQueries.last.keyword, 'abc');
  });

  test('deleteSelected calls batch delete and refreshes', () async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [_tx('tx1'), _tx('tx2')],
        totalCount: 2,
      ),
    );
    when(
      () => repo.batchDeleteTransactions(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionListControllerProvider(null).notifier,
    );
    await Future<void>.delayed(Duration.zero);
    notifier.toggleSelection('tx1');
    notifier.toggleSelection('tx2');
    await notifier.deleteSelected();
    final captured =
        verify(
              () => repo.batchDeleteTransactions(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as BatchDeleteRequest;
    expect(captured.ids, ['tx1', 'tx2']);
    expect(notifier.state, isA<TransactionListReady>());
  });

  test('stale response is discarded when newer request started', () async {
    final completer1 = Completer<TransactionListOut>();
    final completer2 = Completer<TransactionListOut>();
    var calls = 0;
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) {
      calls += 1;
      return calls == 1 ? completer1.future : completer2.future;
    });
    final container = makeContainer();
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionListControllerProvider(null).notifier,
    );
    await Future<void>.delayed(Duration.zero);
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'a'));
    notifier.setQuery(TransactionQuery.empty().copyWith(keyword: 'ab'));
    await Future<void>.delayed(const Duration(milliseconds: 350));
    completer1.complete(TransactionListOut(transactions: [_tx('stale')]));
    completer2.complete(TransactionListOut(transactions: [_tx('fresh')]));
    await Future<void>.delayed(Duration.zero);
    final ready =
        container.read(transactionListControllerProvider(null))
            as TransactionListReady;
    expect(ready.data.transactions.first.id, 'fresh');
  });
}
