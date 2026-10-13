import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_detail_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

/// The list-level steps behind "Complete list", run through the real
/// [ShoppingDetailController]; only the repository is mocked.

class _MockRepo extends Mock implements ShoppingRepository {}

const _list = ShoppingListOut(
  id: 'list-1',
  name: 'Test',
  status: ShoppingListStatus.active,
);

const _loose = ShoppingItemOut(
  id: 'item-1',
  name: 'Loose item',
  quantity: 1,
  unit: 'pieces',
  checked: false,
);

void main() {
  late _MockRepo repo;
  late ShoppingListOut serverList;
  late List<ShoppingItemOut> serverItems;
  late ShoppingDetailController controller;

  setUp(() async {
    repo = _MockRepo();
    serverList = _list;
    serverItems = [_loose];
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => serverList);
    when(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => List.of(serverItems));

    controller = ShoppingDetailController(
      listId: 'list-1',
      repository: repo,
      cancelToken: CancelToken(),
    );
    addTearDown(controller.dispose);
    await controller.load();
    clearInteractions(repo);
  });

  test(
    'completeList forwards the review actions and reloads the list',
    () async {
      when(
        () => repo.completeList(
          'list-1',
          request: any(named: 'request'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        serverList = _list.copyWith(status: ShoppingListStatus.completed);
        return serverList;
      });
      const request = CompleteListRequest(
        itemActions: [
          CompleteItemAction(shoppingItemId: 'item-1', action: 'add_new'),
        ],
      );

      final result = await controller.completeList(request: request);

      expect(result.status, ShoppingListStatus.completed);
      verify(
        () => repo.completeList(
          'list-1',
          request: request,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(controller.state.list?.status, ShoppingListStatus.completed);
    },
  );

  test('a failed completeList throws and keeps the list active', () async {
    when(
      () => repo.completeList(
        'list-1',
        request: any(named: 'request'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('offline'));

    await expectLater(controller.completeList(), throwsException);
    expect(controller.state.list?.status, ShoppingListStatus.active);
  });

  test('loadUnlinkedItems asks for this list', () async {
    when(
      () => repo.fetchUnlinkedItems(
        'list-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const [_loose]);

    expect(await controller.loadUnlinkedItems(), [_loose]);
  });

  test(
    'moveItemTo drops the item at once and restores it on failure',
    () async {
      when(
        () => repo.moveItem(
          'item-1',
          'list-2',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('offline'));

      final future = controller.moveItemTo('item-1', 'list-2');
      expect(controller.state.items, isEmpty);

      expect(await future, isFalse);
      expect(controller.state.items.single.id, 'item-1');
    },
  );

  test('syncNewItems sends the picked ids and reloads', () async {
    when(
      () => repo.syncItems('list-1', [
        'a',
        'b',
      ], cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const SyncItemsResult(created: 2));

    expect((await controller.syncNewItems(['a', 'b'])).created, 2);

    verifyInOrder([
      () => repo.syncItems('list-1', [
        'a',
        'b',
      ], cancelToken: any(named: 'cancelToken')),
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ]);
  });
}
