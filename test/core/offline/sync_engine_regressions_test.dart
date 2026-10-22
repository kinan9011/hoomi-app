import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/core/offline/sync_reconciler.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _MockPrintingRepository extends Mock implements PrintingRepository {}

class _FakeItemCreateRequest extends Fake implements ItemCreateRequest {}

class _FakeItemUpdateRequest extends Fake implements ItemUpdateRequest {}

class _FakeSpoolUseRequest extends Fake implements SpoolUseRequest {}

class _FakeItemsQuery extends Fake implements ItemsQuery {}

/// Regression tests for the 2026-10-11 offline audit fixes in
/// `lib/core/offline/sync_engine.dart` / `conflict_resolver.dart` /
/// `sync_reconciler.dart`.
void main() {
  setUpAll(() {
    registerFallbackValue(_FakeItemCreateRequest());
    registerFallbackValue(_FakeItemUpdateRequest());
    registerFallbackValue(_FakeSpoolUseRequest());
    registerFallbackValue(_FakeItemsQuery());
  });

  late AppDatabase db;
  late OutboxController outbox;
  late _MockItemsRepository items;
  late _MockPrintingRepository printing;
  late ConflictRecordStore store;
  late SyncEngine engine;
  late int? groupId;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    items = _MockItemsRepository();
    printing = _MockPrintingRepository();
    groupId = 1;
    outbox = OutboxController(
      db: db,
      activeGroupId: () => groupId,
      random: Random(7),
    );
    store = ConflictRecordStore(db: db);
    engine = SyncEngine(
      itemsRepository: items,
      outbox: outbox,
      activeGroupId: () => groupId,
      db: db,
      resolver: ConflictResolver(),
      conflictStore: store,
      printingRepository: printing,
    );
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  ItemDetail detail(String id, DateTime updatedAt) => ItemDetail(
    id: id,
    assetId: 'A-$id',
    name: 'Item $id',
    quantity: 1,
    createdAt: updatedAt,
    updatedAt: updatedAt,
  );

  Map<String, dynamic> putPayload(String id) => {
    'id': id,
    'kind': 'put',
    'request': const ItemUpdateRequest(name: 'Local', locationId: 'l').toJson(),
  };

  Future<String> status(String rowId) async => (await (db.select(
    db.outboxEntries,
  )..where((t) => t.id.equals(rowId))).getSingle()).status;

  test('offline edit of an item nobody else touched is replayed, not '
      'discarded as a server-wins conflict (D-05)', () async {
    final baseline = DateTime.utc(2026, 7, 1);
    when(
      () => items.fetchItem('a', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => detail('a', baseline));
    when(
      () =>
          items.updateItem('a', any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => detail('a', DateTime.utc(2026, 7, 2)));

    final row = await outbox.enqueue(
      entityType: 'item',
      entityId: 'a',
      operation: OutboxOperation.update,
      payload: putPayload('a'),
      baselineUpdatedAt: baseline,
    );
    await engine.flushOutbox();

    verify(
      () =>
          items.updateItem('a', any(), cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(await status(row.id), 'synced');
    expect(await store.unreviewedForGroup(groupId: 1), isEmpty);
  });

  test('an edit queued against an offline-created item is replayed after '
      'the create lands (remap stamps the baseline)', () async {
    final created = DateTime.utc(2026, 7, 25);
    when(
      () => items.createItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => ItemSummary(
        id: 'srv-1',
        assetId: 'A-1',
        name: 'n',
        quantity: 1,
        createdAt: created,
        updatedAt: created,
      ),
    );
    when(
      () => items.fetchItem('srv-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => detail('srv-1', created));
    when(
      () => items.updateItem(
        'srv-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => detail('srv-1', created));

    await outbox.enqueue(
      entityType: 'item',
      entityId: 'client-1',
      operation: OutboxOperation.create,
      payload: {
        'id': 'client-1',
        'request': const ItemCreateRequest(name: 'n', locationId: 'l').toJson(),
      },
    );
    await outbox.enqueue(
      entityType: 'item',
      entityId: 'client-1',
      operation: OutboxOperation.update,
      payload: putPayload('client-1'),
    );
    await engine.flushOutbox();

    verify(
      () => items.updateItem(
        'srv-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('a mapped NotFoundException on an update parks serverDeletedLocalEdited '
      'for the user instead of retrying forever', () async {
    when(
      () => items.updateItem(
        'gone',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NotFoundException(message: 'not found'));

    final row = await outbox.enqueue(
      entityType: 'item',
      entityId: 'gone',
      operation: OutboxOperation.update,
      payload: putPayload('gone'),
      baselineVersion: 3,
    );
    await engine.flushOutbox();

    expect(await status(row.id), 'conflict');
    final pending = await store.pendingForGroup(groupId: 1);
    expect(pending.single.kind, ConflictKind.serverDeletedLocalEdited);
  });

  test('a spool /use whose first replay failed transiently is still applied '
      'on the retry (dedup key recorded only after success)', () async {
    var calls = 0;
    when(
      () => printing.fetchSpool('s1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {
      if (calls++ == 0) {
        throw const NetworkException(message: 'offline');
      }
      return const SpoolOut(id: 's1', weightTotal: 1000);
    });
    when(
      () => printing.useSpool(
        's1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const SpoolOut(id: 's1', weightTotal: 990));

    final row = await outbox.enqueue(
      entityType: 'spool_use',
      entityId: 's1',
      operation: OutboxOperation.update,
      payload: {'id': 's1', 'useWeightG': 10, 'baselineTotalG': 1000},
    );
    await engine.flushOutbox();
    expect(await status(row.id), 'pending');

    await engine.flushOutbox();

    verify(
      () => printing.useSpool(
        's1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(await status(row.id), 'synced');
  });

  test('a row that keeps getting 5xx is failed after '
      'maxServerErrorAttempts instead of blocking the queue forever', () async {
    when(
      () => items.createItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const ServerException(message: '500'));

    final poison = await outbox.enqueue(
      entityType: 'item',
      entityId: 'client-p',
      operation: OutboxOperation.create,
      payload: {
        'id': 'client-p',
        'request': const ItemCreateRequest(name: 'p', locationId: 'l').toJson(),
      },
    );
    await (db.update(
      db.outboxEntries,
    )..where((t) => t.id.equals(poison.id))).write(
      const OutboxEntriesCompanion(
        attempts: Value(SyncEngine.maxServerErrorAttempts - 1),
      ),
    );

    await engine.flushOutbox();

    expect(await status(poison.id), 'failed');
  });

  test(
    'dispose cancels the pending backoff retry',
    () async {
      when(
        () => items.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'client-r',
        operation: OutboxOperation.create,
        payload: {
          'id': 'client-r',
          'request': const ItemCreateRequest(
            name: 'r',
            locationId: 'l',
          ).toJson(),
        },
      );
      await engine.flushOutbox();
      engine.dispose();

      // Past the first backoff (<= 3s): a leaked timer would re-flush into
      // the disposed engine (and throw on its disposed notifiers).
      await Future<void>.delayed(const Duration(seconds: 4));

      verify(
        () => items.createItem(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);
      engine = SyncEngine(
        itemsRepository: items,
        outbox: outbox,
        activeGroupId: () => groupId,
        db: db,
        resolver: ConflictResolver(),
        conflictStore: store,
      );
    },
    timeout: const Timeout(Duration(seconds: 30)),
  );

  test('a create replayed while the user switches group is cached under '
      "the row's own group, never the new one", () async {
    when(
      () => items.createItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {
      groupId = 2; // switch lands while the request is in flight
      return ItemSummary(
        id: 'srv-g',
        assetId: 'A-g',
        name: 'g',
        quantity: 1,
        createdAt: DateTime.utc(2026, 7, 1),
        updatedAt: DateTime.utc(2026, 7, 1),
      );
    });
    await outbox.enqueue(
      entityType: 'item',
      entityId: 'client-g',
      operation: OutboxOperation.create,
      payload: {
        'id': 'client-g',
        'request': const ItemCreateRequest(name: 'g', locationId: 'l').toJson(),
      },
    );

    await engine.flushOutbox();

    final cached = await db.select(db.cachedEntities).get();
    expect(cached.map((r) => r.groupId), [1]);
  });

  test('pullDeltas terminates on an empty page even if total says more '
      'rows exist', () async {
    when(
      () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const ItemsPage(page: 1, pageSize: 100, total: 5, items: []),
    );

    await engine.pullDeltas().timeout(const Duration(seconds: 5));

    verify(
      () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('a full-refetch reconcile never overwrites a row with a pending '
      'local mutation', () async {
    await db
        .into(db.cachedEntities)
        .insert(
          CachedEntitiesCompanion.insert(
            id: '1:item:e',
            groupId: 1,
            entityType: 'item',
            entityId: 'e',
            payloadJson: jsonEncode({'id': 'e', 'name': 'Local edit'}),
            updatedAt: 1,
          ),
        );

    await SyncReconciler(db: db).reconcileFullRefetch(
      groupId: 1,
      serverItems: [
        ItemSummary(
          id: 'e',
          assetId: 'A-e',
          name: 'Server',
          quantity: 1,
          createdAt: DateTime.utc(2026, 7, 1),
          updatedAt: DateTime.utc(2026, 7, 1),
        ),
      ],
      excludeEntityIds: {'e'},
    );

    final row = await db.select(db.cachedEntities).getSingle();
    expect(jsonDecode(row.payloadJson)['name'], 'Local edit');
  });
}
