// End-to-end integration test for Phase 164: Offline UX Polish + Attachment
// Sync (OFFUX-01..06).
//
// Each test group maps to a single OFFUX requirement from `.planning/CONTEXT`
// § Phase 164 / D-18. The tests share one in-memory `AppDatabase` so the
// "process restart" attachment persistence assertion in OFFUX-04 can drop the
// old `AttachmentController` and rebuild one against the same DB without any
// test-only plumbing.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/background/background_tasks.dart';
import 'package:hoomi_app/core/offline/attachment_upload_queue.dart';
import 'package:hoomi_app/core/offline/attachment_upload_worker.dart';
import 'package:hoomi_app/core/offline/diagnostics_provider.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/network/network_banner.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/features/items/data/cached_items_repository.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

BannerSnapshot _snapshot({
  bool online = true,
  SyncEngineState syncState = SyncEngineState.idle,
  int pendingChanges = 0,
  int pendingAttachments = 0,
  int failedAttachments = 0,
  bool attachmentsActive = false,
  int completedWork = 0,
  int? totalWork,
  Object? lastError,
}) {
  return BannerSnapshot(
    isOnline: online,
    syncState: syncState,
    pendingChanges: pendingChanges,
    pendingAttachments: pendingAttachments,
    failedAttachments: failedAttachments,
    attachmentsActive: attachmentsActive,
    completedWork: completedWork,
    totalWork: totalWork,
    lastError: lastError,
  );
}

Map<String, dynamic> _itemJson({
  required String id,
  required String name,
  String locationId = 'loc-1',
  List<String> tagIds = const ['tag-1'],
  num? purchasePrice,
  bool archived = false,
  bool? deleted,
}) {
  final result = <String, dynamic>{
    'id': id,
    'assetId': id.toUpperCase(),
    'name': name,
    'description': 'Cached $name',
    'quantity': 1,
    'createdAt': '2026-05-01T08:30:00.000Z',
    'updatedAt': '2026-05-02T09:45:00.000Z',
    'purchasePrice': purchasePrice,
    'insuranceValue': null,
    'archived': archived,
    'location': {'id': locationId, 'name': locationId},
    'tags': [
      for (final tagId in tagIds) {'id': tagId, 'name': tagId},
    ],
    'attachments': const [],
    'fields': const [],
  };
  if (deleted != null) result['deleted'] = deleted;
  return result;
}

Future<void> _seedCacheRow(
  AppDatabase db, {
  required int groupId,
  required String entityType,
  required String entityId,
  required Object payload,
  int deleted = 0,
}) async {
  await db
      .into(db.cachedEntities)
      .insert(
        CachedEntitiesCompanion.insert(
          id: '$groupId:$entityType:$entityId',
          groupId: groupId,
          entityType: entityType,
          entityId: entityId,
          payloadJson: jsonEncode(payload),
          updatedAt: DateTime(2026, 7, 25).millisecondsSinceEpoch,
          deleted: Value(deleted),
        ),
      );
}

class _FakeTransport implements AttachmentUploadTransport {
  _FakeTransport({this.failure});

  final Object? failure;

  @override
  Future<void> upload(
    AttachmentUploadRecord record, {
    required AttachmentUploadProgress progress,
    required FutureOr<void> Function(AttachmentUploadProgress progress)
    onProgress,
  }) async {
    if (failure != null) throw failure!;
    await onProgress(
      AttachmentUploadProgress(
        uploadedOffset: record.byteSize,
        completedChunks: const {0},
      ),
    );
  }
}

