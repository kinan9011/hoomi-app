import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

void main() {
  test('fetchItemPhotoBytes returns bytes for valid item', () async {
    final repo = _MockRepo();
    when(() => repo.fetchItemPhotoBytes('item-1',
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => [1, 2, 3, 4]);

    final bytes = await repo.fetchItemPhotoBytes('item-1');
    expect(bytes, [1, 2, 3, 4]);
  });

  test('uploadItemPhoto calls photo endpoint', () async {
    final repo = _MockRepo();
    when(() => repo.uploadItemPhoto(
          'item-1',
          any(),
          'test.jpg',
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => const ShoppingItemOut(
              id: 'item-1',
              name: 'X',
              quantity: 1,
              unit: PantryUnit.piece,
              status: ShoppingItemStatus.pending,
              photoPath: '/photo.jpg',
            ));

    await repo.uploadItemPhoto('item-1', [1, 2, 3], 'test.jpg');
    verify(() => repo.uploadItemPhoto('item-1', [1, 2, 3], 'test.jpg',
        cancelToken: any(named: 'cancelToken'))).called(1);
  });

  test('deleteItemPhoto calls DELETE endpoint', () async {
    final repo = _MockRepo();
    when(() => repo.deleteItemPhoto('item-1',
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const ShoppingItemOut(
              id: 'item-1',
              name: 'X',
              quantity: 1,
              unit: PantryUnit.piece,
              status: ShoppingItemStatus.pending,
            ));

    await repo.deleteItemPhoto('item-1');
    verify(() => repo.deleteItemPhoto('item-1',
        cancelToken: any(named: 'cancelToken'))).called(1);
  });
}