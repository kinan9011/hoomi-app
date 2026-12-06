import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingAnalyticsRepository {}

void main() {
  test('spendingProvider forwards period and months', () async {
    final repo = _MockRepo();
    final container = ProviderContainer(
      overrides: [shoppingAnalyticsRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    when(
      () => repo.fetchSpending(
        period: 'week',
        months: 2,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const SpendingOverview());

    await container.read(spendingProvider((period: 'week', months: 2)).future);

    verify(
      () => repo.fetchSpending(
        period: 'week',
        months: 2,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('frequencyProvider forwards limit', () async {
    final repo = _MockRepo();
    final container = ProviderContainer(
      overrides: [shoppingAnalyticsRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    when(
      () => repo.fetchFrequency(
        limit: 10,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const FrequencyResult());

    await container.read(frequencyProvider(10).future);

    verify(
      () => repo.fetchFrequency(
        limit: 10,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('seasonalProvider forwards month', () async {
    final repo = _MockRepo();
    final container = ProviderContainer(
      overrides: [shoppingAnalyticsRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    when(
      () =>
          repo.fetchSeasonal(month: 7, cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const SeasonalResult());

    await container.read(seasonalProvider(7).future);

    verify(
      () =>
          repo.fetchSeasonal(month: 7, cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  group('chronologicalSpending', () {
    List<String> periods(List<SpendingPeriod> list) =>
        list.map((p) => p.period).toList();

    test('sorts the newest-first backend order oldest-first', () {
      final result = chronologicalSpending(const [
        SpendingPeriod(period: '2026-03', total: 3),
        SpendingPeriod(period: '2026-02', total: 2),
        SpendingPeriod(period: '2026-01', total: 1),
      ]);
      expect(periods(result), ['2026-01', '2026-02', '2026-03']);
    });

    test('fills missing months with zero totals across a year boundary', () {
      final result = chronologicalSpending(const [
        SpendingPeriod(period: '2026-02', total: 5),
        SpendingPeriod(period: '2025-11', total: 7),
      ]);
      expect(periods(result), ['2025-11', '2025-12', '2026-01', '2026-02']);
      expect(result.map((p) => p.total), [7, 0, 0, 5]);
    });

    test('fills missing ISO weeks, including week 53 years', () {
      final result = chronologicalSpending(const [
        SpendingPeriod(period: '2027-W01', total: 4),
        SpendingPeriod(period: '2026-W52', total: 2),
      ]);
      // 2026 has 53 ISO weeks.
      expect(periods(result), ['2026-W52', '2026-W53', '2027-W01']);
    });

    test('fills missing years', () {
      final result = chronologicalSpending(const [
        SpendingPeriod(period: '2026', total: 1),
        SpendingPeriod(period: '2024', total: 1),
      ]);
      expect(periods(result), ['2024', '2025', '2026']);
    });

    test('keeps a single point and unknown formats untouched', () {
      expect(
        periods(
          chronologicalSpending(const [
            SpendingPeriod(period: '2026-10', total: 1),
          ]),
        ),
        ['2026-10'],
      );
      expect(
        periods(
          chronologicalSpending(const [
            SpendingPeriod(period: 'b', total: 1),
            SpendingPeriod(period: 'a', total: 1),
          ]),
        ),
        ['a', 'b'],
      );
      expect(chronologicalSpending(const []), isEmpty);
    });
  });

  test('parseSpendingPeriod understands month, week and year keys', () {
    expect(parseSpendingPeriod('2026-10'), (year: 2026, month: 10, week: null));
    expect(parseSpendingPeriod('2026-W07'), (year: 2026, month: null, week: 7));
    expect(parseSpendingPeriod('2026'), (year: 2026, month: null, week: null));
    expect(parseSpendingPeriod('garbage'), isNull);
  });
}
