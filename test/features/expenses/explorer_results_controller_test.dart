import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/explorer_results_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';

void main() {
  TransactionListOut _result() {
    return const TransactionListOut(
      transactions: [
        TransactionOut(
          id: 't1',
          type: TransactionType.expense,
          accountId: 'a1',
          amount: '100',
          merchant: 'Food',
        ),
      ],
      totalCount: 1,
      totalIncome: '0',
      totalExpense: '100',
      totalNet: '-100',
      page: 1,
      pageSize: 50,
    );
  }

  group('ExplorerResultsState', () {
    test('initial has null result + idle status', () {
      const s = ExplorerResultsState.initial();
      expect(s.status, ExplorerResultsStatus.idle);
      expect(s.result, isNull);
      expect(s.error, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = ExplorerResultsState.initial();
      final next = s.copyWith(status: ExplorerResultsStatus.loading);
      expect(next.status, ExplorerResultsStatus.loading);
      expect(next.result, s.result);
    });

    test('copyWith clearError wipes error', () {
      final s = const ExplorerResultsState.initial().copyWith(
        status: ExplorerResultsStatus.error,
        error: 'boom',
      );
      expect(s.error, 'boom');
      final cleared = s.copyWith(clearError: true);
      expect(cleared.error, isNull);
    });
  });

  group('ExplorerResultsController (family by id)', () {
    test('load populates result for given id', () async {
      final fake = _FakeRepo(_result());
      final controller = ExplorerResultsController(
        repository: fake,
        cancelToken: CancelToken(),
        explorerId: 'exp1',
      );
      await controller.load();
      expect(fake.lastId, 'exp1');
      expect(controller.state.status, ExplorerResultsStatus.loaded);
      expect(controller.state.result?.transactions, hasLength(1));
      expect(
        controller.state.result?.transactions.first.merchant,
        'Food',
      );
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo(this._seeded) : super(Dio());

  final TransactionListOut _seeded;
  String? lastId;

  @override
  Future<TransactionListOut> fetchExplorerResults(
    String id, {
    CancelToken? cancelToken,
  }) async {
    lastId = id;
    return _seeded;
  }
}
