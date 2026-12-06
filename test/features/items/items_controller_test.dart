import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;
  late ItemsController controller;

  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
    registerFallbackValue(
      const BulkEditRequest(
        itemIds: <String>[],
        action: BulkEditAction.setLocation,
        value: '',
      ),
    );
  });

  final items = [
    ItemSummary(
      id: 'item-1',
      assetId: 'A-101',
      name: 'Workshop Lamp',
      quantity: 2,
      purchasePrice: 45,
      insuranceValue: 80,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      location: const ItemLocationSummary(id: 'location-1', name: 'Garage'),
      tags: const [ItemTagSummary(id: 'tag-1', name: 'Lighting')],
    ),
    ItemSummary(
      id: 'item-2',
      assetId: 'A-102',
      name: 'Bin',
      quantity: 1,
      purchasePrice: 20,
      insuranceValue: 25,
      createdAt: DateTime.parse('2026-05-03T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-04T09:45:00.000Z'),
    ),
  ];

  setUp(() {
    repository = _MockItemsRepository();
    controller = ItemsController(
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  test('load fetches first page with default page size 25', () async {
    when(
      () =>
          repository.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
    );

    await controller.load();

    final captured =
        verify(
              () => repository.fetchItems(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ItemsQuery;
    expect(captured.page, 1);
    expect(captured.pageSize, 25);
    expect(controller.state.status, ItemsStatus.loaded);
  });

  test('updateSearch debounces and uses backend q parameter state', () async {
    when(
      () =>
          repository.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async =>
          ItemsPage(page: 1, pageSize: 25, total: 1, items: [items.first]),
    );

    controller.updateSearch('lamp');
    await Future<void>.delayed(const Duration(milliseconds: 400));

    final captured =
        verify(
              () => repository.fetchItems(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ItemsQuery;
    expect(captured.search, 'lamp');
    expect(captured.page, 1);
  });

  test(
    'applySort resets page 1 and sorts loaded valueHigh in controller',
    () async {
      when(
        () => repository.fetchItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
      );

      await controller.applySort(ItemsSort.valueHigh);

      expect(controller.state.query.page, 1);
      expect(controller.state.items.first.id, 'item-1');
    },
  );

  test(
    'loadMore appends and append failure preserves existing items',
    () async {
      when(
        () => repository.fetchItems(
          const ItemsQuery(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemsPage(page: 1, pageSize: 25, total: 4, items: items),
      );
      when(
        () => repository.fetchItems(
          const ItemsQuery(page: 2),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemsPage(
          page: 2,
          pageSize: 25,
          total: 4,
          items: [
            ItemSummary(
              id: 'item-3',
              assetId: 'A-103',
              name: 'Shelf',
              quantity: 1,
              createdAt: DateTime.parse('2026-05-05T08:30:00.000Z'),
              updatedAt: DateTime.parse('2026-05-06T09:45:00.000Z'),
            ),
          ],
        ),
      );

      await controller.load();
      await controller.loadMore();

      expect(controller.state.items, hasLength(3));

      when(
        () => repository.fetchItems(
          const ItemsQuery(page: 3),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NetworkException(message: 'offline'));

      await controller.loadMore();

      expect(controller.state.items, hasLength(3));
      expect(controller.state.appendError, isA<NetworkException>());
    },
  );

  test('refresh preserves prior loaded data while refreshing', () async {
    when(
      () =>
          repository.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
    );
    await controller.load();

    final completer = Completer<ItemsPage>();
    when(
      () =>
          repository.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => completer.future);

    final refreshFuture = controller.refresh();
    await Future<void>.delayed(Duration.zero);

    expect(controller.state.isRefreshing, isTrue);
    expect(controller.state.items, isNotEmpty);

    completer.complete(
      ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
    );
    await refreshFuture;

    expect(controller.state.isRefreshing, isFalse);
  });

  test(
    'selection and successful bulk edit clear selected IDs and refresh',
    () async {
      when(
        () => repository.fetchItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
      );
      when(
        () =>
            repository.bulkEdit(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const BulkEditResult(updated: 2));

      await controller.load();
      controller.enterSelection('item-1');
      controller.toggleSelection('item-2');

      await controller.applyBulkEdit(BulkEditAction.addTags, 'tag-1,tag-2');

      expect(controller.state.selectedItemIds, isEmpty);
      expect(controller.state.bulkEditStatus, BulkEditStatus.success);
      verify(
        () =>
            repository.bulkEdit(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);
    },
  );

  test(
    'refreshAfterItemMutation reloads page 1 and prunes missing selected ids',
    () async {
      when(
        () => repository.fetchItems(
          const ItemsQuery(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
      );
      await controller.load();

      controller.enterSelection('item-1');
      controller.toggleSelection('item-2');

      when(
        () => repository.fetchItems(
          const ItemsQuery(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            ItemsPage(page: 1, pageSize: 25, total: 1, items: [items.first]),
      );

      await controller.refreshAfterItemMutation();

      expect(controller.state.query.page, 1);
      expect(controller.state.items, hasLength(1));
      expect(controller.state.selectedItemIds, {'item-1'});
    },
  );

  test(
    'invalid set_field bulk edit fails before repository submission',
    () async {
      controller.enterSelection('item-1');

      await controller.applyBulkEdit(BulkEditAction.setField, 'price:3');

      expect(controller.state.bulkEditStatus, BulkEditStatus.failure);
      verifyNever(
        () =>
            repository.bulkEdit(any(), cancelToken: any(named: 'cancelToken')),
      );
    },
  );

  ItemSummary item(String id) => ItemSummary(
    id: id,
    assetId: 'A-$id',
    name: 'Item $id',
    quantity: 1,
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
  );

  test('loadMore drops rows already shown (offset shift)', () async {
    when(
      () => repository.fetchItems(
        const ItemsQuery(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 4, items: items),
    );
    when(
      () => repository.fetchItems(
        const ItemsQuery(page: 2),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => ItemsPage(
        page: 2,
        pageSize: 25,
        total: 4,
        items: [items.last, item('item-3')],
      ),
    );

    await controller.load();
    await controller.loadMore();

    expect(controller.state.items.map((i) => i.id), [
      'item-1',
      'item-2',
      'item-3',
    ]);
  });

  test('a page for the old query is not appended after a new search', () async {
    when(
      () => repository.fetchItems(
        const ItemsQuery(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 4, items: items),
    );
    final page2 = Completer<ItemsPage>();
    when(
      () => repository.fetchItems(
        const ItemsQuery(page: 2),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => page2.future);
    when(
      () => repository.fetchItems(
        const ItemsQuery(sort: ItemsSort.name),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async =>
          ItemsPage(page: 1, pageSize: 25, total: 1, items: [item('n-1')]),
    );

    await controller.load();
    final pending = controller.loadMore();
    await controller.applySort(ItemsSort.name);
    page2.complete(
      ItemsPage(page: 2, pageSize: 25, total: 4, items: [item('stale')]),
    );
    await pending;

    expect(controller.state.items.map((i) => i.id), ['n-1']);
    expect(controller.state.isLoadingMore, isFalse);
    expect(controller.state.query.page, 1);
  });

  test('refreshAfterItemMutation keeps the loaded page depth', () async {
    when(
      () => repository.fetchItems(
        const ItemsQuery(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 30, items: items),
    );
    when(
      () => repository.fetchItems(
        const ItemsQuery(page: 2),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async =>
          ItemsPage(page: 2, pageSize: 25, total: 30, items: [item('item-3')]),
    );
    when(
      () => repository.fetchItems(
        const ItemsQuery(pageSize: 50),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => ItemsPage(
        page: 1,
        pageSize: 50,
        total: 30,
        items: [...items, item('item-3'), item('item-4')],
      ),
    );

    await controller.load();
    await controller.loadMore();
    await controller.refreshAfterItemMutation();

    expect(controller.state.items, hasLength(4));
    expect(controller.state.query.page, 2);
    expect(controller.state.query.pageSize, 25);
  });

  test('set_field quantity must be a whole non-negative number', () async {
    controller.enterSelection('item-1');

    for (final value in ['quantity:2.5', 'quantity:-1', 'quantity:']) {
      await controller.applyBulkEdit(BulkEditAction.setField, value);
      expect(controller.state.bulkEditStatus, BulkEditStatus.failure);
    }
    verifyNever(
      () => repository.bulkEdit(any(), cancelToken: any(named: 'cancelToken')),
    );
  });

  test('selectAll selects every loaded item', () async {
    when(
      () => repository.fetchItems(
        const ItemsQuery(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
    );
    await controller.load();

    controller.selectAll();

    expect(controller.state.selectedItemIds, {'item-1', 'item-2'});
  });

  test(
    'deleteSelected is one bulk delete; unmatched ids stay selected',
    () async {
      var fetches = 0;
      when(
        () => repository.fetchItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        fetches++;
        // After the delete only item-2 is still listed.
        final rows = fetches == 1 ? items : items.skip(1).toList();
        return ItemsPage(
          page: 1,
          pageSize: 25,
          total: rows.length,
          items: rows,
        );
      });
      when(
        () =>
            repository.bulkEdit(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const BulkEditResult(updated: 1, requested: 2));
      await controller.load();
      controller.selectAll();

      final result = await controller.deleteSelected();

      final sent =
          verify(
                () => repository.bulkEdit(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as BulkEditRequest;
      expect(sent.action, BulkEditAction.delete);
      expect(sent.itemIds, ['item-1', 'item-2']);
      verifyNever(
        () => repository.deleteItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
      expect(result.deleted, 1);
      expect(result.failed, 1);
      expect(controller.state.selectedItemIds, {'item-2'});
      expect(controller.state.bulkEditStatus, BulkEditStatus.idle);
    },
  );

  test('a tag.mutation WS event refreshes the list in place', () async {
    when(
      () =>
          repository.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
    );
    final events = StreamController<WsEvent>.broadcast();
    addTearDown(events.close);
    final container = ProviderContainer(
      overrides: [
        itemsRepositoryProvider.overrideWithValue(repository),
        wsEventStreamProvider.overrideWith((ref) => events.stream),
      ],
    );
    addTearDown(container.dispose);
    container.listen(itemsControllerProvider, (_, _) {});
    await pumpEventQueue();
    clearInteractions(repository);

    events.add(const WsEvent.tagMutated());
    await pumpEventQueue();
    // Debounced (400 ms) so bursts coalesce.
    await Future<void>.delayed(const Duration(milliseconds: 450));
    await pumpEventQueue();

    verify(
      () =>
          repository.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });
}
