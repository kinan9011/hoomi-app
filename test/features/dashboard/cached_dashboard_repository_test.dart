import 'dart:async';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/features/dashboard/data/cached_dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockDashboardRepository extends Mock implements DashboardRepository {}

GroupStatistics sampleStats() => GroupStatistics(
  totalUsers: 1,
  totalItems: 42,
  totalLocations: 5,
  totalTags: 8,
  totalItemPrice: 12345.67,
  totalWithWarranty: 0,
);

Future<void> insertStatsRow(
  AppDatabase db, {
  required int groupId,
  required int totalItems,
}) => db
    .into(db.cachedEntities)
    .insert(
      CachedEntitiesCompanion.insert(
        id: '$groupId:dashboard_stats:stats',
        groupId: groupId,
        entityType: 'dashboard_stats',
        entityId: 'stats',
        payloadJson:
            '{"totalUsers":1,"totalItems":$totalItems,"totalItemPrice":1.0,"totalLocations":1,"totalTags":1,"totalWithWarranty":0}',
        updatedAt: 1700000000000,
      ),
    );

MaintenanceAlert alert(String id, DateTime? date) => MaintenanceAlert(
  id: id,
  itemId: 'item-$id',
  itemName: 'Item $id',
  name: 'Task $id',
  scheduledDate: date,
);

void main() {
  late _MockDashboardRepository inner;
  late AppDatabase db;
  late CachedDashboardRepository cache;
  late int activeGroupId;
  late bool online;

  setUp(() {
    inner = _MockDashboardRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    online = true;
    cache = CachedDashboardRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      isOnline: () => online,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('fetchStatistics', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleStats());

      final result = await cache.fetchStatistics();
      expect(result.totalItems, 42);
      verify(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'dashboard_stats'), isNotEmpty);
    });

    test('online: network wins over an existing cache row', () async {
      await insertStatsRow(db, groupId: 1, totalItems: 99);
      when(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleStats());

      // Cache-first used to return 99 here, so a refresh never showed the
      // item the user had just added.
      final result = await cache.fetchStatistics();
      expect(result.totalItems, 42);

      final row = await (db.select(
        db.cachedEntities,
      )..where((t) => t.id.equals('1:dashboard_stats:stats'))).getSingle();
      expect(row.payloadJson, contains('"totalItems":42'));
    });

    test('offline: cache row is served without a request', () async {
      online = false;
      await insertStatsRow(db, groupId: 1, totalItems: 99);

      final result = await cache.fetchStatistics();
      expect(result.totalItems, 99);
      verifyNever(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      );
    });

    test('offline without a cache row still tries the network', () async {
      online = false;
      when(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleStats());

      expect((await cache.fetchStatistics()).totalItems, 42);
    });

    test('network failure falls back to the cache row', () async {
      await insertStatsRow(db, groupId: 1, totalItems: 99);
      when(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      expect((await cache.fetchStatistics()).totalItems, 99);
    });

    test('network failure without a cache row propagates', () async {
      when(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      expect(cache.fetchStatistics(), throwsA(isA<NetworkException>()));
    });

    test('permission errors are not masked by the cache', () async {
      await insertStatsRow(db, groupId: 1, totalItems: 99);
      when(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const ForbiddenException(message: 'nope'));

      expect(cache.fetchStatistics(), throwsA(isA<ForbiddenException>()));
    });

    test('cancellation is rethrown, not answered from cache', () async {
      await insertStatsRow(db, groupId: 1, totalItems: 99);
      when(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.cancel,
        ),
      );

      expect(cache.fetchStatistics(), throwsA(isA<DioException>()));
    });

    test(
      'a group switch mid-request does not file the payload under the new group',
      () async {
        final completer = Completer<GroupStatistics>();
        when(
          () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) => completer.future);

        final pending = cache.fetchStatistics();
        await Future<void>.delayed(Duration.zero);
        activeGroupId = 2;
        completer.complete(sampleStats());
        await pending;

        final rows = await db.select(db.cachedEntities).get();
        expect(rows, isEmpty);
      },
    );

    test('lastFetchedAt returns the cache row timestamp', () async {
      when(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleStats());
      await cache.fetchStatistics();
      final ts = await cache.lastFetchedAtFor('dashboard_stats', 'stats');
      expect(ts, isNotNull);
    });

    test(
      'group isolation: row for group 2 is invisible when activeGroupId=1',
      () async {
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: '2:dashboard_stats:stats',
                groupId: 2,
                entityType: 'dashboard_stats',
                entityId: 'stats',
                payloadJson:
                    '{"totalUsers":1,"totalItems":777,"totalItemPrice":1.0,"totalLocations":1,"totalTags":1,"totalWithWarranty":0}',
                updatedAt: 1700000000000,
              ),
            );
        when(
          () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => sampleStats());

        final result = await cache.fetchStatistics();
        expect(result.totalItems, 42);
        verify(
          () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
        ).called(1);
      },
    );
  });

  group('fetchMaintenanceAlerts', () {
    test(
      'caches the full list and applies each caller\'s limit on the way out',
      () async {
        final all = [
          for (var i = 0; i < 15; i++)
            alert('$i', DateTime(2026, 8, 1).add(Duration(days: i))),
        ];
        when(
          () => inner.fetchMaintenanceAlerts(
            limit: any(named: 'limit'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => all);

        final preview = await cache.fetchMaintenanceAlerts(limit: 10);
        expect(preview, hasLength(10));
        verify(
          () => inner.fetchMaintenanceAlerts(
            limit: DashboardRepository.maxMaintenanceAlerts,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);

        // Offline, a caller wanting everything must not get the 10-row
        // preview another caller happened to cache first.
        online = false;
        final everything = await cache.fetchMaintenanceAlerts(
          limit: DashboardRepository.maxMaintenanceAlerts,
        );
        expect(everything, hasLength(15));
      },
    );
  });
}
