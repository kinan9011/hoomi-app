import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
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

void main() {
  late _MockDashboardRepository inner;
  late AppDatabase db;
  late CachedDashboardRepository cache;
  late int activeGroupId;

  setUp(() {
    inner = _MockDashboardRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedDashboardRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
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

    test('cache hit returns cached value', () async {
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:dashboard_stats:stats',
              groupId: 1,
              entityType: 'dashboard_stats',
              entityId: 'stats',
              payloadJson:
                  '{"totalUsers":1,"totalItems":99,"totalItemPrice":1.0,"totalLocations":1,"totalTags":1,"totalWithWarranty":0}',
              updatedAt: 1700000000000,
            ),
          );
      when(
        () => inner.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleStats());

      final result = await cache.fetchStatistics();
      expect(result.totalItems, 99);

      // Background refresh fires; wait for microtask.
      await Future<void>.delayed(const Duration(milliseconds: 10));
    });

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
}
