import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/budget_progress_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

/// Minimal in-memory fake repository for controller tests — avoids Dio.
class _FakeRepo extends ExpensesRepository {
  _FakeRepo({this.progressToReturn, this.throwOnFetch})
    : super(Dio());

  final BudgetProgressOut? progressToReturn;
  final Object? throwOnFetch;

  int fetchCount = 0;

  @override
  Future<BudgetProgressOut> fetchBudgetProgress(
    String id, {
    CancelToken? cancelToken,
  }) async {
    fetchCount++;
    if (throwOnFetch != null) throw throwOnFetch!;
    return progressToReturn ??
        BudgetProgressOut(
          spent: '0',
          limit: '100',
          percent: 0,
          remaining: '100',
          currency: 'EUR',
          periodStart: '1704067200000',
          periodEnd: '1706745600000',
        );
  }
}

void main() {
  group('BudgetProgressState', () {
    test('initial state is loading with no progress + null error', () {
      const s = BudgetProgressState.initial();
      expect(s.status, BudgetProgressStatus.loading);
      expect(s.progress, isNull);
      expect(s.error, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = BudgetProgressState.initial();
      final p = BudgetProgressOut(
        spent: '50',
        limit: '100',
        percent: 50,
        remaining: '50',
        currency: 'EUR',
        periodStart: '1704067200000',
        periodEnd: '1706745600000',
      );
      final next = s.copyWith(
        status: BudgetProgressStatus.loaded,
        progress: p,
      );
      expect(next.status, BudgetProgressStatus.loaded);
      expect(next.progress, p);
      expect(next.error, isNull);
    });
  });

  group('BudgetProgressController (family by id)', () {
    test('load populates progress for given budget id', () async {
      final p = BudgetProgressOut(
        spent: '80',
        limit: '200',
        percent: 40,
        remaining: '120',
        currency: 'USD',
        periodStart: '1704067200000',
        periodEnd: '1706745600000',
      );
      final repo = _FakeRepo(progressToReturn: p);
      final controller = BudgetProgressController(
        repository: repo,
        budgetId: 'b1',
        cancelToken: CancelToken(),
      );
      await controller.load();
      expect(controller.state.status, BudgetProgressStatus.loaded);
      expect(controller.state.progress?.percent, 40);
      expect(controller.state.progress?.currency, 'USD');
      expect(repo.fetchCount, 1);
    });

    test('load surfaces error on repo throw', () async {
      final repo = _FakeRepo(throwOnFetch: StateError('boom'));
      final controller = BudgetProgressController(
        repository: repo,
        budgetId: 'b2',
        cancelToken: CancelToken(),
      );
      await controller.load();
      expect(controller.state.status, BudgetProgressStatus.error);
      expect(controller.state.progress, isNull);
      expect(controller.state.error, isA<StateError>());
    });
  });
}