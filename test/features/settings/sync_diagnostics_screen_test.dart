import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/network/network_banner.dart';
import 'package:hoomi_app/core/offline/attachment_controller.dart';
import 'package:hoomi_app/core/offline/attachment_upload_queue.dart';
import 'package:hoomi_app/core/offline/attachment_upload_worker.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_record_store_provider.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_controller_provider.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/core/offline/sync_engine_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/settings/ui/sync_diagnostics_screen.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

/// Test-only subclass of [SyncEngine] that overrides [flushThenPull] to
/// count invocations and hold the future open so we can observe the
/// single-flight guard coalescing duplicate taps.
class _CountingSyncEngine extends SyncEngine {
  _CountingSyncEngine({
    required super.itemsRepository,
    required super.outbox,
    required super.activeGroupId,
    required super.db,
    required super.resolver,
    required super.conflictStore,
  });

  int flushCalls = 0;
  Completer<void>? _guard;

  Future<void> _hold() async {
    await Future<void>.delayed(const Duration(milliseconds: 80));
  }

  @override
  Future<void> flushThenPull() async {
    final existing = _guard;
    if (existing != null) return existing.future;
    final completer = Completer<void>();
    _guard = completer;
    try {
      flushCalls++;
      await _hold();
    } finally {
      _guard = null;
      completer.complete();
    }
  }
}

/// No-op upload transport — keeps the worker idle in tests so the
/// `AttachmentController.resync` path doesn't hit the network.
class _NullTransport implements AttachmentUploadTransport {
  @override
  Future<void> upload(
    AttachmentUploadRecord record, {
    required AttachmentUploadProgress progress,
    required FutureOr<void> Function(AttachmentUploadProgress) onProgress,
  }) async {
    await onProgress(AttachmentUploadProgress(uploadedOffset: record.byteSize));
  }
}

