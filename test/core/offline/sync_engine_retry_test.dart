import 'dart:math';

import 'package:dio/dio.dart';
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
  });

  late _MockItemsRepository itemsRepository;
  late AppDatabase db;
  late OutboxController outbox;
  late int? activeGroupId;
  late SyncEngine engine;

  final requestOptions = RequestOptions(path: '/items');

  ItemSummary sampleSummary(String id) {
    return ItemSummary(
      id: id,
      assetId: 'A-$id',
      name: 'Item $id',
      quantity: 1,
      createdAt: DateTime(2026, 7, 25),
      updatedAt: DateTime(2026, 7, 25),
    );
  }

  Future<String> enqueueCreate(String name) async {
    final request = ItemCreateRequest(name: name, locationId: 'loc-1');
    final record = await outbox.enqueue(
      entityType: 'item',
      entityId: 'client-$name',
      operation: OutboxOperation.create,
      payload: {'id': 'client-$name', 'request': request.toJson()},
    );
    return record.id;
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
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  test(
    'a transient failure (network error, no HTTP response) increments '
    'attempts and schedules a backoff-delayed retry that eventually flushes',
    () async {
      var callCount = 0;
      when(
        () => itemsRepository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        callCount++;
        if (callCount == 1) {
          throw DioException(
            requestOptions: requestOptions,
            type: DioExceptionType.connectionError,
          );
        }
        final request =
            invocation.positionalArguments.first as ItemCreateRequest;
        return sampleSummary(request.name);
      });

      final rowId = await enqueueCreate('retry-me');

      await engine.flushOutbox();

      // First attempt failed transiently: attempts incremented, row stays
      // pending, no status change yet.
      var row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals(rowId))).getSingle();
      expect(row.attempts, 1);
      expect(row.status, 'pending');
      verify(
        () => itemsRepository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      // Wait past the scheduled backoff delay (attempt 1 -> at most 3s
      // with jitter) for the Timer-triggered retry to run and succeed.
      await Future<void>.delayed(const Duration(seconds: 4));

      row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals(rowId))).getSingle();
      expect(row.status, 'synced');
      verify(
        () => itemsRepository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    },
    timeout: const Timeout(Duration(seconds: 30)),
  );

  test('a permanent 4xx (422) marks the entry failed and the loop continues to '
      'the next pending entry in the same call', () async {
    when(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      final request = invocation.positionalArguments.first as ItemCreateRequest;
      if (request.name == 'reject-me') {
        throw DioException(
          requestOptions: requestOptions,
          response: Response(requestOptions: requestOptions, statusCode: 422),
        );
      }
      return sampleSummary(request.name);
    });

    final failId = await enqueueCreate('reject-me');
    final okId = await enqueueCreate('accept-me');

    await engine.flushOutbox();

    final failRow = await (db.select(
      db.outboxEntries,
    )..where((t) => t.id.equals(failId))).getSingle();
    expect(failRow.status, 'failed');

    final okRow = await (db.select(
      db.outboxEntries,
    )..where((t) => t.id.equals(okId))).getSingle();
    expect(okRow.status, 'synced');

    verify(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(2);

    final pending = await outbox.pendingForActiveGroup();
    expect(pending, isEmpty);
  });

  test('a 401 (exhausted refresh) stops the loop, leaving the entry pending '
      'and never dispatching the next pending entry', () async {
    when(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      final request = invocation.positionalArguments.first as ItemCreateRequest;
      if (request.name == 'unauthorized-me') {
        throw DioException(
          requestOptions: requestOptions,
          response: Response(requestOptions: requestOptions, statusCode: 401),
        );
      }
      return sampleSummary(request.name);
    });

    final blockedId = await enqueueCreate('unauthorized-me');
    await enqueueCreate('never-reached');

    await engine.flushOutbox();

    final blockedRow = await (db.select(
      db.outboxEntries,
    )..where((t) => t.id.equals(blockedId))).getSingle();
    expect(blockedRow.status, 'pending');

    // The loop stopped after the 401 — the second entry was never
    // dispatched, so exactly one call fired total.
    verify(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);

    final pending = await outbox.pendingForActiveGroup();
    expect(pending, hasLength(2));
  });

  test('a non-HTTP dispatch error fails that row without blocking the '
      'rest of the queue', () async {
    when(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      final request = invocation.positionalArguments.first as ItemCreateRequest;
      return sampleSummary('srv-${request.name}');
    });
    // Malformed payload: no 'request' key -> TypeError in _dispatchItem.
    final bad = await outbox.enqueue(
      entityType: 'item',
      entityId: 'client-bad',
      operation: OutboxOperation.create,
      payload: {'id': 'client-bad'},
    );
    final goodId = await enqueueCreate('good');

    await engine.flushOutbox();

    final rows = {
      for (final r in await db.select(db.outboxEntries).get()) r.id: r.status,
    };
    expect(rows[bad.id], 'failed');
    expect(rows[goodId], 'synced');
  });

  test('a replayed create repoints queued edits of the placeholder at the '
      'server id', () async {
    when(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => sampleSummary('srv-1'));
    when(
      () => itemsRepository.deleteItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => itemsRepository.fetchItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(
      DioException(
        requestOptions: requestOptions,
        response: Response(requestOptions: requestOptions, statusCode: 404),
      ),
    );
    await enqueueCreate('x');
    await outbox.enqueue(
      entityType: 'item',
      entityId: 'client-x',
      operation: OutboxOperation.delete,
      payload: {'id': 'client-x'},
    );

    await engine.flushOutbox();

    // No pre-fetch any more: the repointed delete goes straight out.
    verify(
      () => itemsRepository.deleteItem(
        'srv-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });
}
