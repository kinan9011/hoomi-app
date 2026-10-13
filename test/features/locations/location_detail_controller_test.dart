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
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _FakeLocationsRepository extends Fake implements LocationsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
    registerFallbackValue(const ItemDuplicateRequest());
    registerFallbackValue(const MaintenanceEntryCreate(name: 'x'));
    registerFallbackValue(
      const BulkEditRequest(
        itemIds: [],
        action: BulkEditAction.addTags,
        value: '',
      ),
    );
    SharedPreferences.setMockInitialValues({});
  });

  late _MockItemsRepository itemsRepo;
  late LocationDetailController controller;

  setUp(() {
    itemsRepo = _MockItemsRepository();
    controller = LocationDetailController(
      locationId: 'loc-1',
      repository: _FakeLocationsRepository(),
      itemsRepository: itemsRepo,
      cancelToken: CancelToken(),
    );
  });

  test('initial state locks query.locationIds to [locationId]', () {
    expect(controller.state.query.locationIds, ['loc-1']);
    expect(controller.state.viewMode, ItemsViewMode.grid);
    expect(controller.state.selectedItemIds, isEmpty);
    expect(controller.state.bulkProgress, isNull);
  });

  test('copyWith preserves query.locked locationIds invariant', () {
    final s = controller.state.copyWith(query: controller.state.query);
    expect(s.query.locationIds, ['loc-1']);
  });

  test(
    'copyWith enforces locked locationIds even when caller supplies different value',
    () {
      final s = controller.state.copyWith(
        query: controller.state.query.copyWith(locationIds: const ['evil-id']),
      );
      expect(s.query.locationIds, ['loc-1']);
    },
  );

  final items = [
    ItemSummary(
      id: 'item-1',
      assetId: 'A-001',
      name: 'Workshop Lamp',
      quantity: 1,
      purchasePrice: 45,
      insuranceValue: 80,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    ),
    ItemSummary(
      id: 'item-2',
      assetId: 'A-002',
      name: 'Bin',
      quantity: 1,
      purchasePrice: 20,
      createdAt: DateTime.parse('2026-05-03T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-04T09:45:00.000Z'),
    ),
  ];

  setUp(() {
    itemsRepo = _MockItemsRepository();
    when(
      () => itemsRepo.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
    );
    controller = LocationDetailController(
      locationId: 'loc-1',
      repository: _FakeLocationsRepository(),
      itemsRepository: itemsRepo,
      cancelToken: CancelToken(),
    );
    controller.setItemsViewModeForTest(ItemsViewMode.grid);
  });

  test('updateSearch debounces and locks locationIds', () async {
    controller.updateSearch('lamp');
    await Future<void>.delayed(const Duration(milliseconds: 500));

    final captured =
        verify(
              () => itemsRepo.fetchItems(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ItemsQuery;
    expect(captured.search, 'lamp');
    expect(captured.locationIds, ['loc-1']);
    expect(captured.page, 1);
  });

  test('applySort valueHigh sorts loaded items client-side', () async {
    controller.setItemsForTest(items);
    await controller.applySort(ItemsSort.valueHigh);
    expect(controller.state.query.sort, ItemsSort.valueHigh);
    expect(controller.state.items.first.id, 'item-1');
    expect(controller.state.query.locationIds, ['loc-1']);
  });

  test(
    'applyFilters keeps [locationId] locked and applies other filters',
    () async {
      await controller.applyFilters(tagIds: const ['tag-1']);
      expect(controller.state.query.locationIds, ['loc-1']);
      expect(controller.state.query.tagIds, ['tag-1']);
    },
  );

  test('loadMore appends and preserves selection across pages', () async {
    controller.setItemsForTest(items);
    controller.setTotalForTest(4);
    controller.toggleSelection('item-1');
    when(
      () => itemsRepo.fetchItems(
        any(that: predicate<ItemsQuery>((q) => q.page == 2)),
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
            assetId: 'A-003',
            name: 'Shelf',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-05T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-06T09:45:00.000Z'),
          ),
        ],
      ),
    );
    await controller.loadMore();
    expect(controller.state.items.length, 3);
    expect(controller.state.selectedItemIds.contains('item-1'), isTrue);
  });

  // Task 5: bulk delete / duplicate / maintenance

  test('bulkDelete loops, clears selection on done', () async {
    controller.setItemsForTest(items);
    controller.toggleSelection('item-1');
    controller.toggleSelection('item-2');
    when(
      () => itemsRepo.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});
    await controller.bulkDelete();
    verify(
      () => itemsRepo.deleteItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verify(
      () => itemsRepo.deleteItem(
        'item-2',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(controller.state.selectedItemIds, isEmpty);
    expect(controller.state.bulkProgress, isNull);
  });

  test('bulkDelete continues after per-item failure', () async {
    controller.setItemsForTest(items);
    controller.toggleSelection('item-1');
    controller.toggleSelection('item-2');
    var calls = 0;
    when(
      () => itemsRepo.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {
      calls++;
      if (calls == 1) {
        throw DioException(requestOptions: RequestOptions(path: '/'));
      }
    });
    await controller.bulkDelete();
    expect(calls, 2);
    expect(controller.state.selectedItemIds, isEmpty);
  });

  test(
    'bulkDuplicate calls duplicateItem once per selected item with nameSuffix',
    () async {
      controller.setItemsForTest(items);
      controller.toggleSelection('item-1');
      controller.toggleSelection('item-2');
      when(
        () => itemsRepo.duplicateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemDetail(
          id: 'new',
          assetId: 'A-001',
          name: 'X',
          quantity: 1,
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
        ),
      );
      await controller.bulkDuplicate(copyPrefix: 'Copy of ');
      final captured = verify(
        () => itemsRepo.duplicateItem(
          captureAny(),
          captureAny(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).captured;
      expect(captured.length, 4);
      final ids = captured.whereType<String>().toList();
      final reqs = captured.whereType<ItemDuplicateRequest>().toList();
      expect(ids, containsAll(['item-1', 'item-2']));
      expect(reqs.every((r) => r.copyPrefix == 'Copy of '), isTrue);
      expect(controller.state.selectedItemIds, isEmpty);
    },
  );

  test('bulkCreateMaintenance posts same body to each item', () async {
    controller.setItemsForTest(items);
    controller.toggleSelection('item-1');
    controller.toggleSelection('item-2');
    const body = MaintenanceEntryCreate(name: 'Oil change');
    when(
      () => itemsRepo.createMaintenanceEntry(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => MaintenanceEntrySummary(
        id: 'm-1',
        itemId: 'item-1',
        name: 'Oil change',
      ),
    );
    await controller.bulkCreateMaintenance(body);
    verify(
      () => itemsRepo.createMaintenanceEntry(
        'item-1',
        body,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verify(
      () => itemsRepo.createMaintenanceEntry(
        'item-2',
        body,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(controller.state.selectedItemIds, isEmpty);
  });

  test('cancelBulkProgress stops new dispatch during delete loop', () async {
    controller.setItemsForTest(items);
    controller.toggleSelection('item-1');
    controller.toggleSelection('item-2');
    controller.toggleSelection('item-3');
    when(
      () => itemsRepo.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    });
    final fut = controller.bulkDelete();
    await Future<void>.delayed(const Duration(milliseconds: 1));
    controller.cancelBulkProgress();
    await fut;
    final calls = verify(
      () => itemsRepo.deleteItem(
        captureAny(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).captured.length;
    expect(calls, lessThan(3));
  });

  group('load lifecycle', () {
    LocationSummary loc() => LocationSummary(
      id: 'loc-1',
      name: 'Garage',
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );

    LocationDetailController make(_ScriptedLocations repo) =>
        LocationDetailController(
          locationId: 'loc-1',
          repository: repo,
          itemsRepository: itemsRepo,
          cancelToken: CancelToken(),
        );

    test('notFound is not overwritten by the item list load', () async {
      final repo = _ScriptedLocations(
        getError: const NotFoundException(message: 'gone'),
      );
      final c = make(repo);
      await c.reload();
      expect(c.state.status, LocationDetailStatus.notFound);
      verifyNever(
        () =>
            itemsRepo.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      );
    });

    test('status becomes loaded when the location has items', () async {
      final c = make(_ScriptedLocations(location: loc()));
      await c.reload();
      expect(c.state.status, LocationDetailStatus.loaded);
      expect(c.state.items, hasLength(2));
      expect(c.state.location?.name, 'Garage');
      expect(c.state.isRefreshing, isFalse);
    });

    test('reload keeps the active search and sort', () async {
      final c = make(_ScriptedLocations(location: loc()));
      await c.applySort(ItemsSort.name);
      c.updateSearch('lamp');
      await Future<void>.delayed(const Duration(milliseconds: 500));
      await c.reload();
      expect(c.state.query.sort, ItemsSort.name);
      expect(c.state.query.search, 'lamp');
    });

    test('item load failure with no items is a failure state', () async {
      when(
        () =>
            itemsRepo.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));
      final c = make(_ScriptedLocations(location: loc()));
      await c.reload();
      expect(c.state.status, LocationDetailStatus.failure);
      expect(c.state.error, isA<NetworkException>());
      expect(c.state.location, isNotNull);
    });

    test('a page that lands after a new search is dropped', () async {
      controller.setItemsForTest(items);
      controller.setTotalForTest(10);
      final slow = Completer<ItemsPage>();
      when(
        () => itemsRepo.fetchItems(
          any(that: predicate<ItemsQuery>((q) => q.page == 2)),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => slow.future);
      final more = controller.loadMore();
      await controller.applySort(ItemsSort.updated); // bumps the request id
      slow.complete(
        ItemsPage(
          page: 2,
          total: 10,
          items: [items.first.copyWith(id: 'stale')],
        ),
      );
      await more;
      expect(controller.state.items.map((i) => i.id), isNot(contains('stale')));
      expect(controller.state.isLoadingMore, isFalse);
    });

    test('loadMore skips duplicates that shifted between pages', () async {
      controller.setItemsForTest(items);
      controller.setTotalForTest(3);
      when(
        () => itemsRepo.fetchItems(
          any(that: predicate<ItemsQuery>((q) => q.page == 2)),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemsPage(page: 2, total: 3, items: [items.last]),
      );
      await controller.loadMore();
      expect(controller.state.items, hasLength(2));
    });

    test('dispose while loading does not throw', () async {
      final gate = Completer<LocationSummary>();
      final c = make(_ScriptedLocations(gate: gate));
      final pending = c.reload();
      c.dispose();
      gate.complete(loc());
      await pending; // would throw "used after dispose" before the fix
    });
  });

  test('location.mutation refreshes the header (counts, children)', () async {
    final repo = _ScriptedLocations(
      location: LocationSummary(
        id: 'loc-1',
        name: 'G',
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
    );
    final events = StreamController<WsEvent>();
    addTearDown(events.close);
    final container = ProviderContainer(
      overrides: [
        locationsRepositoryProvider.overrideWithValue(repo),
        itemsRepositoryProvider.overrideWithValue(itemsRepo),
        wsEventStreamProvider.overrideWith((ref) => events.stream),
      ],
    );
    addTearDown(container.dispose);
    container.listen(locationDetailControllerProvider('loc-1'), (_, _) {});
    await pumpEventQueue();
    final before = repo.getCalls;

    events.add(const WsEvent.locationMutated());
    await pumpEventQueue();

    expect(repo.getCalls, before + 1);
  });

  group('mutations', () {
    test('deleteLocation reports failure instead of popping', () async {
      final c = LocationDetailController(
        locationId: 'loc-1',
        repository: _ScriptedLocations(
          deleteError: const ForbiddenException(message: 'no'),
        ),
        itemsRepository: itemsRepo,
        cancelToken: CancelToken(),
      );
      expect(await c.deleteLocation(), isFalse);
      expect(c.state.error, isA<ForbiddenException>());
    });

    test('deleteLocation refreshes the location tree on success', () async {
      var refreshed = 0;
      final repo = _ScriptedLocations();
      final c = LocationDetailController(
        locationId: 'loc-1',
        repository: repo,
        itemsRepository: itemsRepo,
        cancelToken: CancelToken(),
        onLocationsChanged: () async => refreshed++,
      );
      expect(
        await c.deleteLocation(items: LocationItemsOnDelete.moveToParent),
        isTrue,
      );
      expect(refreshed, 1);
      expect(repo.lastDeleteItems, LocationItemsOnDelete.moveToParent);
    });

    test('deleteLocation keeps a 409 location_has_items error', () async {
      final c = LocationDetailController(
        locationId: 'loc-1',
        repository: _ScriptedLocations(
          deleteError: const ConflictException(
            message: 'has items',
            code: 'location_has_items',
          ),
        ),
        itemsRepository: itemsRepo,
        cancelToken: CancelToken(),
      );
      expect(await c.deleteLocation(), isFalse);
      expect((c.state.error! as AppException).code, 'location_has_items');
    });

    test('bulk outcome counts failures', () async {
      final c = LocationDetailController(
        locationId: 'loc-1',
        repository: _ScriptedLocations(
          location: LocationSummary(
            id: 'loc-1',
            name: 'G',
            createdAt: DateTime.utc(2026),
            updatedAt: DateTime.utc(2026),
          ),
        ),
        itemsRepository: itemsRepo,
        cancelToken: CancelToken(),
      );
      c.setItemsForTest(items);
      c.toggleSelection('item-1');
      c.toggleSelection('item-2');
      when(
        () =>
            itemsRepo.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((inv) async {
        if (inv.positionalArguments.first == 'item-2') {
          throw const ServerException(message: 'boom');
        }
      });
      final outcome = await c.bulkDelete();
      expect(outcome.succeeded, 1);
      expect(outcome.failed, 1);
      expect(c.lastBulkOutcome?.failed, 1);
      expect(c.state.selectedItemIds, isEmpty);
    });

    test('bulk edit reports server-side errors from a 200 response', () async {
      controller.setItemsForTest(items);
      controller.toggleSelection('item-1');
      controller.toggleSelection('item-2');
      when(
        () => itemsRepo.bulkEdit(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const BulkEditResult(updated: 1, errors: ['one failed']),
      );
      final outcome = await controller.bulkAddTags(const ['tag-1']);
      expect(outcome.succeeded, 1);
      expect(outcome.failed, 1);
    });

    test('bulk edit network failure does not throw to the sheet', () async {
      controller.setItemsForTest(items);
      controller.toggleSelection('item-1');
      when(
        () => itemsRepo.bulkEdit(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));
      final outcome = await controller.bulkSetLocation('loc-2');
      expect(outcome.failed, 1);
      expect(outcome.succeeded, 0);
    });
  });
}

class _ScriptedLocations extends Fake implements LocationsRepository {
  _ScriptedLocations({
    this.location,
    this.getError,
    this.deleteError,
    this.gate,
  });

  final LocationSummary? location;
  final Object? getError;
  final Object? deleteError;
  final Completer<LocationSummary>? gate;
  LocationItemsOnDelete? lastDeleteItems;
  int getCalls = 0;

  @override
  Future<LocationSummary> getLocation(
    String id, {
    CancelToken? cancelToken,
  }) async {
    getCalls++;
    if (gate != null) return gate!.future;
    if (getError != null) throw getError!;
    return location!;
  }

  @override
  Future<FloorPlan?> fetchFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async => null;

  @override
  Future<void> deleteLocation(
    String id, {
    LocationItemsOnDelete items = LocationItemsOnDelete.none,
    CancelToken? cancelToken,
  }) async {
    lastDeleteItems = items;
    if (deleteError != null) throw deleteError!;
  }
}
