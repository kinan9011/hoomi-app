import 'dart:math';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const ItemCreateRequest(name: 'fallback', locationId: 'fallback'),
    );
    registerFallbackValue(const ItemsQuery());
  });

  late _MockItemsRepository itemsRepository;
  late AppDatabase db;
  late OutboxController outbox;
  late int? activeGroupId;
  late SyncEngine engine;

  ItemSummary sampleServerItem() {
    return ItemSummary(
      id: 'server-1',
      assetId: 'A-1',
      name: 'Drill',
      quantity: 1,
      createdAt: DateTime(2026, 7, 25),
      updatedAt: DateTime(2026, 7, 25),
    );
  }

  setUp(() {
    itemsRepository = _MockItemsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    outbox = OutboxController(
      db: db,
      activeGroupId: () => activeGroupId,
      random: Random(7),
    );
    engine = SyncEngine(
      itemsRepository: itemsRepository,
      outbox: outbox,
      activeGroupId: () => activeGroupId,
      db: db,
      resolver: ConflictResolver(),
      conflictStore: ConflictRecordStore(db: db),
    );
    // The reconnect flow now calls pullDeltas after flushOutbox
    // (flushThenPull); stub it with an empty page so the test stays
    // focused on the push-path assertions.
    when(() => itemsRepository.fetchItems(any())).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 100, total: 0, items: const []),
    );
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  test('offline->online transition flushes the one pending create entry and '
      'marks it synced', () async {
    when(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => sampleServerItem());

    const request = ItemCreateRequest(name: 'Drill', locationId: 'loc-1');
    await outbox.enqueue(
      entityType: 'item',
      entityId: 'client-xxx',
      operation: OutboxOperation.create,
      payload: {'id': 'client-xxx', 'request': request.toJson()},
    );

    engine.handleConnectivityChange(wasOnline: false, isOnline: true);

    // handleConnectivityChange fires flushThenPull() fire-and-forget;
    // give the async chain a turn to complete before asserting.
    await Future<void>.delayed(const Duration(milliseconds: 20));

    verify(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);

    final rows = await db.select(db.outboxEntries).get();
    expect(rows, hasLength(1));
    expect(rows.single.status, 'synced');
  });

  test('no transition (already online) does not flush', () async {
    const request = ItemCreateRequest(name: 'Drill', locationId: 'loc-1');
    await outbox.enqueue(
      entityType: 'item',
      entityId: 'client-yyy',
      operation: OutboxOperation.create,
      payload: {'id': 'client-yyy', 'request': request.toJson()},
    );

    engine.handleConnectivityChange(wasOnline: true, isOnline: true);

    await Future<void>.delayed(const Duration(milliseconds: 20));

    verifyNever(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );

    final rows = await db.select(db.outboxEntries).get();
    expect(rows, hasLength(1));
    expect(rows.single.status, 'pending');
  });
}
