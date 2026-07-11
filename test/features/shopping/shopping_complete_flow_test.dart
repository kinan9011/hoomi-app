import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

void main() {
  test('complete then load unlinked then move', () async {
    final repo = _MockRepo();
    const listId = 'list-1';
    const itemId = 'item-1';
    const targetListId = 'list-2';

    when(() => repo.completeList(listId,
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const ShoppingListOut(
              id: listId,
              name: 'Test',
              status: ShoppingListStatus.completed,
              itemCount: 0,
              checkedCount: 0,
            ));

    when(() => repo.fetchUnlinkedItems(listId,
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => [
              const ShoppingItemOut(
                id: itemId,
                name: 'Loose item',
                quantity: 1,
                unit: PantryUnit.piece,
                status: ShoppingItemStatus.pending,
              ),
            ]);

    when(() => repo.moveItem(itemId, targetListId,
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const ShoppingItemOut(
              id: itemId,
              name: 'Loose item',
              quantity: 1,
              unit: PantryUnit.piece,
              status: ShoppingItemStatus.pending,
              listId: targetListId,
            ));

    await repo.completeList(listId);
    final unlinked = await repo.fetchUnlinkedItems(listId);
    expect(unlinked.length, 1);
    await repo.moveItem(itemId, targetListId);
    verify(() => repo.moveItem(itemId, targetListId,
        cancelToken: any(named: 'cancelToken'))).called(1);
  });

  test('sync items with selected ids', () async {
    final repo = _MockRepo();
    when(() => repo.syncItems('list-1', ['a', 'b'],
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async {});

    await repo.syncItems('list-1', ['a', 'b']);
    verify(() => repo.syncItems('list-1', ['a', 'b'],
        cancelToken: any(named: 'cancelToken'))).called(1);
  });

  test('fetchNewItems returns list', () async {
    final repo = _MockRepo();
    when(() => repo.fetchNewItems('list-1',
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => [
              const ShoppingItemOut(
                id: 'a',
                name: 'New item',
                quantity: 1,
                unit: PantryUnit.piece,
                status: ShoppingItemStatus.pending,
              ),
            ]);

    final result = await repo.fetchNewItems('list-1');
    expect(result.length, 1);
    expect(result.first.name, 'New item');
  });
}