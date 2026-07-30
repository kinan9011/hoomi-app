import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/background/background_tasks.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

Map<String, dynamic> _itemsPageJson(List<String> ids) {
  return {
    'page': 1,
    'pageSize': 100,
    'total': ids.length,
    'items': [
      for (final id in ids)
        {
          'id': id,
          'assetId': 'A-$id',
          'name': 'Item $id',
          'quantity': 1,
          'createdAt': '2026-07-25T00:00:00.000Z',
          'updatedAt': '2026-07-25T00:00:00.000Z',
          'tags': const [],
          'attachments': const [],
          'fields': const [],
          'archived': false,
          'lowStockThreshold': 0,
        },
    ],
  };
}

void main() {
  setUpAll(() {
    registerFallbackValue(RequestOptions(path: '/api/v1/items'));
  });

  group('runSyncPull', () {
    late AppDatabase db;
    late OutboxController outbox;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      outbox = OutboxController(
        db: db,
        activeGroupId: () => 1,
        random: Random(7),
      );
    });

    tearDown(() async {
      await db.close();
    });

    test('upserts CachedEntities rows for every fetched item, reusing '
        'SyncReconciler from the foreground engine', () async {
      final dio = _MockDio();
      when(
        () => dio.get<Map<String, dynamic>>(
          any(),
          queryParameters: any(named: "queryParameters"),
          cancelToken: any(named: "cancelToken"),
        ),
      ).thenAnswer(
        (_) async => Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: '/api/v1/items'),
          statusCode: 200,
          data: _itemsPageJson(['item-a', 'item-b']),
        ),
      );

      await runSyncPull(dio: dio, db: db, groupId: 1);

      final rows = await db.select(db.cachedEntities).get();
      final byEntityId = {for (final r in rows) r.entityId: r};
      expect(byEntityId['item-a']!.deleted, 0);
      expect(byEntityId['item-b']!.deleted, 0);
      expect(byEntityId['item-a']!.groupId, 1);
    });

    test(
      'returns cleanly without writing any rows when the server responds 401',
      () async {
        final dio = _MockDio();
        when(
          () => dio.get<Map<String, dynamic>>(
            any(),
            queryParameters: any(named: "queryParameters"),
            cancelToken: any(named: "cancelToken"),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/api/v1/items'),
            response: Response<Map<String, dynamic>>(
              requestOptions: RequestOptions(path: '/api/v1/items'),
              statusCode: 401,
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        await runSyncPull(dio: dio, db: db, groupId: 1);

        final rows = await db.select(db.cachedEntities).get();
        expect(rows, isEmpty);
      },
    );

    test('excludes a pending outbox row from the reconciliation (same '
        'pending-skip guarantee as SyncEngine.pullDeltas)', () async {
      final dio = _MockDio();
      when(
        () => dio.get<Map<String, dynamic>>(
          any(),
          queryParameters: any(named: "queryParameters"),
          cancelToken: any(named: "cancelToken"),
        ),
      ).thenAnswer(
        (_) async => Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: '/api/v1/items'),
          statusCode: 200,
          data: _itemsPageJson(['item-fresh']),
        ),
      );

      // Pre-seed the cached row the pending outbox entry is editing.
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
      // Enqueue the pending outbox mutation.
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'item-pending',
        operation: OutboxOperation.update,
        payload: {'id': 'item-pending'},
      );

      await runSyncPull(dio: dio, db: db, groupId: 1);

      final pendingRow = await (db.select(
        db.cachedEntities,
      )..where((t) => t.entityId.equals('item-pending'))).getSingle();
      expect(pendingRow.deleted, 0);
    });
  });
}
