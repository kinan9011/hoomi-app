import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements FoodRepository {}

void main() {
  test('checkWarnings returns refreshed list', () async {
    final repo = _MockRepo();
    when(() => repo.checkWarnings(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const [
              FoodWarningOut(
                id: 'w1',
                warningId: 'ext-1',
                title: 'Recall notice',
                detailUrl: 'https://example.com',
              ),
            ]);

    final result = await repo.checkWarnings();
    expect(result.length, 1);
    expect(result.first.title, 'Recall notice');
  });

  test('fetchExpiryStats returns counts', () async {
    final repo = _MockRepo();
    when(() => repo.fetchExpiryStats(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async =>
            const FoodExpiryStats(expiredCount: 2, expiringSoonCount: 5));

    final stats = await repo.fetchExpiryStats();
    expect(stats.expiredCount, 2);
    expect(stats.expiringSoonCount, 5);
  });

  test('fetchItemsByLocation returns LocationCount list', () async {
    final repo = _MockRepo();
    when(() => repo.fetchItemsByLocation(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const [
              LocationCount(
                locationId: 'loc-1',
                locationName: 'Kitchen',
                count: 12,
              ),
            ]);

    final result = await repo.fetchItemsByLocation();
    expect(result.length, 1);
    expect(result.first.locationName, 'Kitchen');
    expect(result.first.count, 12);
  });
}