// Wave 7 offline: SyncEngine's `wardrobe_item` dispatch. Covers the four
// replay kinds, outbox-ack hashing/409 handling, and the AppException-based
// transient/permanent/session classification that `WardrobeItemsRepository`
// requires (it throws the already-mapped AppException, not a raw
// DioException, unlike every other Tier's repository) — see
// `test/features/wardrobe/fixtures/contracts/outbox.md`.

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/auth_purge.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_offline_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _MockWardrobeItemsRepository extends Mock
    implements WardrobeItemsRepository {}

String _hash(Object? value) =>
    sha256.convert(utf8.encode(jsonEncode(value))).toString();

void main() {
  setUpAll(() {
    registerFallbackValue(const WardrobeWearRequest());
    registerFallbackValue(const WardrobeMoveRequest(pseudoLocation: 'none'));
    registerFallbackValue(
      const WardrobeStatusChangeRequest(newStatus: 'in_use'),
    );
    registerFallbackValue(
      const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
    );
    registerFallbackValue(
      const WardrobeOutboxAckRequest(
        idempotencyKey: '',
        operation: '',
        payloadHash: '',
        responseStatus: 0,
        responseBodyHash: '',
        source: 'offline_replay',
      ),
    );
  });

  late _MockItemsRepository itemsRepo;
  late _MockWardrobeItemsRepository wardrobeRepo;
  late AppDatabase db;
  late OutboxController outbox;
  late ConflictRecordStore conflictStore;
  late int? groupId;
  late SyncEngine engine;

  Future<String> enqueueWear(String itemId, {Map<String, dynamic>? request}) {
    return outbox
        .enqueue(
          entityType: 'wardrobe_item',
          entityId: itemId,
          operation: OutboxOperation.update,
          payload: {
            'id': itemId,
            'kind': 'wear',
            'request': request ?? const WardrobeWearRequest().toJson(),
          },
        )
        .then((r) => r.id);
  }

  setUp(() {
    itemsRepo = _MockItemsRepository();
    wardrobeRepo = _MockWardrobeItemsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    groupId = 1;
    outbox = OutboxController(
      db: db,
      activeGroupId: () => groupId,
      random: Random(7),
    );
    conflictStore = ConflictRecordStore(db: db);
    engine = SyncEngine(
      itemsRepository: itemsRepo,
      outbox: outbox,
      activeGroupId: () => groupId,
      db: db,
      resolver: ConflictResolver(),
      conflictStore: conflictStore,
      wardrobeItemsRepository: wardrobeRepo,
    );
    when(
      () =>
          wardrobeRepo.ackOutbox(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeOutboxAckResult(
        replay: false,
        responseStatus: 200,
        responseBodyHash: 'x',
      ),
    );
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  group('dispatch per kind', () {
    test(
      'wear: replays logWear, acks with a matching payload hash, marks synced',
      () async {
        const request = WardrobeWearRequest(occasion: 'work');
        when(
          () => wardrobeRepo.logWear(
            'item-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const WardrobeLogWearResult(idempotent: false),
        );

        final rowId = await enqueueWear('item-1', request: request.toJson());
        await engine.flushOutbox();

        verify(
          () => wardrobeRepo.logWear(
            'item-1',
            request,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);

        final captured =
            verify(
                  () => wardrobeRepo.ackOutbox(
                    captureAny(),
                    cancelToken: any(named: 'cancelToken'),
                  ),
                ).captured.single
                as WardrobeOutboxAckRequest;
        expect(captured.operation, 'wear');
        expect(captured.source, 'offline_replay');
        expect(captured.payloadHash, _hash(request.toJson()));

        final row = await (db.select(
          db.outboxEntries,
        )..where((t) => t.id.equals(rowId))).getSingle();
        expect(row.status, 'synced');
      },
    );

    test('move: replays moveItem', () async {
      when(
        () => wardrobeRepo.moveItem(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeLocationCurrent(wardrobeProfileId: 'p1'),
      );

      await outbox.enqueue(
        entityType: 'wardrobe_item',
        entityId: 'item-1',
        operation: OutboxOperation.update,
        payload: {
          'id': 'item-1',
          'kind': 'move',
          'request': const WardrobeMoveRequest(
            pseudoLocation: 'laundry_basket',
          ).toJson(),
        },
      );
      await engine.flushOutbox();

      verify(
        () => wardrobeRepo.moveItem(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('status: replays changeStatus', () async {
      when(
        () => wardrobeRepo.changeStatus(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeStatusChangeResponse(
          event: WardrobeStatusEvent(
            id: 'e1',
            groupId: 'g',
            itemId: 'item-1',
            wardrobeProfileId: 'p1',
            status: 'in_laundry',
            source: 'manual',
            transitionedAt: DateTime.utc(2026, 9, 28),
          ),
          timeline: const WardrobeTimeline(currentStatus: 'in_laundry'),
        ),
      );

      await outbox.enqueue(
        entityType: 'wardrobe_item',
        entityId: 'item-1',
        operation: OutboxOperation.update,
        payload: {
          'id': 'item-1',
          'kind': 'status',
          'request': const WardrobeStatusChangeRequest(
            newStatus: 'in_laundry',
          ).toJson(),
        },
      );
      await engine.flushOutbox();

      verify(
        () => wardrobeRepo.changeStatus(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('update: replays updateItem directly, with no baseline conflict fetch '
        '(WardrobeItem carries no updated_at to compare)', () async {
      when(
        () => wardrobeRepo.updateItem(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeItem(
          id: 'item-1',
          groupId: 'g',
          name: 'Updated',
          attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
        ),
      );

      await outbox.enqueue(
        entityType: 'wardrobe_item',
        entityId: 'item-1',
        operation: OutboxOperation.update,
        payload: {
          'id': 'item-1',
          'kind': 'update',
          'request': const WardrobeItemWriteRequest(
            name: 'Updated',
            wardrobeType: 'clothing',
          ).toJson(),
        },
      );
      await engine.flushOutbox();

      verify(
        () => wardrobeRepo.updateItem(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verifyNever(
        () => wardrobeRepo.fetchItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });
  });

  group('outbox ack', () {
    test('409 idempotency conflict records a conflict trace but still marks '
        'the row synced — the mutation already succeeded', () async {
      when(
        () => wardrobeRepo.logWear(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const WardrobeLogWearResult(idempotent: false));
      when(
        () => wardrobeRepo.ackOutbox(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ConflictException(message: 'idempotency_conflict'));

      final rowId = await enqueueWear('item-1');
      await engine.flushOutbox();

      final row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals(rowId))).getSingle();
      expect(row.status, 'synced');

      final conflicts = await conflictStore.unreviewedForGroup(groupId: 1);
      expect(conflicts, hasLength(1));
      expect(conflicts.single.kind, ConflictKind.idempotencyConflict);
      expect(conflicts.single.entityType, 'wardrobe_item');
    });

    test('any other ack failure (e.g. the legacy IsOwner 403) is swallowed and '
        'never undoes the already-successful mutation', () async {
      when(
        () => wardrobeRepo.logWear(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const WardrobeLogWearResult(idempotent: false));
      when(
        () => wardrobeRepo.ackOutbox(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ForbiddenException(message: 'not the account owner'));

      final rowId = await enqueueWear('item-1');
      await engine.flushOutbox();

      final row = await (db.select(
        db.outboxEntries,
      )..where((t) => t.id.equals(rowId))).getSingle();
      expect(row.status, 'synced');
      expect(await conflictStore.unreviewedForGroup(groupId: 1), isEmpty);
    });
  });

  group('AppException classification (repository maps its own errors)', () {
    test(
      'NetworkException is transient: attempts increment, backoff retries',
      () async {
        var callCount = 0;
        when(
          () => wardrobeRepo.logWear(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {
          callCount++;
          if (callCount == 1) {
            throw const NetworkException(message: 'Unable to connect.');
          }
          return const WardrobeLogWearResult(idempotent: false);
        });

        final rowId = await enqueueWear('item-1');
        await engine.flushOutbox();

        var row = await (db.select(
          db.outboxEntries,
        )..where((t) => t.id.equals(rowId))).getSingle();
        expect(row.attempts, 1);
        expect(row.status, 'pending');

        await Future<void>.delayed(const Duration(seconds: 4));

        row = await (db.select(
          db.outboxEntries,
        )..where((t) => t.id.equals(rowId))).getSingle();
        expect(row.status, 'synced');
      },
      timeout: const Timeout(Duration(seconds: 30)),
    );

    test(
      'ValidationException (422) marks the row failed and continues',
      () async {
        when(
          () => wardrobeRepo.changeStatus(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(const ValidationException(message: 'no-op transition'));

        await outbox.enqueue(
          entityType: 'wardrobe_item',
          entityId: 'item-1',
          operation: OutboxOperation.update,
          payload: {
            'id': 'item-1',
            'kind': 'status',
            'request': const WardrobeStatusChangeRequest(
              newStatus: 'in_use',
            ).toJson(),
          },
        );
        await engine.flushOutbox();

        final rows = await db.select(db.outboxEntries).get();
        expect(rows.single.status, 'failed');
      },
    );

    test(
      'SessionExpiredException stops the loop, leaving the row pending',
      () async {
        when(
          () => wardrobeRepo.logWear(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(const SessionExpiredException(message: 'expired'));

        final rowId = await enqueueWear('item-1');
        await engine.flushOutbox();

        final row = await (db.select(
          db.outboxEntries,
        )..where((t) => t.id.equals(rowId))).getSingle();
        expect(row.status, 'pending');
      },
    );
  });

  group('group isolation and concurrency', () {
    test(
      'a row enqueued under a different active group is not flushed',
      () async {
        when(
          () => wardrobeRepo.logWear(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const WardrobeLogWearResult(idempotent: false),
        );

        await enqueueWear('item-1');
        groupId = 2;

        await engine.flushOutbox();
        verifyNever(
          () => wardrobeRepo.logWear(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        );

        groupId = 1;
        await engine.flushOutbox();
        verify(
          () => wardrobeRepo.logWear(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'concurrent flushOutbox calls dispatch a pending row exactly once',
      () async {
        when(
          () => wardrobeRepo.logWear(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const WardrobeLogWearResult(idempotent: false),
        );

        await enqueueWear('item-1');
        await Future.wait([engine.flushOutbox(), engine.flushOutbox()]);

        verify(
          () => wardrobeRepo.logWear(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );
  });

  test('restart: a pending row written by one process survives and replays '
      'once a fresh SyncEngine opens the same file-backed database', () async {
    final dir = Directory.systemTemp.createTempSync('hoomi_wardrobe_restart_');
    final dbFile = File(p.join(dir.path, 'hoomi.db'));
    addTearDown(() {
      if (dbFile.existsSync()) dbFile.deleteSync();
      if (dir.existsSync()) dir.deleteSync(recursive: true);
    });

    final session1 = AppDatabase.forTesting(NativeDatabase(dbFile));
    final outbox1 = OutboxController(db: session1, activeGroupId: () => 1);
    await outbox1.enqueue(
      entityType: 'wardrobe_item',
      entityId: 'item-1',
      operation: OutboxOperation.update,
      payload: {
        'id': 'item-1',
        'kind': 'wear',
        'request': const WardrobeWearRequest().toJson(),
      },
    );
    await session1.close();

    // "Relaunch": a brand-new session opens the same file.
    final session2 = AppDatabase.forTesting(NativeDatabase(dbFile));
    addTearDown(session2.close);
    final outbox2 = OutboxController(db: session2, activeGroupId: () => 1);
    final restartedWardrobeRepo = _MockWardrobeItemsRepository();
    when(
      () => restartedWardrobeRepo.logWear(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeLogWearResult(idempotent: false));
    when(
      () => restartedWardrobeRepo.ackOutbox(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeOutboxAckResult(
        replay: false,
        responseStatus: 200,
        responseBodyHash: 'x',
      ),
    );
    final restartedEngine = SyncEngine(
      itemsRepository: _MockItemsRepository(),
      outbox: outbox2,
      activeGroupId: () => 1,
      db: session2,
      resolver: ConflictResolver(),
      conflictStore: ConflictRecordStore(db: session2),
      wardrobeItemsRepository: restartedWardrobeRepo,
    );
    addTearDown(restartedEngine.dispose);

    await restartedEngine.flushOutbox();

    verify(
      () => restartedWardrobeRepo.logWear(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    final rows = await session2.select(session2.outboxEntries).get();
    expect(rows.single.status, 'synced');
  });

  test(
    'logout purge removes pending wardrobe outbox rows and cached entries',
    () async {
      await enqueueWear('item-1');
      await db
          .into(db.cachedEntities)
          .insertOnConflictUpdate(
            CachedEntitiesCompanion.insert(
              id: '1:wardrobe_item:item-1',
              groupId: 1,
              entityType: 'wardrobe_item',
              entityId: 'item-1',
              payloadJson: '{}',
              updatedAt: 0,
            ),
          );

      await purgeUserDataOnLogout(db);

      expect(await db.select(db.outboxEntries).get(), isEmpty);
      expect(await db.select(db.cachedEntities).get(), isEmpty);
    },
  );
}
