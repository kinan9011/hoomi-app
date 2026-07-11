import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/data/food_audit_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements FoodRepository {}

ProviderContainer _makeContainer(FoodRepository repo) {
  final container = ProviderContainer(overrides: [
    foodRepositoryProvider.overrideWithValue(repo),
  ]);
  // Keep the autoDispose provider alive for the duration of the test.
  container.listen(foodAuditControllerProvider, (_, __) {});
  return container;
}

void main() {
  setUpAll(() {
    registerFallbackValue(const FoodAuditLogQuery());
  });

  test('load() sets entries from first page', () async {
    final repo = _MockRepo();
    when(() => repo.fetchAuditLog(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => FoodAuditLogPaginatedResult(
              entries: const [
                FoodAuditLogOut(
                  id: 'a1',
                  itemName: 'Olive oil',
                  categoryName: 'Pantry',
                  locationName: 'Kitchen',
                  action: 'consumed',
                  quantity: 1,
                  unit: PantryUnit.liter,
                ),
              ],
              total: 1,
            ));

    final container = _makeContainer(repo);
    addTearDown(container.dispose);

    // Wait for initial load to complete.
    await Future<void>.delayed(const Duration(milliseconds: 100));
    final raw = container.read(foodAuditControllerProvider);
    expect(raw.entries.length, 1);
    expect(raw.total, 1);
  });

  test('loadMore appends entries and stops at end', () async {
    final repo = _MockRepo();
    var callCount = 0;
    when(() => repo.fetchAuditLog(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async {
      callCount++;
      if (callCount == 1) {
        return FoodAuditLogPaginatedResult(
          entries: List.generate(
            20,
            (i) => FoodAuditLogOut(
              id: 'a$i',
              itemName: 'Item $i',
              categoryName: 'Cat',
              locationName: 'Loc',
              action: 'added',
              quantity: 1,
              unit: PantryUnit.piece,
            ),
          ),
          total: 40,
        );
      }
      return FoodAuditLogPaginatedResult(
        entries: List.generate(
          20,
          (i) => FoodAuditLogOut(
            id: 'b$i',
            itemName: 'Item ${20 + i}',
            categoryName: 'Cat',
            locationName: 'Loc',
            action: 'added',
            quantity: 1,
            unit: PantryUnit.piece,
          ),
        ),
        total: 40,
      );
    });

    final container = _makeContainer(repo);
    addTearDown(container.dispose);

    await Future<void>.delayed(const Duration(milliseconds: 100));
    await container.read(foodAuditControllerProvider.notifier).loadMore();
    await Future<void>.delayed(const Duration(milliseconds: 100));
    final state = container.read(foodAuditControllerProvider);
    expect(state.entries.length, 40);
    expect(state.hasMore, false);
  });
}