import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/client_id_generator.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/sync_reconciler.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';

ItemSummary _summary(String id, {DateTime? updatedAt}) {
  return ItemSummary(
    id: id,
    assetId: 'A-$id',
    name: 'Item $id',
    quantity: 1,
    createdAt: DateTime(2026, 7, 25),
    updatedAt: updatedAt ?? DateTime(2026, 7, 25),
  );
}

Future<void> _seedDetail(
  AppDatabase db, {
  required String id,
  required int groupId,
  bool deleted = false,
}) {
  return db
      .into(db.cachedEntities)
      .insertOnConflictUpdate(
        CachedEntitiesCompanion.insert(
          id: '$groupId:item:$id',
          groupId: groupId,
          entityType: 'item',
          entityId: id,
          payloadJson: jsonEncode({'id': id, 'name': 'Seed $id'}),
          updatedAt: 1700000000,
          deleted: Value(deleted ? 1 : 0),
        ),
      );
}

void main() {
  group('SyncReconciler.reconcileFullRefetch', () {
    late AppDatabase db;
    late SyncReconciler reconciler;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      reconciler = SyncReconciler(db: db);
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'upserts one detail row per server item, keyed groupId:item:entityId',
      () async {
        await reconciler.reconcileFullRefetch(
          groupId: 1,
          serverItems: [_summary('item-a'), _summary('item-b')],
          excludeEntityIds: const {},
        );

        final rows = await db.select(db.cachedEntities).get();
        final byId = {for (final r in rows) r.id: r};
        expect(byId.keys.toSet(), {'1:item:item-a', '1:item:item-b'});
        expect(byId['1:item:item-a']!.entityId, 'item-a');
        expect(byId['1:item:item-a']!.entityType, 'item');
        expect(byId['1:item:item-a']!.groupId, 1);
        expect(byId['1:item:item-a']!.deleted, 0);
      },
    );

    test('soft-deletes a cached detail row whose entityId is absent from '
        'serverItems (sets deleted=1 without removing the row)', () async {
      await _seedDetail(db, id: 'item-c', groupId: 1);

      await reconciler.reconcileFullRefetch(
        groupId: 1,
        serverItems: [_summary('item-a')],
        excludeEntityIds: const {},
      );

      final rows = await db.select(db.cachedEntities).get();
      final byEntityId = {for (final r in rows) r.entityId: r};
      expect(byEntityId['item-c']!.deleted, 1);
      expect(byEntityId['item-a']!.deleted, 0);
    });

    test('leaves a detail row completely untouched when its entityId is in '
        'excludeEntityIds (pending local mutation is not clobbered)', () async {
      await _seedDetail(db, id: 'item-d', groupId: 1);

      await reconciler.reconcileFullRefetch(
        groupId: 1,
        serverItems: [_summary('item-a')],
        excludeEntityIds: const {'item-d'},
      );

      final rows = await db.select(db.cachedEntities).get();
      final byEntityId = {for (final r in rows) r.entityId: r};
      expect(byEntityId['item-d']!.deleted, 0);
    });

    test(
      'never touches list/path/lending/etc cache rows whose entityId starts '
      'with "items:" — those are composite cache blobs, not real items',
      () async {
        // Pre-seed a list-cache row the way CachedItemsRepository does.
        await db
            .into(db.cachedEntities)
            .insertOnConflictUpdate(
              CachedEntitiesCompanion.insert(
                id: '1:item:items:list:1:12345',
                groupId: 1,
                entityType: 'item',
                entityId: 'items:list:1:12345',
                payloadJson: '{"items":[]}',
                updatedAt: 1700000000,
              ),
            );

        await reconciler.reconcileFullRefetch(
          groupId: 1,
          serverItems: [_summary('item-a')],
          excludeEntityIds: const {},
        );

        final listRow = await (db.select(
          db.cachedEntities,
        )..where((t) => t.entityId.equals('items:list:1:12345'))).getSingle();
        expect(listRow.deleted, 0);
      },
    );

    test(
      'leaves a client-prefixed detail row alone (defense-in-depth on top of '
      'the outbox-pending exclusion)',
      () async {
        final clientId = ClientIdGenerator.generate();
        await _seedDetail(db, id: clientId, groupId: 1);

        await reconciler.reconcileFullRefetch(
          groupId: 1,
          serverItems: [_summary('item-a')],
          excludeEntityIds: const {},
        );

        final clientRow = await (db.select(
          db.cachedEntities,
        )..where((t) => t.entityId.equals(clientId))).getSingle();
        expect(clientRow.deleted, 0);
      },
    );
  });
}