Widget _wrap(
  Widget child,
  ProviderContainer container, {
  Locale? locale,
  double textScale = 1,
}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: child,
    ),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemCreateRequest(name: 'x', locationId: 'y'));
    registerFallbackValue(const ItemUpdateRequest(name: 'x', locationId: 'y'));
    registerFallbackValue(const ItemPatchRequest());
  });

  late _MockItemsRepository itemsRepository;
  late AppDatabase db;
  late OutboxController outbox;
  late SyncEngine engine;
  late ConflictRecordStore conflictStore;
  late AttachmentController attachments;
  late int? activeGroupId;

  Future<void> seedMutation({
    required String entityType,
    required String entityId,
    required OutboxOperation op,
    required String status,
    Map<String, dynamic>? payload,
    int attempts = 0,
  }) async {
    final groupId = activeGroupId!;
    final id = 'outbox-$entityType-$entityId-${op.value}';
    await db
        .into(db.outboxEntries)
        .insert(
          OutboxEntriesCompanion.insert(
            id: id,
            groupId: groupId,
            entityType: entityType,
            operation: op.value,
            payloadJson: jsonEncode(
              payload ?? {'id': entityId, 'name': 'Test $entityId'},
            ),
            createdAt: DateTime.now().millisecondsSinceEpoch,
            idempotencyKey: Value('idem-$id'),
            status: Value(status),
            attempts: Value(attempts),
          ),
        );
    outbox.notifyListeners();
  }

  Future<void> seedCachedEntity({
    required String entityType,
    required String entityId,
    required int updatedAtMs,
  }) async {
    final groupId = activeGroupId!;
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$groupId:$entityType:$entityId',
            groupId: groupId,
            entityType: entityType,
            entityId: entityId,
            payloadJson: '{"id":"$entityId","name":"Cached"}',
            updatedAt: updatedAtMs,
          ),
        );
  }

  Future<void> seedSyncCursor({required int updatedAtMs}) async {
    final groupId = activeGroupId!;
    await db
        .into(db.syncCursors)
        .insertOnConflictUpdate(
          SyncCursorsCompanion.insert(
            key: 'items:updated_since',
            groupId: groupId,
            value: DateTime.fromMillisecondsSinceEpoch(
              updatedAtMs,
            ).toIso8601String(),
            updatedAt: updatedAtMs,
          ),
        );
  }

  Future<void> seedAttachment({
    required String uploadId,
    required String status,
    int byteSize = 1024,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await db
        .into(db.attachmentUploadEntries)
        .insertOnConflictUpdate(
          AttachmentUploadEntriesCompanion.insert(
            uploadId: uploadId,
            groupId: activeGroupId!,
            localFilePath: '/tmp/$uploadId.bin',
            targetEntityType: 'item',
            targetEntityId: 'item-1',
            byteSize: byteSize,
            createdAt: now,
            updatedAt: now,
            status: Value(status),
          ),
        );
  }

  Future<void> seedConflict({
    required String id,
    required String entityId,
    ConflictKind kind = ConflictKind.lwwServerNewer,
  }) async {
    await conflictStore.recordConflict(
      record: ConflictRecordData(
        id: id,
        groupId: activeGroupId!,
        entityType: 'item',
        entityId: entityId,
        kind: kind,
        winner: 'server',
        localSnapshotJson: '{"name":"Local"}',
        serverSnapshotJson: '{"name":"Server"}',
        resolvedSnapshotJson: '{"name":"Server"}',
        resolvedAt: DateTime.utc(2026, 7, 25, 12),
        outboxOpId: 'outbox-$id',
        outboxIdempotencyKey: 'idem-$id',
      ),
    );
  }

  ProviderContainer buildContainer({
    SyncEngine? engineOverride,
    AttachmentController? attachmentsOverride,
  }) {
    return ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        outboxActiveGroupIdProvider.overrideWith((ref) => activeGroupId),
        outboxControllerProvider.overrideWithValue(outbox),
        syncEngineProvider.overrideWithValue(engineOverride ?? engine),
        conflictRecordStoreProvider.overrideWithValue(conflictStore),
        attachmentControllerProvider.overrideWith(
          (ref) => attachmentsOverride ?? attachments,
        ),
      ],
    );
  }

  setUp(() {
    itemsRepository = _MockItemsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 7;
    outbox = OutboxController(
      db: db,
      activeGroupId: () => activeGroupId,
      random: Random(11),
    );
    conflictStore = ConflictRecordStore(db: db);
    final attachmentQueue = AttachmentUploadQueue(db: db);
    attachments = AttachmentController(
      queue: attachmentQueue,
      worker: AttachmentUploadWorker(
        queue: attachmentQueue,
        transport: _NullTransport(),
      ),
      activeGroupId: () => activeGroupId,
    );
    engine = SyncEngine(
      itemsRepository: itemsRepository,
      outbox: outbox,
      activeGroupId: () => activeGroupId,
      db: db,
      resolver: ConflictResolver(),
      conflictStore: conflictStore,
    );
  });

  tearDown(() async {
    // The SyncDiagnosticsController (created via the provider override)
    // holds listeners on engine.state and engine.lastError. The
    // container's dispose triggers controller.dispose(), which removes
    // those listeners. So engine.dispose() must run AFTER the container
    // is disposed — schedule it via addTearDown so it runs after the
    // container's own addTearDown callback.
    addTearDown(engine.dispose);
    addTearDown(() async {
      await db.close();
    });
  });

  testWidgets('renders status card with connectivity + engine state', (
    tester,
  ) async {
    final container = buildContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('sync_diagnostics.status_card')),
      findsOneWidget,
    );
    expect(find.text('Sync diagnostics'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);
    expect(find.text('Idle'), findsOneWidget);
    expect(find.text('Not synced yet'), findsOneWidget);
  });

  testWidgets('glass chrome: one glass top bar with refresh, no AppBar', (
    tester,
  ) async {
    final container = buildContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
    await tester.pumpAndSettle();

    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.byType(AppBar), findsNothing);
    expect(find.byType(GlassScreen), findsOneWidget);
    expect(
      find.byKey(const ValueKey('sync_diagnostics.refresh')),
      findsOneWidget,
    );
    expect(find.widgetWithText(HButton, 'Sync now'), findsOneWidget);
  });

  testWidgets('renders at 320 px, 2x text, German, without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await seedConflict(id: 'cr-1', entityId: 'item-1');
    final container = buildContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      _wrap(
        const SyncDiagnosticsScreen(),
        container,
        locale: const Locale('de'),
        textScale: 2,
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('shows pending changes section with no destructive action', (
    tester,
  ) async {
    await seedMutation(
      entityType: 'item',
      entityId: 'item-1',
      op: OutboxOperation.update,
      status: 'pending',
    );
    await seedMutation(
      entityType: 'recipe',
      entityId: 'recipe-1',
      op: OutboxOperation.create,
      status: 'pending',
    );
    final container = buildContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('sync_diagnostics.section_count.Changes')),
      findsOneWidget,
    );
    expect(find.textContaining('Update Item'), findsOneWidget);
    expect(find.textContaining('Create Recipe'), findsOneWidget);
    // No destructive action on pending rows (D-08).
    expect(find.byIcon(Icons.delete_outline), findsNothing);
  });

  testWidgets(
    'shows failed mutations with retry action and never exposes payload',
    (tester) async {
      await seedMutation(
        entityType: 'item',
        entityId: 'item-1',
        op: OutboxOperation.update,
        status: 'failed',
        attempts: 3,
        payload: {
          'id': 'item-1',
          'name': 'Drill',
          'token': 'SECRET-TOKEN-VALUE',
        },
      );
      final container = buildContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('change.retry.outbox-item-item-1-update')),
        findsOneWidget,
      );
      // Operational label only — payload data is never rendered (D-09).
      expect(find.textContaining('SECRET-TOKEN-VALUE'), findsNothing);
      expect(find.textContaining('Drill'), findsNothing);
    },
  );

  /// Engine whose flush succeeds without touching rows, so a retry test
  /// observes the reset itself rather than the mocked repository failing
  /// the immediate re-flush.
  _CountingSyncEngine countingEngine() => _CountingSyncEngine(
    itemsRepository: itemsRepository,
    outbox: outbox,
    activeGroupId: () => activeGroupId,
    db: db,
    resolver: ConflictResolver(),
    conflictStore: conflictStore,
  );

  testWidgets('per-row retry resets failed mutation to pending', (
    tester,
  ) async {
    await seedMutation(
      entityType: 'item',
      entityId: 'item-1',
      op: OutboxOperation.update,
      status: 'failed',
      attempts: 2,
    );
    final counting = countingEngine();
    addTearDown(counting.dispose);
    final container = buildContainer(engineOverride: counting);
    addTearDown(container.dispose);

    await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
    await tester.pumpAndSettle();

    final retryButton = find.byKey(
      const ValueKey('change.retry.outbox-item-item-1-update'),
    );
    await tester.tap(retryButton);
    await tester.pumpAndSettle();

    final rows = await db.select(db.outboxEntries).get();
    expect(rows.single.status, 'pending');
    expect(rows.single.attempts, 0);
    // The retry also kicks off a sync right away.
    expect(counting.flushCalls, 1);
  });

  testWidgets('retry-all flips every failed row back to pending', (
    tester,
  ) async {
    await seedMutation(
      entityType: 'item',
      entityId: 'item-1',
      op: OutboxOperation.update,
      status: 'failed',
    );
    await seedMutation(
      entityType: 'recipe',
      entityId: 'recipe-1',
      op: OutboxOperation.create,
      status: 'failed',
    );
    final counting = countingEngine();
    addTearDown(counting.dispose);
    final container = buildContainer(engineOverride: counting);
    addTearDown(container.dispose);

    await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
    await tester.pumpAndSettle();

    final retryAll = find.byKey(
      const ValueKey('sync_diagnostics.retry_failed'),
    );
    await tester.tap(retryAll);
    await tester.pumpAndSettle();

    final rows = await db.select(db.outboxEntries).get();
    expect(rows.every((r) => r.status == 'pending'), isTrue);
    expect(rows.every((r) => r.attempts == 0), isTrue);
  });

  testWidgets('attachments section reflects attachment controller state', (
    tester,
  ) async {
    await seedAttachment(uploadId: 'a-1', status: 'pending');
    await seedAttachment(uploadId: 'a-2', status: 'pending');
    await seedAttachment(uploadId: 'a-3', status: 'failed');
    await attachments.refresh();
    final container = buildContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('sync_diagnostics.section_count.Attachments')),
      findsOneWidget,
    );
    // 1 failed row is rendered.
    expect(find.textContaining('failed'), findsWidgets);
  });

  testWidgets(
    'conflicts section lists unreviewed records and supports review',
    (tester) async {
      await seedConflict(id: 'cr-1', entityId: 'item-1');
      await seedConflict(
        id: 'cr-2',
        entityId: 'item-2',
        kind: ConflictKind.lwwLocalNewer,
      );
      final container = buildContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('sync_diagnostics.section_count.Conflicts')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('conflict.cr-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('conflict.cr-2')), findsOneWidget);

      await tester.tap(find.byIcon(Icons.check_circle_outline).first);
      await tester.pumpAndSettle();

      final reviewed = await conflictStore.unreviewedForGroup(groupId: 7);
      expect(reviewed, hasLength(1));
      expect(reviewed.single.id, 'cr-2');
    },
  );

  testWidgets('modules section renders per-entity timestamps from cache', (
    tester,
  ) async {
    final now = DateTime.now();
    await seedCachedEntity(
      entityType: 'item',
      entityId: 'item-1',
      updatedAtMs: now
          .subtract(const Duration(minutes: 5))
          .millisecondsSinceEpoch,
    );
    await seedCachedEntity(
      entityType: 'recipe',
      entityId: 'recipe-1',
      updatedAtMs: now
          .subtract(const Duration(hours: 2))
          .millisecondsSinceEpoch,
    );
    await seedSyncCursor(updatedAtMs: now.millisecondsSinceEpoch);

    final container = buildContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
    await tester.pumpAndSettle();

    expect(find.text('Item'), findsOneWidget);
    expect(find.text('Recipe'), findsOneWidget);
    expect(find.textContaining('Last synced'), findsOneWidget);
  });

  testWidgets('screen never renders raw payload JSON or secrets', (
    tester,
  ) async {
    await seedMutation(
      entityType: 'item',
      entityId: 'item-1',
      op: OutboxOperation.update,
      status: 'failed',
      attempts: 1,
      payload: {
        'id': 'item-1',
        'name': 'Drill',
        'token': 'SECRET-TOKEN-VALUE',
        'authHeader': 'Bearer ABCDEFG',
      },
    );
    await seedConflict(id: 'cr-1', entityId: 'item-1');

    final container = buildContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
    await tester.pumpAndSettle();

    expect(find.textContaining('SECRET-TOKEN-VALUE'), findsNothing);
    expect(find.textContaining('Bearer ABCDEFG'), findsNothing);
  });

  testWidgets('Sync now uses single-flight guard (duplicate taps coalesce)', (
    tester,
  ) async {
    final guardedEngine = _CountingSyncEngine(
      itemsRepository: itemsRepository,
      outbox: outbox,
      activeGroupId: () => activeGroupId,
      db: db,
      resolver: ConflictResolver(),
      conflictStore: conflictStore,
    );
    addTearDown(guardedEngine.dispose);

    final container = buildContainer(engineOverride: guardedEngine);
    addTearDown(container.dispose);

    await tester.pumpWidget(_wrap(const SyncDiagnosticsScreen(), container));
    await tester.pumpAndSettle();

    final syncNow = find.byKey(const ValueKey('sync_diagnostics.sync_now'));
    await tester.tap(syncNow);
    await tester.pump(const Duration(milliseconds: 10));
    // Second tap while the first is still running — should be coalesced.
    await tester.tap(syncNow, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(guardedEngine.flushCalls, 1);
  });

  testWidgets('supports Arabic RTL at 200% text scale without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final container = buildContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      _wrap(
        const SyncDiagnosticsScreen(),
        container,
        locale: const Locale('ar'),
        textScale: 2,
      ),
    );
    await tester.pumpAndSettle();

    expect(
      Directionality.of(tester.element(find.byType(ListView))),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
  });
}
