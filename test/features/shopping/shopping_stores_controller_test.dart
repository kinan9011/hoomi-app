import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart'
    show ShoppingMutationStatus;
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_stores_controller.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

const _aisles = [
  StoreAisle(id: 'a1', name: 'Produce', position: 0),
  StoreAisle(id: 'a2', name: 'Dairy', position: 1),
];

void main() {
  setUpAll(() {
    registerFallbackValue(const StoreUpdate(name: 'x'));
    registerFallbackValue(const StoreCreate(name: 'x'));
  });

  late _MockRepo repo;
  late ShoppingStoresController controller;

  setUp(() {
    repo = _MockRepo();
    controller = ShoppingStoresController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    when(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        StoreOut(id: 's1', name: 'Costco', aisles: _aisles),
        StoreOut(id: 's2', name: 'Aldi'),
      ],
    );
  });

  tearDown(() => controller.dispose());

  test('updateStore replaces the store in place and reports success', () async {
    await controller.load();
    when(
      () => repo.updateStore(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (inv) async =>
          StoreOut(id: inv.positionalArguments.first as String, name: 'New'),
    );

    final ok = await controller.updateStore(
      's1',
      const StoreUpdate(name: 'New'),
    );

    expect(ok, isTrue);
    expect(controller.state.stores.map((s) => s.name), ['New', 'Aldi']);
    expect(controller.state.mutationStatus, ShoppingMutationStatus.success);
  });

  test('updateStore applies aisle order optimistically and rolls back on '
      'failure', () async {
    await controller.load();
    final pending = Completer<StoreOut>();
    when(
      () => repo.updateStore(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => pending.future);

    final reversed = [
      _aisles[1].copyWith(position: 0),
      _aisles[0].copyWith(position: 1),
    ];
    final future = controller.updateStore(
      's1',
      StoreUpdate(name: 'Costco', aisles: reversed),
    );

    // Optimistic: the reordered aisles are visible while the request runs.
    expect(controller.state.stores.first.aisles.map((a) => a.id), ['a2', 'a1']);

    pending.completeError(const ServerException(message: 'boom'));
    expect(await future, isFalse);
    expect(controller.state.stores.first.aisles.map((a) => a.id), ['a1', 'a2']);
    expect(controller.state.mutationStatus, ShoppingMutationStatus.failure);
  });

  test('a second mutation while one is running is rejected', () async {
    await controller.load();
    final pending = Completer<void>();
    when(
      () => repo.deleteStore(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => pending.future);

    final first = controller.deleteStore('s1');
    expect(await controller.deleteStore('s2'), isFalse);

    pending.complete();
    expect(await first, isTrue);
    verify(
      () => repo.deleteStore('s1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
    verifyNever(
      () => repo.deleteStore('s2', cancelToken: any(named: 'cancelToken')),
    );
  });

  test(
    'deleteStore removes the store and flips to empty when none left',
    () async {
      when(
        () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [StoreOut(id: 's1', name: 'Costco')]);
      when(
        () => repo.deleteStore(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await controller.load();

      expect(await controller.deleteStore('s1'), isTrue);
      expect(controller.state.stores, isEmpty);
      expect(controller.state.status, ShoppingStoresStatus.empty);
    },
  );

  test('createStore returns the created store and adds it', () async {
    await controller.load();
    when(
      () => repo.createStore(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const StoreOut(id: 's3', name: 'Lidl'));

    final created = await controller.createStore(
      const StoreCreate(name: 'Lidl'),
    );

    expect(created?.id, 's3');
    expect(controller.state.stores.map((s) => s.id), ['s1', 's2', 's3']);
  });

  test('createStore returns null on failure', () async {
    await controller.load();
    when(
      () => repo.createStore(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NetworkException(message: 'offline'));

    expect(await controller.createStore(const StoreCreate(name: 'X')), isNull);
    expect(controller.state.stores, hasLength(2));
  });

  test('loadStoreDetail drops a store the backend no longer has', () async {
    await controller.load();
    when(
      () => repo.fetchStore('s1', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NotFoundException(message: 'gone'));

    final result = await controller.loadStoreDetail('s1');

    expect(result, StoreDetailLoadResult.notFound);
    expect(controller.state.stores.map((s) => s.id), ['s2']);
  });

  test('loadStoreDetail reports failure without touching the list', () async {
    await controller.load();
    when(
      () => repo.fetchStore('s1', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NetworkException(message: 'offline'));

    expect(
      await controller.loadStoreDetail('s1'),
      StoreDetailLoadResult.failed,
    );
    expect(controller.state.stores, hasLength(2));
  });

  test('concurrent load calls share one request', () async {
    final pending = Completer<List<StoreOut>>();
    when(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => pending.future);

    final a = controller.load();
    final b = controller.retry();
    pending.complete(const [StoreOut(id: 's1', name: 'Costco')]);
    await Future.wait([a, b]);

    verify(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(controller.state.status, ShoppingStoresStatus.loaded);
  });

  test('load failure surfaces as failure status', () async {
    when(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NetworkException(message: 'offline'));

    await controller.load();

    expect(controller.state.status, ShoppingStoresStatus.failure);
    expect(controller.state.error, isA<NetworkException>());
  });

  group('normalizeStoreAisles', () {
    test('keeps valid ids untouched', () {
      final result = normalizeStoreAisles(_aisles, const {
        'a1': ['c1'],
      });
      expect(result.aisles, _aisles);
      expect(result.categoryMap, {
        'a1': ['c1'],
      });
    });

    test('gives null, empty and duplicate ids a fresh unique id and moves '
        'name-keyed mappings onto it', () {
      final result = normalizeStoreAisles(
        const [
          StoreAisle(name: 'Bakery', position: 0),
          StoreAisle(id: '', name: 'Frozen', position: 1),
          StoreAisle(id: 'x', name: 'Drinks', position: 2),
          StoreAisle(id: 'x', name: 'Snacks', position: 3),
        ],
        const {
          'Bakery': ['bread'],
          'x': ['soda'],
        },
      );

      final ids = result.aisles.map((a) => a.id).toList();
      expect(ids.toSet(), hasLength(4));
      expect(ids.every((id) => id != null && id.isNotEmpty), isTrue);
      expect(ids[2], 'x');
      expect(result.categoryMap[ids[0]], ['bread']);
      expect(result.categoryMap.containsKey('Bakery'), isFalse);
      expect(result.categoryMap['x'], ['soda']);
    });
  });
}
