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
              budget: 0,
              estimatedTotal: 0,
              actualTotal: 0,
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
                unit: 'piece',
                checked: false,
              ),
            ]);

    when(() => repo.moveItem(itemId, targetListId,
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const ShoppingItemOut(
              id: itemId,
              name: 'Loose item',
              quantity: 1,
              unit: 'piece',
              checked: false,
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
                unit: 'piece',
                checked: false,
              ),
            ]);

    final result = await repo.fetchNewItems('list-1');
    expect(result.length, 1);
    expect(result.first.name, 'New item');
  });

  test('completeList forwards itemActions request payload', () async {
    final repo = _MockRepo();
    when(() => repo.completeList(
          'list-1',
          request: any(named: 'request'),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((inv) async {
      final req =
          inv.namedArguments[#request] as CompleteListRequest?;
      expect(req, isNotNull);
      expect(req!.itemActions.length, 1);
      expect(req.itemActions.first.shoppingItemId, 'a');
      expect(req.itemActions.first.action, 'add_new');
      return const ShoppingListOut(
        id: 'list-1',
        name: 'L',
        status: ShoppingListStatus.completed,
      );
    });

    final result = await repo.completeList(
      'list-1',
      request: CompleteListRequest(
        itemActions: [
          CompleteItemAction(shoppingItemId: 'a', action: 'add_new'),
        ],
      ),
    );
    expect(result.status, ShoppingListStatus.completed);
  });
}