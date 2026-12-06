import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transactions_query_controller.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const TransactionListOut());
  });

  test('initial state has empty query and list view', () {
    final container = ProviderContainer(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    final state = container.read(transactionsQueryControllerProvider(null));
    expect(state.query.page, 1);
    expect(state.view, TransactionView.list);
    expect(state.hasActiveFilters, isFalse);
  });

  test('setQuery partial update resets page to 1 unless key is page', () {
    final container = ProviderContainer(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionsQueryControllerProvider(null).notifier,
    );
    notifier.updateCategory('c1');
    notifier.updatePage(3);
    notifier.updateCategory('c2');
    final queryState = container.read(
      transactionsQueryControllerProvider(null),
    );
    expect(queryState.query.categoryId, 'c2');
    expect(queryState.query.page, 1);
  });

  test('setView changes view mode', () {
    final container = ProviderContainer(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionsQueryControllerProvider(null).notifier,
    );
    notifier.setView(TransactionView.calendar);
    expect(
      container.read(transactionsQueryControllerProvider(null)).view,
      TransactionView.calendar,
    );
  });

  test('resetFilters restores empty query and clears keyword', () {
    final container = ProviderContainer(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionsQueryControllerProvider(null).notifier,
    );
    notifier.updateKeyword('lunch');
    notifier.updateCategory('c1');
    notifier.resetFilters();
    final state = container.read(transactionsQueryControllerProvider(null));
    expect(state.query.keyword, isNull);
    expect(state.query.categoryId, isNull);
    expect(state.query.page, 1);
  });
}
