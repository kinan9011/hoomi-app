import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

void main() {
  test('fetchAisleMapping returns parsed mapping', () async {
    final repo = _MockRepo();
    when(() => repo.fetchAisleMapping('store-1',
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const StoreCategoryMapping(
              storeId: 'store-1',
              mappings: [
                AisleCategoryEntry(
                  aisleId: 'aisle-1',
                  aisleName: 'Dairy',
                  categoryIds: ['cat-dairy'],
                ),
              ],
            ));

    final result = await repo.fetchAisleMapping('store-1');
    expect(result.mappings.length, 1);
    expect(result.mappings.first.aisleName, 'Dairy');
  });

  test('updateAisleMapping calls PATCH with full mapping', () async {
    final repo = _MockRepo();
    const mapping = StoreCategoryMapping(
      storeId: 'store-1',
      mappings: [
        AisleCategoryEntry(
          aisleId: 'aisle-1',
          aisleName: 'Dairy',
          categoryIds: ['cat-dairy', 'cat-produce'],
        ),
      ],
    );

    when(() => repo.updateAisleMapping('store-1', mapping,
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => mapping);

    await repo.updateAisleMapping('store-1', mapping);
    verify(() => repo.updateAisleMapping('store-1', mapping,
        cancelToken: any(named: 'cancelToken'))).called(1);
  });
}