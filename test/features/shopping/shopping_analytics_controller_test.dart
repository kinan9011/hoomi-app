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
      overrides: [
        shoppingAnalyticsRepositoryProvider.overrideWithValue(repo),
      ],
    );
    addTearDown(container.dispose);

    when(() => repo.fetchSpending(
            period: 'week',
            months: 2,
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const SpendingOverview());

    await container.read(spendingProvider((period: 'week', months: 2)).future);

    verify(() => repo.fetchSpending(
          period: 'week',
          months: 2,
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });

  test('frequencyProvider forwards limit', () async {
    final repo = _MockRepo();
    final container = ProviderContainer(
      overrides: [
        shoppingAnalyticsRepositoryProvider.overrideWithValue(repo),
      ],
    );
    addTearDown(container.dispose);

    when(() => repo.fetchFrequency(
            limit: 10, cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const FrequencyResult());

    await container.read(frequencyProvider(10).future);

    verify(() => repo.fetchFrequency(
          limit: 10,
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });

  test('seasonalProvider forwards month', () async {
    final repo = _MockRepo();
    final container = ProviderContainer(
      overrides: [
        shoppingAnalyticsRepositoryProvider.overrideWithValue(repo),
      ],
    );
    addTearDown(container.dispose);

    when(() => repo.fetchSeasonal(
            month: 7, cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const SeasonalResult());

    await container.read(seasonalProvider(7).future);

    verify(() => repo.fetchSeasonal(
          month: 7,
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });
}
