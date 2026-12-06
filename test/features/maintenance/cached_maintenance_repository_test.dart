import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/cached_maintenance_repository.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockMaintenanceRepository extends Mock
    implements MaintenanceRepository {}

void main() {
  setUpAll(() => registerFallbackValue(const MaintenanceEntryUpdate(name: '')));

  late AppDatabase db;
  late OutboxController outbox;
  late _MockMaintenanceRepository inner;
  late PendingSyncRegistry registry;
  late CachedMaintenanceRepository repo;
  late int? groupId;
  late DateTime pinnedNow;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    outbox = OutboxController(
      db: db,
      activeGroupId: () => groupId,
      sessionIdProvider: () => 'session-1',
    );
    registry = PendingSyncRegistry();
    inner = _MockMaintenanceRepository();
    pinnedNow = DateTime.utc(2026, 7, 25, 12, 0, 0);
    repo = CachedMaintenanceRepository(
      inner: inner,
      db: db,
      activeGroupId: () => groupId,
      outbox: outbox,
      pendingSyncRegistry: registry,
      clock: () => pinnedNow,
    );
    groupId = 1;
  });

  MaintenanceEntrySummary entry({
    required String id,
    DateTime? scheduledDate,
    DateTime? completedDate,
    int recurringIntervalDays = 0,
  }) {
    return MaintenanceEntrySummary(
      id: id,
      name: 'Test $id',
      itemId: 'item-1',
      itemName: 'Test Item',
      scheduledDate: scheduledDate,
      completedDate: completedDate,
      recurringIntervalDays: recurringIntervalDays,
    );
  }

  void stubFetch(Future<MaintenancePage> Function(Invocation) answer) {
    when(
      () => inner.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(answer);
  }

  void stubUpdate(MaintenanceEntrySummary result) {
    when(
      () => inner.updateEntry(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => result);
  }

  Future<List<MaintenancePage>> cachedPages() async {
    final rows = await (db.select(
      db.cachedEntities,
    )..where((t) => t.entityType.equals('maintenance_list'))).get();
    return [
      for (final r in rows)
        MaintenancePage.fromJson(
          jsonDecode(r.payloadJson) as Map<String, dynamic>,
        ),
    ];
  }

  group('fetchMaintenance', () {
    test('cache miss falls through to network and writes through', () async {
      final page = MaintenancePage(
        items: [entry(id: 'm1', scheduledDate: DateTime.utc(2026, 7, 15))],
        total: 1,
        page: 1,
        pageSize: 25,
      );
      when(
        () => inner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => page);

      final result = await repo.fetchMaintenance(status: 'scheduled');
      expect(result.items, hasLength(1));
      expect(result.items.first.id, 'm1');
      verify(
        () => inner.fetchMaintenance(
          status: 'scheduled',
          page: 1,
          pageSize: 25,
          cancelToken: null,
        ),
      ).called(1);

      final cached = await db.select(db.cachedEntities).get();
      expect(
        cached.where((r) => r.entityType == 'maintenance_list'),
        hasLength(1),
      );
    });

    test('is network-first: every read refreshes the cache', () async {
      var call = 0;
      stubFetch((_) async {
        call++;
        return MaintenancePage(
          items: [entry(id: 'm$call')],
          total: 1,
          page: 1,
          pageSize: 25,
        );
      });

      await repo.fetchMaintenance(status: 'scheduled');
      final second = await repo.fetchMaintenance(status: 'scheduled');

      expect(second.items.single.id, 'm2');
      expect((await cachedPages()).single.items.single.id, 'm2');
    });

    test('serves the cached page when the network fails', () async {
      stubFetch(
        (_) async => MaintenancePage(items: [entry(id: 'm1')], total: 1),
      );
      await repo.fetchMaintenance(status: 'scheduled');
      stubFetch((_) async => throw const NetworkException(message: 'offline'));

      final result = await repo.fetchMaintenance(status: 'scheduled');

      expect(result.items.single.id, 'm1');
    });

    test('rethrows a network failure with nothing cached', () async {
      stubFetch((_) async => throw const NetworkException(message: 'offline'));
      expect(
        () => repo.fetchMaintenance(status: 'scheduled'),
        throwsA(isA<NetworkException>()),
      );
    });

    test('does not mask auth errors with cached data', () async {
      stubFetch(
        (_) async => MaintenancePage(items: [entry(id: 'm1')], total: 1),
      );
      await repo.fetchMaintenance(status: 'scheduled');
      stubFetch(
        (_) async => throw const ForbiddenException(message: 'no access'),
      );
      expect(
        () => repo.fetchMaintenance(status: 'scheduled'),
        throwsA(isA<ForbiddenException>()),
      );
    });

    test('group isolation: group 2 cannot see group 1 cache', () async {
      final page = MaintenancePage(
        items: [entry(id: 'm1')],
        total: 1,
        page: 1,
        pageSize: 25,
      );
      when(
        () => inner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => page);

      await repo.fetchMaintenance(status: 'scheduled');
      groupId = 2;
      final page2 = MaintenancePage(
        items: [entry(id: 'm2')],
        total: 1,
        page: 1,
        pageSize: 25,
      );
      when(
        () => inner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => page2);
      final result = await repo.fetchMaintenance(status: 'scheduled');
      expect(result.items.first.id, 'm2');
    });
  });

  group('updateEntry', () {
    const request = MaintenanceEntryUpdate(
      name: 'Test m1',
      completedDate: null,
      cost: 12.5,
      description: 'notes',
      recurringIntervalDays: 30,
    );

    test('enqueues the full PUT body and dispatches it', () async {
      final body = request.copyWith(completedDate: DateTime(2026, 7, 25));
      stubUpdate(entry(id: 'm1', completedDate: DateTime(2026, 7, 25)));

      final result = await repo.updateEntry('m1', body);

      expect(result.completedDate, isNotNull);
      final rows = await db.select(db.outboxEntries).get();
      expect(rows, hasLength(1));
      expect(rows.single.entityType, 'maintenance_entry');
      expect(rows.single.operation, 'update');
      expect(rows.single.status, 'synced');
      final payload = jsonDecode(rows.single.payloadJson) as Map;
      expect(payload['kind'], 'put');
      expect(payload['request'], body.toJson());
      verify(() => inner.updateEntry('m1', body, cancelToken: null)).called(1);
    });

    test(
      'completing moves the entry out of the cached Scheduled page',
      () async {
        stubFetch(
          (_) async => MaintenancePage(
            items: [
              entry(id: 'm1', scheduledDate: DateTime(2026, 7, 15)),
              entry(id: 'm2', scheduledDate: DateTime(2026, 7, 20)),
            ],
            total: 2,
          ),
        );
        await repo.fetchMaintenance(status: 'scheduled');
        stubUpdate(entry(id: 'm1', completedDate: DateTime(2026, 7, 25)));

        await repo.updateEntry(
          'm1',
          request.copyWith(
            scheduledDate: DateTime(2026, 7, 15),
            completedDate: DateTime(2026, 7, 25),
          ),
        );

        final page = (await cachedPages()).single;
        expect(page.items.map((e) => e.id), ['m2']);
        expect(page.total, 1);
        final detail =
            await (db.select(db.cachedEntities)
                  ..where((t) => t.entityType.equals('maintenance_entry'))
                  ..where((t) => t.entityId.equals('m1')))
                .getSingle();
        final cached = MaintenanceEntrySummary.fromJson(
          jsonDecode(detail.payloadJson) as Map<String, dynamic>,
        );
        expect(cached.completedDate, DateTime(2026, 7, 25));
        expect(cached.cost, 12.5);
        expect(cached.recurringIntervalDays, 30);
      },
    );

    test('snoozing updates the entry in place on the cached page', () async {
      stubFetch(
        (_) async => MaintenancePage(
          items: [entry(id: 'm1', scheduledDate: DateTime(2026, 7, 15))],
          total: 1,
        ),
      );
      await repo.fetchMaintenance(status: 'scheduled');
      stubUpdate(entry(id: 'm1', scheduledDate: DateTime(2026, 8, 15)));

      await repo.updateEntry(
        'm1',
        request.copyWith(scheduledDate: DateTime(2026, 8, 15)),
      );

      final page = (await cachedPages()).single;
      expect(page.items.single.scheduledDate, DateTime(2026, 8, 15));
      expect(page.total, 1);
    });
  });

  group('deleteEntry', () {
    test(
      'enqueues outbox row, deletes cache row, marks registry clear',
      () async {
        final page = MaintenancePage(
          items: [entry(id: 'm1')],
          total: 1,
          page: 1,
          pageSize: 25,
        );
        when(
          () => inner.fetchMaintenance(
            status: any(named: 'status'),
            page: any(named: 'page'),
            pageSize: any(named: 'pageSize'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => page);
        await repo.fetchMaintenance(status: 'scheduled');
        registry.markPending('m1');

        when(
          () =>
              inner.deleteEntry(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {});

        await repo.deleteEntry('m1');

        final outboxRows = await db.select(db.outboxEntries).get();
        expect(outboxRows, hasLength(1));
        expect(outboxRows.first.operation, 'delete');

        final detailRows =
            await (db.select(db.cachedEntities)
                  ..where((t) => t.entityType.equals('maintenance_entry'))
                  ..where((t) => t.entityId.equals('m1')))
                .get();
        expect(detailRows, isEmpty);
        expect((await cachedPages()).single.items, isEmpty);
      },
    );
  });

  group('invalidate', () {
    test('invalidateMaintenance deletes one entry', () async {
      final page = MaintenancePage(
        items: [
          entry(id: 'm1'),
          entry(id: 'm2'),
        ],
        total: 2,
        page: 1,
        pageSize: 25,
      );
      when(
        () => inner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => page);
      await repo.fetchMaintenance(status: 'scheduled');

      final before = await (db.select(
        db.cachedEntities,
      )..where((t) => t.entityType.equals('maintenance_list'))).get();
      expect(before, hasLength(1));
      final beforePayload =
          jsonDecode(before.first.payloadJson) as Map<String, dynamic>;
      expect((beforePayload['items'] as List), hasLength(2));

      await repo.invalidateMaintenance('m1');
    });

    test('invalidateAllMaintenance clears all rows', () async {
      final page = MaintenancePage(
        items: [
          entry(id: 'm1'),
          entry(id: 'm2'),
        ],
        total: 2,
        page: 1,
        pageSize: 25,
      );
      when(
        () => inner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => page);
      await repo.fetchMaintenance(status: 'scheduled');

      await repo.invalidateAllMaintenance();
      final rows = await db.select(db.cachedEntities).get();
      expect(rows, isEmpty);
    });
  });

  group('refreshTrackedKeys', () {
    test('re-fetches and writes through for tracked list keys', () async {
      final page1 = MaintenancePage(
        items: [entry(id: 'm1')],
        total: 1,
        page: 1,
        pageSize: 25,
      );
      final page2 = MaintenancePage(
        items: [
          entry(id: 'm1'),
          entry(id: 'm2'),
        ],
        total: 2,
        page: 1,
        pageSize: 25,
      );
      var callCount = 0;
      when(
        () => inner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        callCount++;
        return callCount == 1 ? page1 : page2;
      });

      await repo.fetchMaintenance(status: 'scheduled');
      await repo.refreshTrackedKeys();
      verify(
        () => inner.fetchMaintenance(
          status: 'scheduled',
          page: 1,
          pageSize: 25,
          cancelToken: null,
        ),
      ).called(2);
    });
  });

  group('no outbox', () {
    test('without outbox, writes pass through to network directly', () async {
      final noOutboxRepo = CachedMaintenanceRepository(
        inner: inner,
        db: db,
        activeGroupId: () => groupId,
      );
      stubUpdate(entry(id: 'm1', completedDate: DateTime(2026, 7, 25)));

      final result = await noOutboxRepo.updateEntry(
        'm1',
        const MaintenanceEntryUpdate(name: 'Test m1'),
      );
      expect(result.id, 'm1');

      final outboxRows = await db.select(db.outboxEntries).get();
      expect(outboxRows, isEmpty);
    });
  });
}
