import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_detail_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart'
    show ShoppingMutationStatus;
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

const _list = ShoppingListOut(
  id: 'list-1',
  name: 'Weekly',
  status: ShoppingListStatus.active,
  defaultCategory: 'supplies',
  budget: 5000,
);

const _milk = ShoppingItemOut(
  id: 'milk',
  name: 'Milk',
  quantity: 2,
  unit: 'liters',
  checked: false,
  notes: 'low fat',
  estimatedPrice: 199,
  foodItem: ShoppingFoodItemSummary(
    id: 'food-1',
    name: 'Milk',
    quantity: 1,
    unit: 'liters',
  ),
);

const _bread = ShoppingItemOut(
  id: 'bread',
  name: 'Bread',
  quantity: 1,
  unit: 'pieces',
  checked: true,
  actualPrice: 349,
  actualQuantity: 1,
  stores: [StoreOut(id: 'store-1', name: 'Corner')],
);

void main() {
  late _MockRepo repo;
  late List<ShoppingItemOut> serverItems;

  setUpAll(() {
    registerFallbackValue(
      const ShoppingItemCreate(name: '', quantity: 1, unit: ''),
    );
    registerFallbackValue(const ShoppingItemUpdate());
    registerFallbackValue(const ShoppingListUpdate());
    registerFallbackValue(const ShoppingListCreate(name: ''));
  });

  setUp(() {
    repo = _MockRepo();
    serverItems = [_milk, _bread];
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _list);
    when(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => List.of(serverItems));
  });

  Future<(ProviderContainer, ShoppingDetailController)> loaded({
    Stream<ShoppingSSEEvent>? sse,
  }) async {
    final container = ProviderContainer(
      overrides: [
        shoppingRepositoryProvider.overrideWithValue(repo),
        shoppingSSEProvider(
          'list-1',
        ).overrideWith((ref) => sse ?? const Stream.empty()),
      ],
    );
    addTearDown(container.dispose);
    final sub = container.listen(
      shoppingDetailControllerProvider('list-1'),
      (_, _) {},
    );
    addTearDown(sub.close);
    await pumpEventQueue();
    final controller = container.read(
      shoppingDetailControllerProvider('list-1').notifier,
    );
    expect(controller.state.status, ShoppingDetailStatus.loaded);
    return (container, controller);
  }

  final serverError = DioException(
    requestOptions: RequestOptions(path: '/x'),
    type: DioExceptionType.badResponse,
  );

  group('item mutations report failures instead of swallowing them', () {
    test('addItem returns false and sets failure when the API fails', () async {
      final (_, controller) = await loaded();
      when(
        () =>
            repo.addItem(any(), any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(serverError);

      final ok = await controller.addItem(
        const ShoppingItemCreate(name: 'Eggs', quantity: 1, unit: 'pieces'),
      );

      expect(ok, isFalse);
      expect(
        controller.state.itemMutationStatus,
        ShoppingMutationStatus.failure,
      );
    });

    test('addItem returns true and shows the new item', () async {
      final (_, controller) = await loaded();
      const eggs = ShoppingItemOut(
        id: 'eggs',
        name: 'Eggs',
        quantity: 1,
        unit: 'pieces',
        checked: false,
      );
      when(
        () =>
            repo.addItem(any(), any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {
        serverItems.add(eggs);
        return eggs;
      });

      expect(
        await controller.addItem(
          const ShoppingItemCreate(name: 'Eggs', quantity: 1, unit: 'pieces'),
        ),
        isTrue,
      );
      expect(controller.state.items.map((i) => i.id), contains('eggs'));
    });
  });

  test('removeItem drops the row at once and restores it on failure', () async {
    final (_, controller) = await loaded();
    final gate = Completer<void>();
    when(
      () => repo.deleteItem(
        'list-1',
        'milk',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {
      await gate.future;
      throw serverError;
    });

    final future = controller.removeItem('milk');
    expect(
      controller.state.items.map((i) => i.id),
      isNot(contains('milk')),
      reason: 'optimistic removal happens synchronously',
    );

    gate.complete();
    expect(await future, isFalse);
    expect(controller.state.items.first.id, 'milk', reason: 'rolled back');
  });

  test(
    'failed toggle restores the previous checked state even if the reload fails too',
    () async {
      final (_, controller) = await loaded();
      when(
        () => repo.toggleItem(
          'list-1',
          'milk',
          checked: any(named: 'checked'),
          actualQuantity: any(named: 'actualQuantity'),
          actualPrice: any(named: 'actualPrice'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(serverError);
      when(
        () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(serverError);

      final ok = await controller.toggleItemChecked(
        'milk',
        ShoppingItemStatus.checked,
      );
      await pumpEventQueue();

      expect(ok, isFalse);
      expect(
        controller.state.items.firstWhere((i) => i.id == 'milk').checked,
        isFalse,
      );
    },
  );

  test(
    'toggle is skipped when the item already has the wanted state',
    () async {
      final (_, controller) = await loaded();

      final ok = await controller.toggleItemChecked(
        'bread',
        ShoppingItemStatus.checked,
      );

      expect(ok, isTrue);
      verifyNever(
        () => repo.toggleItem(
          any(),
          any(),
          checked: any(named: 'checked'),
          actualQuantity: any(named: 'actualQuantity'),
          actualPrice: any(named: 'actualPrice'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    },
  );

  test(
    'recording actuals on a checked item updates it without toggling back',
    () async {
      final (_, controller) = await loaded();
      when(
        () => repo.updateItem(
          'list-1',
          'bread',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _bread);

      final ok = await controller.toggleItemChecked(
        'bread',
        ShoppingItemStatus.checked,
        actualPrice: 299,
      );

      expect(ok, isTrue);
      final sent =
          verify(
                () => repo.updateItem(
                  'list-1',
                  'bread',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as ShoppingItemUpdate;
      expect(sent.actualPrice, 299);
      expect(sent.actualQuantity, 1, reason: 'kept, not cleared');
      expect(sent.storeIds, ['store-1']);
      verifyNever(
        () => repo.toggleItem(
          any(),
          any(),
          checked: any(named: 'checked'),
          actualQuantity: any(named: 'actualQuantity'),
          actualPrice: any(named: 'actualPrice'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    },
  );

  test('shoppingItemUpdateFrom echoes every column the PUT replaces', () {
    final json = shoppingItemUpdateFrom(_bread).toJson();
    expect(json['name'], 'Bread');
    expect(json['quantity'], 1);
    expect(json['unit'], 'pieces');
    expect(json['actualPrice'], 349);
    expect(json['actualQuantity'], 1);
    expect(json['storeIds'], ['store-1']);

    final linked = shoppingItemUpdateFrom(_milk).toJson();
    expect(linked['foodItemId'], 'food-1');
    expect(linked['estimatedPrice'], 199);
    expect(linked['notes'], 'low fat');
  });

  test('a second mutation for a busy item is refused', () async {
    final (_, controller) = await loaded();
    final gate = Completer<ShoppingItemOut>();
    when(
      () => repo.toggleItem(
        'list-1',
        'milk',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => gate.future);

    final first = controller.toggleItemChecked(
      'milk',
      ShoppingItemStatus.checked,
    );
    expect(controller.isItemBusy('milk'), isTrue);
    expect(await controller.removeItem('milk'), isFalse);

    gate.complete(_milk.copyWith(checked: true));
    expect(await first, isTrue);
    expect(controller.isItemBusy('milk'), isFalse);
  });

  test('checkItems toggles only unchecked items and reloads once', () async {
    final (_, controller) = await loaded();
    when(
      () => repo.toggleItem(
        any(),
        any(),
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _milk.copyWith(checked: true));
    clearInteractions(repo);

    expect(await controller.checkItems(['milk', 'bread']), isTrue);

    verify(
      () => repo.toggleItem(
        'list-1',
        'milk',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verifyNever(
      () => repo.toggleItem(
        'list-1',
        'bread',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
    verify(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('updateList sends the full list payload', () async {
    final (_, controller) = await loaded();
    when(
      () => repo.updateList(
        'list-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _list.copyWith(name: 'Renamed'));

    await controller.updateList(
      name: 'Renamed',
      description: 'Sat',
      budget: 1000,
    );

    final sent =
        verify(
              () => repo.updateList(
                'list-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ShoppingListUpdate;
    expect(sent.toJson(), {
      'name': 'Renamed',
      'description': 'Sat',
      'defaultCategory': 'supplies',
      'budget': 1000,
    });
    expect(controller.state.list?.name, 'Renamed');
  });

  test('deleteList returns false when the API fails', () async {
    final (_, controller) = await loaded();
    when(
      () => repo.deleteList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(serverError);

    expect(await controller.deleteList(), isFalse);
    expect(controller.state.deleteStatus, ShoppingMutationStatus.failure);
    expect(controller.state.list, isNotNull);
  });

  test('moveItemsToNewList creates the list and moves each item', () async {
    final (_, controller) = await loaded();
    when(
      () => repo.createList(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const ShoppingListOut(
        id: 'list-2',
        name: 'Weekly (continued)',
        status: ShoppingListStatus.active,
      ),
    );
    when(
      () => repo.moveItem(any(), any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _milk);

    final created = await controller.moveItemsToNewList([
      'milk',
    ], 'Weekly (continued)');

    expect(created.id, 'list-2');
    final request =
        verify(
              () => repo.createList(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ShoppingListCreate;
    expect(request.defaultCategory, 'supplies');
    verify(
      () => repo.moveItem(
        'milk',
        'list-2',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test(
    'restoreItem re-creates the item and re-checks it with actuals',
    () async {
      final (_, controller) = await loaded();
      when(
        () => repo.addItem(
          'list-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _bread.copyWith(id: 'bread-2', checked: false));
      when(
        () => repo.toggleItem(
          any(),
          any(),
          checked: any(named: 'checked'),
          actualQuantity: any(named: 'actualQuantity'),
          actualPrice: any(named: 'actualPrice'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _bread);

      expect(
        await controller.restoreItem(_bread),
        ShoppingItemRestore.restored,
      );

      final create =
          verify(
                () => repo.addItem(
                  'list-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as ShoppingItemCreate;
      expect(create.storeIds, ['store-1']);
      verify(
        () => repo.toggleItem(
          'list-1',
          'bread-2',
          checked: any(named: 'checked'),
          actualQuantity: 1,
          actualPrice: 349,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    },
  );

  group('delete + undo of an item with a photo', () {
    const photoBytes = [1, 2, 3];
    final withPhoto = _milk.copyWith(photoPath: 'shopping/milk.png');

    setUp(() {
      serverItems = [withPhoto, _bread];
      when(
        () => repo.deleteItem(
          'list-1',
          'milk',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => repo.addItem(
          'list-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _milk.copyWith(id: 'milk-2'));
    });

    void stubUpload() {
      when(
        () => repo.uploadItemPhoto(
          any(),
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _milk.copyWith(id: 'milk-2'));
    }

    test(
      'fetches the photo before deleting and re-uploads it on undo',
      () async {
        final (_, controller) = await loaded();
        when(
          () => repo.fetchItemPhotoBytes(
            'milk',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => photoBytes);
        stubUpload();

        expect(await controller.removeItem('milk'), isTrue);
        verifyInOrder([
          () => repo.fetchItemPhotoBytes(
            'milk',
            cancelToken: any(named: 'cancelToken'),
          ),
          () => repo.deleteItem(
            'list-1',
            'milk',
            cancelToken: any(named: 'cancelToken'),
          ),
        ]);

        expect(
          await controller.restoreItem(withPhoto),
          ShoppingItemRestore.restored,
        );
        final create =
            verify(
                  () => repo.addItem(
                    'list-1',
                    captureAny(),
                    cancelToken: any(named: 'cancelToken'),
                  ),
                ).captured.single
                as ShoppingItemCreate;
        expect(create.notes, 'low fat');
        expect(create.estimatedPrice, 199);
        expect(create.foodItemId, 'food-1');
        verify(
          () => repo.uploadItemPhoto(
            'milk-2',
            photoBytes,
            'milk.png',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'restores the item without the photo when its bytes were lost',
      () async {
        final (_, controller) = await loaded();
        when(
          () => repo.fetchItemPhotoBytes(
            'milk',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(serverError);

        expect(await controller.removeItem('milk'), isTrue);
        expect(
          await controller.restoreItem(withPhoto),
          ShoppingItemRestore.restoredWithoutPhoto,
        );
        verify(
          () => repo.addItem(
            'list-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        verifyNever(
          () => repo.uploadItemPhoto(
            any(),
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
      },
    );
  });

  test('SSE reconnect after a drop resyncs the list once', () async {
    final sse = StreamController<ShoppingSSEEvent>();
    addTearDown(sse.close);
    final (_, controller) = await loaded(sse: sse.stream);

    sse.add(
      const ShoppingSSEEvent(
        type: ShoppingSSEEventType.connectionCount,
        count: 1,
      ),
    );
    await pumpEventQueue();
    clearInteractions(repo);

    sse.add(const ShoppingSSEEvent(type: ShoppingSSEEventType.connectionLost));
    sse.add(
      const ShoppingSSEEvent(
        type: ShoppingSSEEventType.connectionCount,
        count: 2,
      ),
    );
    await pumpEventQueue();

    expect(controller.state.isSseConnected, isTrue);
    expect(controller.state.connectedUsers, 2);
    verify(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });
}
