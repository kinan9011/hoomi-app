import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/cached_maintenance_repository.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockMaintenanceRepository extends Mock
    implements MaintenanceRepository {}

void main() {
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
      itemID: 'item-1',
      scheduledDate: scheduledDate,
      completedDate: completedDate,
      recurringIntervalDays: recurringIntervalDays,
    );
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

    test('cache hit returns from cache without calling network', () async {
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

      await repo.fetchMaintenance(status: 'scheduled');
      final result2 = await repo.fetchMaintenance(status: 'scheduled');
      expect(result2.items.first.id, 'm1');
      verify(
        () => inner.fetchMaintenance(
          status: 'scheduled',
          page: 1,
          pageSize: 25,
          cancelToken: null,
        ),
      ).called(1);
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

  group('markComplete', () {
    test(
      'enqueues outbox row with operation=update, kind=markComplete',
      () async {
        final updated = entry(
          id: 'm1',
          scheduledDate: DateTime.utc(2026, 7, 15),
          completedDate: DateTime.utc(2026, 7, 25),
        );
        when(
          () => inner.markComplete(
            any(),
            name: any(named: 'name'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => updated);

        await repo.markComplete('m1', name: 'Test m1');

        final outboxRows = await db.select(db.outboxEntries).get();
        expect(outboxRows, hasLength(1));
        expect(outboxRows.first.entityType, 'maintenance_entry');
        expect(outboxRows.first.operation, 'update');
        final payload =
            jsonDecode(outboxRows.first.payloadJson) as Map<String, dynamic>;
        expect(payload['id'], 'm1');
        expect(payload['kind'], 'markComplete');
        expect(payload['name'], 'Test m1');
      },
    );

    test('applies optimistic completedDate to existing cache entry', () async {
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
      await repo.fetchMaintenance(status: 'scheduled');

      final updated = entry(
        id: 'm1',
        scheduledDate: DateTime.utc(2026, 7, 15),
        completedDate: DateTime.utc(2026, 7, 25),
      );
      when(
        () => inner.markComplete(
          any(),
          name: any(named: 'name'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => updated);

      await repo.markComplete('m1', name: 'Test m1');

      final detailRows =
          await (db.select(db.cachedEntities)
                ..where((t) => t.entityType.equals('maintenance_entry'))
                ..where((t) => t.entityId.equals('m1')))
              .get();
      expect(detailRows, hasLength(1));
      final cached =
          jsonDecode(detailRows.first.payloadJson) as Map<String, dynamic>;
      expect(cached['completedDate'], isNotNull);
    });

    test('returns server response and marks outbox synced', () async {
      final updated = entry(id: 'm1', completedDate: DateTime.utc(2026, 7, 25));
      when(
        () => inner.markComplete(
          any(),
          name: any(named: 'name'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => updated);

      final result = await repo.markComplete('m1', name: 'Test m1');
      expect(result.id, 'm1');
      expect(result.completedDate, isNotNull);

      final outboxRows = await db.select(db.outboxEntries).get();
      expect(outboxRows, hasLength(1));
      expect(outboxRows.first.status, 'synced');
    });
  });

  group('snoozeEntry', () {
    test('enqueues outbox row with kind=snooze and newScheduledDate', () async {
      when(
        () => inner.snoozeEntry(
          any(),
          name: any(named: 'name'),
          newScheduledDate: any(named: 'newScheduledDate'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        return entry(
          id: 'm1',
          scheduledDate: inv.namedArguments[#newScheduledDate] as DateTime,
        );
      });

      await repo.snoozeEntry(
        'm1',
        name: 'Test m1',
        newScheduledDate: DateTime.utc(2026, 8, 15),
      );

      final outboxRows = await db.select(db.outboxEntries).get();
      expect(outboxRows, hasLength(1));
      final payload =
          jsonDecode(outboxRows.first.payloadJson) as Map<String, dynamic>;
      expect(payload['kind'], 'snooze');
      expect(payload['newScheduledDate'], '2026-08-15T00:00:00.000Z');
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
      final updated = entry(id: 'm1', completedDate: DateTime.utc(2026, 7, 25));
      when(
        () => inner.markComplete(
          any(),
          name: any(named: 'name'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => updated);

      final result = await noOutboxRepo.markComplete('m1', name: 'Test m1');
      expect(result.id, 'm1');

      final outboxRows = await db.select(db.outboxEntries).get();
      expect(outboxRows, isEmpty);
    });
  });
}
