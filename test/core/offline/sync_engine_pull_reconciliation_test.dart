import 'dart:math';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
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

Map<String, dynamic> _summaryJson(String id, {DateTime? updatedAt}) {
  return {
    'id': id,
    'assetId': 'A-$id',
    'name': 'Item $id',
    'quantity': 1,
    'createdAt': '2026-07-25T00:00:00.000Z',
    'updatedAt': (updatedAt ?? DateTime(2026, 7, 25)).toUtc().toIso8601String(),
    'tags': const [],
    'attachments': const [],
    'fields': const [],
    'archived': false,
    'lowStockThreshold': 0,
  };
}

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
  });

  group('SyncEngine.pullDeltas', () {
    late _MockItemsRepository itemsRepository;
    late AppDatabase db;
    late OutboxController outbox;
    late int? activeGroupId;
    late SyncEngine engine;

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
    });

    tearDown(() async {
      engine.dispose();
      await db.close();
    });

    test('walks every page of fetchItems before calling reconcileFullRefetch '
        '(total > pageSize)', () async {
      final page1 = List.generate(
        100,
        (i) => _summaryJson('item-${i.toString().padLeft(3, '0')}'),
      );
      final page2 = List.generate(
        50,
        (i) => _summaryJson('item-${(i + 100).toString().padLeft(3, '0')}'),
      );

      when(() => itemsRepository.fetchItems(any())).thenAnswer((
        invocation,
      ) async {
        final q = invocation.positionalArguments.first as ItemsQuery;
        if (q.page == 1) {
          return ItemsPage.fromJson({
            'page': 1,
            'pageSize': 100,
            'total': 150,
            'items': page1,
          });
        }
        return ItemsPage.fromJson({
          'page': 2,
          'pageSize': 100,
          'total': 150,
          'items': page2,
        });
      });

      await engine.pullDeltas();

      verify(() => itemsRepository.fetchItems(any())).called(2);

      final rows = await db.select(db.cachedEntities).get();
      // 150 detail rows upserted.
      expect(
        rows.where((r) => !r.entityId.startsWith('items:')),
        hasLength(150),
      );
      expect(rows.every((r) => r.deleted == 0), isTrue);
    });

    test('leaves a detail row alone when its entityId is in excludeEntityIds '
        '(pending outbox mutation)', () async {
      // Pre-seed a detail row that the server is "missing".
      await db
          .into(db.cachedEntities)
          .insertOnConflictUpdate(
            CachedEntitiesCompanion.insert(
              id: '1:item:item-pending',
              groupId: 1,
              entityType: 'item',
              entityId: 'item-pending',
              payloadJson: '{"id":"item-pending","name":"Pre"}',
              updatedAt: 1700000000,
            ),
          );

      // Enqueue a pending outbox row for the same entityId.
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'item-pending',
        operation: OutboxOperation.update,
        payload: {'id': 'item-pending'},
      );

      when(() => itemsRepository.fetchItems(any())).thenAnswer((_) async {
        return ItemsPage.fromJson({
          'page': 1,
          'pageSize': 100,
          'total': 1,
          'items': [_summaryJson('item-fresh')],
        });
      });

      await engine.pullDeltas();

      final pendingRow = await (db.select(
        db.cachedEntities,
      )..where((t) => t.entityId.equals('item-pending'))).getSingle();
      expect(pendingRow.deleted, 0);
    });

    test('writes a SyncCursors row for items:updated_since after a successful '
        'non-empty pull', () async {
      final t1 = DateTime(2026, 7, 25, 10);
      final t2 = DateTime(2026, 7, 25, 11);
      when(() => itemsRepository.fetchItems(any())).thenAnswer((_) async {
        return ItemsPage.fromJson({
          'page': 1,
          'pageSize': 100,
          'total': 2,
          'items': [
            _summaryJson('item-a', updatedAt: t1),
            _summaryJson('item-b', updatedAt: t2),
          ],
        });
      });

      await engine.pullDeltas();

      final cursor = await (db.select(
        db.syncCursors,
      )..where((t) => t.key.equals('items:updated_since'))).getSingle();
      expect(cursor.groupId, 1);
      // Max of the two updatedAt values, ISO-8601.
      expect(cursor.value, t2.toUtc().toIso8601String());
    });

    test('returns immediately and makes zero fetchItems calls when '
        'activeGroupId() is null', () async {
      activeGroupId = null;

      await engine.pullDeltas();

      verifyNever(() => itemsRepository.fetchItems(any()));
    });
  });
}
