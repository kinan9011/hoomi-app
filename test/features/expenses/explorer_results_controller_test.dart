import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/explorer_results_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  AmountsQueryRow makeRow({
    required String id,
    required String name,
    String net = '0',
    int count = 0,
  }) {
    return AmountsQueryRow(
      dimensionId: id,
      dimensionName: name,
      totalIncome: '0',
      totalExpense: '0',
      net: net,
      transactionCount: count,
    );
  }

  group('ExplorerResultsState', () {
    test('initial has empty rows + idle status', () {
      const s = ExplorerResultsState.initial();
      expect(s.status, ExplorerResultsStatus.idle);
      expect(s.rows, isEmpty);
      expect(s.error, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = ExplorerResultsState.initial();
      final next = s.copyWith(status: ExplorerResultsStatus.loading);
      expect(next.status, ExplorerResultsStatus.loading);
      expect(next.rows, s.rows);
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
    test('load populates rows for given id', () async {
      final fake = _FakeRepo();
      final controller = ExplorerResultsController(
        repository: fake,
        cancelToken: CancelToken(),
        explorerId: 'exp1',
      );
      await controller.load();
      expect(fake.lastId, 'exp1');
      expect(controller.state.status, ExplorerResultsStatus.loaded);
      expect(controller.state.rows, hasLength(1));
      expect(controller.state.rows.first.dimensionName, 'Food');
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());

  String? lastId;

  @override
  Future<List<AmountsQueryRow>> fetchExplorerResults(
    String id, {
    CancelToken? cancelToken,
  }) async {
    lastId = id;
    return [
      AmountsQueryRow(
        dimensionId: 'd1',
        dimensionName: 'Food',
        totalIncome: '0',
        totalExpense: '100',
        net: '-100',
        transactionCount: 3,
      ),
    ];
  }
}
