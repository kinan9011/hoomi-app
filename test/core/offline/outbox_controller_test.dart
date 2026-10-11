import 'dart:math';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';

void main() {
  group('OutboxController', () {
    late AppDatabase db;
    late int? activeGroupId;
    late String? sessionId;
    late DateTime now;
    late OutboxController controller;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      activeGroupId = 1;
      sessionId = 'session-abc';
      now = DateTime(2026, 7, 25, 12, 0, 0);
      controller = OutboxController(
        db: db,
        activeGroupId: () => activeGroupId,
        sessionIdProvider: () => sessionId,
        clock: () => now,
        random: Random(42),
      );
    });

    tearDown(() async {
      await db.close();
    });

    test('enqueue writes a row with every column populated', () async {
      final record = await controller.enqueue(
        entityType: 'item',
        entityId: 'client-aaa',
        operation: OutboxOperation.create,
        payload: {'id': 'client-aaa', 'name': 'Drill'},
      );

      expect(record.entityId, 'client-aaa');
      expect(record.operation, OutboxOperation.create);
      expect(record.idempotencyKey, startsWith('idem-'));
      expect(record.sessionId, 'session-abc');
      expect(record.payload, {'id': 'client-aaa', 'name': 'Drill'});

      final rows = await db.select(db.outboxEntries).get();
      expect(rows, hasLength(1));
      final row = rows.single;
      expect(row.id, record.id);
      expect(row.groupId, 1);
      expect(row.entityType, 'item');
      expect(row.operation, 'create');
      expect(row.status, 'pending');
      expect(row.idempotencyKey, record.idempotencyKey);
      expect(row.sessionId, 'session-abc');
      expect(row.payloadJson, contains('"name":"Drill"'));
    });

    test('enqueue without active group throws StateError', () async {
      activeGroupId = null;
      await expectLater(
        controller.enqueue(
          entityType: 'item',
          entityId: 'client-aaa',
          operation: OutboxOperation.create,
          payload: const {},
        ),
        throwsA(isA<StateError>()),
      );
    });

    test('idempotency_key is unique across calls', () async {
      // Insert two rows with the same idempotency_key directly — the
      // unique index must reject the second.
      await db
          .into(db.outboxEntries)
          .insert(
            OutboxEntriesCompanion.insert(
              id: 'first',
              groupId: 1,
              entityType: 'item',
              operation: 'create',
              payloadJson: '{}',
              createdAt: 1,
              idempotencyKey: Value('idem-shared'),
            ),
          );
      await expectLater(
        db
            .into(db.outboxEntries)
            .insert(
              OutboxEntriesCompanion.insert(
                id: 'second',
                groupId: 1,
                entityType: 'item',
                operation: 'create',
                payloadJson: '{}',
                createdAt: 2,
                idempotencyKey: Value('idem-shared'),
              ),
            ),
        throwsA(anything),
      );
    });

    test('pendingForActiveGroup returns FIFO-ordered rows', () async {
      now = DateTime(2026, 7, 25, 12, 0, 0);
      await controller.enqueue(
        entityType: 'item',
        entityId: 'first',
        operation: OutboxOperation.create,
        payload: {'id': 'first'},
      );

      now = now.add(const Duration(seconds: 1));
      await controller.enqueue(
        entityType: 'item',
        entityId: 'second',
        operation: OutboxOperation.update,
        payload: {'id': 'second'},
      );

      now = now.add(const Duration(seconds: 1));
      await controller.enqueue(
        entityType: 'item',
        entityId: 'third',
        operation: OutboxOperation.delete,
        payload: {'id': 'third'},
      );

      final rows = await controller.pendingForActiveGroup();
      expect(rows.map((r) => r.entityId), ['first', 'second', 'third']);
      expect(rows.map((r) => r.operation), [
        OutboxOperation.create,
        OutboxOperation.update,
        OutboxOperation.delete,
      ]);
    });

    test(
      'group snapshot: rows persist even after active group switches',
      () async {
        await controller.enqueue(
          entityType: 'item',
          entityId: 'orphan',
          operation: OutboxOperation.create,
          payload: {'id': 'orphan'},
        );

        // Switch the active group — the rows are still group 1's.
        activeGroupId = 2;
        final rows = await controller.pendingForActiveGroup();
        expect(rows, isEmpty);
        final allRows = await db.select(db.outboxEntries).get();
        expect(allRows.map((r) => r.groupId).toSet(), {1});
      },
    );

    test('session_id snapshot captured at enqueue time', () async {
      await controller.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.create,
        payload: {'id': 'a'},
      );

      // Switch session — the row keeps the original snapshot.
      sessionId = 'session-xyz';
      await controller.enqueue(
        entityType: 'item',
        entityId: 'b',
        operation: OutboxOperation.create,
        payload: {'id': 'b'},
      );

      final rows = await db.select(db.outboxEntries).get();
      expect(rows[0].sessionId, 'session-abc');
      expect(rows[1].sessionId, 'session-xyz');
    });

    test('null session_id is stored as null', () async {
      sessionId = null;
      await controller.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.create,
        payload: const {},
      );
      final row = await db.select(db.outboxEntries).getSingle();
      expect(row.sessionId, isNull);
    });

    test('status defaults to pending', () async {
      await controller.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.create,
        payload: const {},
      );
      final row = await db.select(db.outboxEntries).getSingle();
      expect(row.status, 'pending');
    });

    test('pendingForActiveGroup filters by status', () async {
      await controller.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.create,
        payload: const {},
      );

      // Mark the row as synced — it should drop off the pending list.
      await db
          .update(db.outboxEntries)
          .write(const OutboxEntriesCompanion(status: Value('synced')));

      final rows = await controller.pendingForActiveGroup();
      expect(rows, isEmpty);
    });

    test('markSynced flips status to synced for the given id only', () async {
      final first = await controller.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.create,
        payload: {'id': 'a'},
      );
      final second = await controller.enqueue(
        entityType: 'item',
        entityId: 'b',
        operation: OutboxOperation.create,
        payload: {'id': 'b'},
      );

      await controller.markSynced(first.id);

      final rows = await db.select(db.outboxEntries).get();
      final rowFor = {for (final r in rows) r.id: r};
      expect(rowFor[first.id]!.status, 'synced');
      expect(rowFor[second.id]!.status, 'pending');
    });

    test('markFailed sets status to failed and excludes the row from '
        'pendingForActiveGroup', () async {
      final first = await controller.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.create,
        payload: {'id': 'a'},
      );
      final second = await controller.enqueue(
        entityType: 'item',
        entityId: 'b',
        operation: OutboxOperation.create,
        payload: {'id': 'b'},
      );

      await controller.markFailed(first.id);

      final rows = await db.select(db.outboxEntries).get();
      final rowFor = {for (final r in rows) r.id: r};
      expect(rowFor[first.id]!.status, 'failed');
      expect(rowFor[second.id]!.status, 'pending');

      final pending = await controller.pendingForActiveGroup();
      expect(pending.map((r) => r.id), [second.id]);
    });

    test('incrementAttempts bumps the attempts column by exactly 1 per '
        'call', () async {
      final record = await controller.enqueue(
        entityType: 'item',
        entityId: 'a',
        operation: OutboxOperation.create,
        payload: {'id': 'a'},
      );

      var row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals(record.id))).getSingle();
      expect(row.attempts, 0);

      await controller.incrementAttempts(record.id);
      row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals(record.id))).getSingle();
      expect(row.attempts, 1);

      await controller.incrementAttempts(record.id);
      row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals(record.id))).getSingle();
      expect(row.attempts, 2);
    });

    group('dispatch', () {
      Future<OutboxRecord> enqueue(OutboxOperation op) => controller.enqueue(
        entityType: 'recipe',
        entityId: 'r-1',
        operation: op,
        payload: {'id': 'r-1'},
      );
      Future<String?> statusOf(String id) async => (await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals(id))).getSingleOrNull())?.status;
      DioException dioErr(DioExceptionType type, {int? status}) => DioException(
        requestOptions: RequestOptions(path: '/x'),
        type: type,
        response: status == null
            ? null
            : Response(
                requestOptions: RequestOptions(path: '/x'),
                statusCode: status,
              ),
      );

      test('success marks the row synced', () async {
        final r = await enqueue(OutboxOperation.update);
        expect(await controller.dispatch(r, () async => 7), 7);
        expect(await statusOf(r.id), 'synced');
      });

      test('offline keeps the row pending and throws queued', () async {
        final r = await enqueue(OutboxOperation.update);
        await expectLater(
          controller.dispatch(
            r,
            () => throw dioErr(DioExceptionType.connectionError),
          ),
          throwsA(isA<QueuedOfflineException>()),
        );
        expect(await statusOf(r.id), 'pending');
        // No longer flagged in-flight, so SyncEngine can replay it.
        expect(await controller.pendingForActiveGroup(), hasLength(1));
      });

      test('a server rejection discards the row and rethrows', () async {
        final r = await enqueue(OutboxOperation.update);
        await expectLater(
          controller.dispatch(
            r,
            () => throw dioErr(DioExceptionType.badResponse, status: 422),
          ),
          throwsA(isA<DioException>()),
        );
        expect(await statusOf(r.id), isNull);
      });

      test('an ambiguous timeout on create is not queued', () async {
        final r = await enqueue(OutboxOperation.create);
        await expectLater(
          controller.dispatch(
            r,
            () => throw dioErr(DioExceptionType.receiveTimeout),
          ),
          throwsA(isA<DioException>()),
        );
        expect(await statusOf(r.id), isNull);
      });

      test('a wrapped NetworkException counts as offline', () {
        expect(
          OutboxController.isOfflineError(
            NetworkException(
              message: 'x',
              details: dioErr(DioExceptionType.connectionTimeout),
            ),
          ),
          isTrue,
        );
      });
    });

    test('remapEntityId repoints pending rows at the server id', () async {
      final r = await controller.enqueue(
        entityType: 'item',
        entityId: 'client-1',
        operation: OutboxOperation.update,
        payload: {'id': 'client-1', 'kind': 'put'},
      );
      await controller.remapEntityId('client-1', 'srv-9');
      final pending = await controller.pendingForActiveGroup();
      expect(pending.single.id, r.id);
      expect(pending.single.entityId, 'srv-9');
      expect(pending.single.payload['kind'], 'put');
    });
  });
}