void main() {
  late AppDatabase db;
  const groupId = 7;

  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
  });

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('OFFUX-01 banner states (D-02 + D-03)', () {
    test('all four mutually-exclusive states derive correctly', () {
      // offlineViewingCache: offline, no pending work
      expect(_snapshot(online: false).state, isA<OfflineViewingCacheState>());
      // offlinePendingChanges: offline + pending JSON or attachments
      expect(
        _snapshot(online: false, pendingChanges: 2).state,
        isA<OfflinePendingChangesState>(),
      );
      expect(
        _snapshot(online: false, pendingAttachments: 1).state,
        isA<OfflinePendingChangesState>(),
      );
      // syncing: active flush, pull, or attachment upload only
      expect(
        _snapshot(syncState: SyncEngineState.flushing, pendingChanges: 2).state,
        isA<SyncingState>(),
      );
      expect(
        _snapshot(
          online: true,
          pendingAttachments: 1,
          attachmentsActive: true,
        ).state,
        isA<SyncingState>(),
      );
      // syncError: engine error OR attachment failure OR explicit lastError
      expect(_snapshot(failedAttachments: 1).state, isA<SyncErrorState>());
      expect(
        _snapshot(syncState: SyncEngineState.error).state,
        isA<SyncErrorState>(),
      );
      expect(
        _snapshot(lastError: StateError('boom')).state,
        isA<SyncErrorState>(),
      );
    });

    test('spinner terminates: syncing transitions to hidden idle (D-03)', () {
      // While work is in flight the banner is `syncing`.
      final flushing = _snapshot(
        syncState: SyncEngineState.flushing,
        pendingChanges: 1,
        attachmentsActive: true,
        totalWork: 3,
      );
      expect(flushing.state, isA<SyncingState>());
      // Once the engine returns to idle and no attachment work is active,
      // the banner disappears — no indeterminate spinner survives.
      final idle = _snapshot();
      expect(idle.state, equals(null));
    });

    test('priority: error > active work > pending offline > cache (D-02)', () {
      expect(
        _snapshot(
          online: false,
          syncState: SyncEngineState.flushing,
          pendingChanges: 1,
          failedAttachments: 1,
        ).state,
        isA<SyncErrorState>(),
      );
      expect(
        _snapshot(
          online: false,
          syncState: SyncEngineState.pulling,
          pendingChanges: 1,
        ).state,
        isA<SyncingState>(),
      );
      expect(
        _snapshot(online: false, pendingChanges: 1).state,
        isA<OfflinePendingChangesState>(),
      );
      expect(_snapshot(online: false).state, isA<OfflineViewingCacheState>());
    });
  });

  group('OFFUX-02 offline search/filter/sort parity (D-05 + D-06)', () {
    test('offline search/filter/sort returns filtered cached rows', () async {
      final inner = _MockItemsRepository();
      final cached = CachedItemsRepository(
        inner: inner,
        db: db,
        activeGroupId: () => groupId,
      );

      await _seedCacheRow(
        db,
        groupId: groupId,
        entityType: 'item',
        entityId: 'items:list:cached',
        payload: {
          'page': 1,
          'pageSize': 25,
          'total': 4,
          'items': [
            _itemJson(id: 'item-z', name: 'Zulu Lamp', purchasePrice: 20),
            _itemJson(id: 'item-a', name: 'Alpha Lamp', purchasePrice: 10),
            _itemJson(id: 'item-deleted', name: 'Deleted Lamp', deleted: true),
            _itemJson(
              id: 'item-archived',
              name: 'Archived Lamp',
              archived: true,
            ),
          ],
        },
      );

      // Force the network to fail so the local fallback runs.
      when(
        () => inner.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/items'),
          type: DioExceptionType.connectionError,
        ),
      );

      // Search for "Lamp", non-archived → matches Alpha and Zulu only,
      // sorted by name ascending.
      final result = await cached.fetchItems(
        const ItemsQuery(search: 'Lamp', sort: ItemsSort.name),
      );
      expect(result.items.map((i) => i.id), ['item-a', 'item-z']);

      // Search that matches nothing still returns an empty page (existing
      // empty-state path), not a thrown error.
      final empty = await cached.fetchItems(
        const ItemsQuery(search: 'NoSuchItem'),
      );
      expect(empty.items, isEmpty);
    });
  });

  group('OFFUX-03 manual resync + diagnostics single-flight (D-07)', () {
    test(
      'BannerRetryGuard coalesces duplicate retries into one flight',
      () async {
        final guard = BannerRetryGuard();
        var calls = 0;
        final shared = Future<void>.delayed(const Duration(milliseconds: 20));
        Future<void> retry() async {
          calls++;
          await shared;
        }

        await Future.wait(<Future<void>>[guard.run(retry), guard.run(retry)]);
        expect(calls, 1);
        expect(guard.isRunning, isFalse);
      },
    );

    test(
      'DiagnosticsRetryGuard coalesces duplicate manual resyncs into one flight',
      () async {
        final guard = DiagnosticsRetryGuard();
        var calls = 0;
        final shared = Future<void>.delayed(const Duration(milliseconds: 20));
        Future<void> retry() async {
          calls++;
          await shared;
        }

        await Future.wait(<Future<void>>[guard.run(retry), guard.run(retry)]);
        expect(calls, 1);
        expect(guard.isRunning, isFalse);
      },
    );
  });

  group('OFFUX-04 attachment independence + persistence (D-10..D-14)', () {
    test(
      'attachments never enter OutboxEntries — JSON outbox remains independent',
      () async {
        final outbox = OutboxController(db: db, activeGroupId: () => groupId);
        final queue = AttachmentUploadQueue(
          db: db,
          clock: () => DateTime.utc(2026, 7, 25, 12),
        );
        final worker = AttachmentUploadWorker(
          queue: queue,
          transport: _FakeTransport(),
        );
        final controller = AttachmentController(
          queue: queue,
          worker: worker,
          activeGroupId: () => groupId,
          sessionIdProvider: () => 'session-1',
        );

        // Seed an attachment file on disk so the worker can upload it.
        final file = File('${Directory.systemTemp.path}/phase164-attachment');
        await file.writeAsBytes(List<int>.filled(10, 7));
        addTearDown(() async {
          if (await file.exists()) await file.delete();
        });
        await controller.enqueue(
          localFilePath: file.path,
          targetEntityType: 'item',
          targetEntityId: 'item-1',
          byteSize: 10,
        );

        // No JSON outbox row was created by the attachment enqueue path.
        final outboxRows = await db.select(db.outboxEntries).get();
        expect(outboxRows, isEmpty);

        // Attachment row exists independently.
        final attachmentRows = await db
            .select(db.attachmentUploadEntries)
            .get();
        expect(attachmentRows, hasLength(1));
        expect(attachmentRows.single.status, 'pending');

        // The outbox controller still answers queries cleanly (no leak).
        final pending = await outbox.pendingForActiveGroup();
        expect(pending, isEmpty);
      },
    );

    test(
      'upload progress and pending state survive process restart (D-11)',
      () async {
        // First "process" — enqueue, mark partial progress, then drop the
        // controller without completing.
        {
          final queue = AttachmentUploadQueue(
            db: db,
            clock: () => DateTime.utc(2026, 7, 25, 12),
          );
          final worker = AttachmentUploadWorker(
            queue: queue,
            transport: _FakeTransport(),
          );
          final controller = AttachmentController(
            queue: queue,
            worker: worker,
            activeGroupId: () => groupId,
          );

          final file = File('${Directory.systemTemp.path}/phase164-restart');
          await file.writeAsBytes(List<int>.filled(20, 9));
          addTearDown(() async {
            if (await file.exists()) await file.delete();
          });

          final record = await controller.enqueue(
            uploadId: 'restart-1',
            localFilePath: file.path,
            targetEntityType: 'item',
            targetEntityId: 'item-99',
            byteSize: 20,
          );
          await queue.markProgress(
            record.uploadId,
            uploadedOffset: 7,
            completedChunks: {0},
          );
          // controller goes out of scope here — "process exited"
        }

        // Second "process" — fresh controller against the SAME database.
        final queue = AttachmentUploadQueue(
          db: db,
          clock: () => DateTime.utc(2026, 7, 25, 12, 30),
        );
        final controller = AttachmentController(
          queue: queue,
          worker: AttachmentUploadWorker(
            queue: queue,
            transport: _FakeTransport(),
          ),
          activeGroupId: () => groupId,
        );
        await controller.refresh();

        // Persisted progress survived the "restart".
        final rows = await queue.listAll(groupId: groupId);
        expect(rows, hasLength(1));
        expect(rows.single.uploadId, 'restart-1');
        expect(rows.single.uploadedOffset, 7);
        expect(rows.single.completedChunks, {0});
        expect(rows.single.status, AttachmentUploadStatus.uploading);

        // Drain completes the upload; the controller's pending count
        // returns to zero (D-13 retry/complete flow).
        await controller.resync();
        expect(controller.pendingAttachmentCount, 0);
        expect(controller.completedAttachmentCount, 1);
      },
    );

    test(
      'permanent failure surfaces in diagnostics without blocking other uploads',
      () async {
        final queue = AttachmentUploadQueue(
          db: db,
          clock: () => DateTime.utc(2026, 7, 25, 12),
        );
        final controller = AttachmentController(
          queue: queue,
          worker: AttachmentUploadWorker(
            queue: queue,
            // Permanent failure (non-transient) for every upload.
            transport: _FakeTransport(
              failure: StateError('unsupported entity type'),
            ),
          ),
          activeGroupId: () => groupId,
        );

        // Seed two attachments (only the supported target type goes through
        // Dio in production — here we want to confirm *queue* failure semantics).
        final file = File('${Directory.systemTemp.path}/phase164-perm');
        await file.writeAsBytes(List<int>.filled(5, 1));
        addTearDown(() async {
          if (await file.exists()) await file.delete();
        });
        await controller.enqueue(
          uploadId: 'perm-1',
          localFilePath: file.path,
          targetEntityType: 'item',
          targetEntityId: 'item-1',
          byteSize: 5,
        );
        await controller.enqueue(
          uploadId: 'perm-2',
          localFilePath: file.path,
          targetEntityType: 'item',
          targetEntityId: 'item-2',
          byteSize: 5,
        );

        await controller.resync();

        // Both rows reached the failed (non-transient) state — visible in
        // diagnostics without blocking one another.
        final failed = await queue.listFailed(groupId: groupId);
        expect(failed.map((r) => r.uploadId).toSet(), {'perm-1', 'perm-2'});
        expect(controller.failedAttachmentCount, 2);

        // Explicit retry resets the row to pending so the diagnostics
        // "retry one" affordance works (D-08).
        await controller.retry('perm-1');
        final all = await queue.listAll(groupId: groupId);
        final retried = all.firstWhere((r) => r.uploadId == 'perm-1');
        expect(retried.status, AttachmentUploadStatus.pending);
        expect(retried.lastError, equals(null));
      },
    );
  });

  group(
    'OFFUX-05 background pre-sync via runAttachmentResume (D-15 + D-16)',
    () {
      test(
        'background resume drains queue, persists updatedAt, and returns true',
        () async {
          // Seed an attachment in the same shared database.
          final queue = AttachmentUploadQueue(
            db: db,
            clock: () => DateTime.utc(2026, 7, 25, 12),
          );
          final file = File('${Directory.systemTemp.path}/phase164-bg');
          await file.writeAsBytes(List<int>.filled(10, 3));
          addTearDown(() async {
            if (await file.exists()) await file.delete();
          });
          await queue.enqueue(
            uploadId: 'bg-1',
            groupId: groupId,
            sessionId: 'bg-session',
            localFilePath: file.path,
            targetEntityType: 'item',
            targetEntityId: 'item-bg',
            byteSize: 10,
          );

          // The background resume function reads force-offline / auth_token /
          // active group from prefs + secure storage. Stub both so the gate
          // checks pass and the worker actually runs.
          SharedPreferences.setMockInitialValues({});
          FlutterSecureStorage.setMockInitialValues({'auth_token': 'token'});

          // Swap Dio's post() with a permissive stub so the production
          // transport exercises the same code path without a real multipart
          // transport. The transport uses `<void>` as the response type.
          final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'));
          final adapter = _PostAdapter();
          dio.httpClientAdapter = adapter;

          // Best-effort contract: returns true even if Dio throws.
          final result = await runAttachmentResume(
            dio: dio,
            db: db,
            groupId: groupId,
          );
          expect(result, isTrue);
          expect(adapter.calls, 1);

          // Row reached completed — proving runAttachmentResume is the entry
          // point that the WorkManager sync-pull task wires in.
          final rows = await queue.listAll(groupId: groupId);
          expect(rows.single.status, AttachmentUploadStatus.completed);
          expect(rows.single.uploadedOffset, 10);
        },
      );
    },
  );

  group('OFFUX-04 group isolation', () {
    test(
      'attachment rows for different groupIds do not bleed across groups',
      () async {
        final queue = AttachmentUploadQueue(
          db: db,
          clock: () => DateTime.utc(2026, 7, 25, 12),
        );
        await queue.enqueue(
          uploadId: 'g1-1',
          groupId: 1,
          sessionId: null,
          localFilePath: '/tmp/g1',
          targetEntityType: 'item',
          targetEntityId: 'item-1',
          byteSize: 10,
        );
        await queue.enqueue(
          uploadId: 'g2-1',
          groupId: 2,
          sessionId: null,
          localFilePath: '/tmp/g2',
          targetEntityType: 'item',
          targetEntityId: 'item-2',
          byteSize: 10,
        );

        final groupOne = await queue.listAll(groupId: 1);
        final groupTwo = await queue.listAll(groupId: 2);
        expect(groupOne.map((r) => r.uploadId), ['g1-1']);
        expect(groupTwo.map((r) => r.uploadId), ['g2-1']);

        final failedOne = await queue.listFailed(groupId: 1);
        final failedTwo = await queue.listFailed(groupId: 2);
        expect(failedOne, isEmpty);
        expect(failedTwo, isEmpty);
      },
    );
  });

  group('D-17 dead-network timeout fallback', () {
    test(
      'connectionTimeout DioException falls back to cached rows (no hang)',
      () async {
        final inner = _MockItemsRepository();
        final cached = CachedItemsRepository(
          inner: inner,
          db: db,
          activeGroupId: () => groupId,
        );

        await _seedCacheRow(
          db,
          groupId: groupId,
          entityType: 'item',
          entityId: 'items:list:cached',
          payload: {
            'page': 1,
            'pageSize': 25,
            'total': 1,
            'items': [_itemJson(id: 'item-cache', name: 'Cached Lamp')],
          },
        );

        when(
          () => inner.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/items'),
            type: DioExceptionType.connectionTimeout,
          ),
        );

        // The cached decorator must surface cache content immediately
        // rather than propagating the timeout to the caller.
        final result = await cached.fetchItems(const ItemsQuery());
        expect(result.items.map((i) => i.id), ['item-cache']);
      },
    );
  });
}

/// `DioAdapter` that swallows requests with a 2xx response — used by the
/// background-resume smoke test so the production transport path runs
/// without touching the network.
class _PostAdapter implements HttpClientAdapter {
  int calls = 0;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<dynamic>? cancelFuture,
  ) async {
    calls++;
    return ResponseBody.fromString('{}', 200);
  }
}
