import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/features/locations/data/cached_locations_repository.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocationsRepository extends Mock implements LocationsRepository {}

LocationSummary sampleLocation({String id = 'loc-1'}) => LocationSummary(
  id: id,
  name: 'Garage',
  description: 'Main garage',
  createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
  updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
);

void main() {
  setUpAll(() {
    registerFallbackValue(LocationCreateInput(name: 'fallback'));
    registerFallbackValue(<FloorPlanMarker>[]);
    registerFallbackValue('');
  });

  late _MockLocationsRepository inner;
  late AppDatabase db;
  late CachedLocationsRepository cache;
  late int activeGroupId;

  setUp(() {
    inner = _MockLocationsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedLocationsRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('getLocation', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () =>
            inner.getLocation('loc-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleLocation());

      final result = await cache.getLocation('loc-1');
      expect(result.id, 'loc-1');
      verify(
        () =>
            inner.getLocation('loc-1', cancelToken: any(named: 'cancelToken')),
      ).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'location_detail'), isNotEmpty);
    });

    test(
      'group isolation: row for group 2 is invisible when activeGroupId=1',
      () async {
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: '2:location_detail:loc-1',
                groupId: 2,
                entityType: 'location_detail',
                entityId: 'loc-1',
                payloadJson:
                    '{"id":"loc-1","name":"OtherGroup","description":"","createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z"}',
                updatedAt: 1700000000000,
              ),
            );
        when(
          () => inner.getLocation(
            'loc-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => sampleLocation());

        final result = await cache.getLocation('loc-1');
        expect(result.name, 'Garage');
        verify(
          () => inner.getLocation(
            'loc-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );
  });

  group('mutations bypass cache', () {
    test('createLocation delegates to inner', () async {
      when(
        () =>
            inner.createLocation(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleLocation(id: 'loc-new'));

      final result = await cache.createLocation(
        LocationCreateInput(name: 'New', description: ''),
      );
      expect(result.id, 'loc-new');
    });
  });

  group('network-first reads', () {
    test(
      'second getLocation returns fresh server data, not the cache',
      () async {
        var name = 'Garage';
        when(
          () => inner.getLocation(
            'loc-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => sampleLocation().copyWith(name: name));
        expect((await cache.getLocation('loc-1')).name, 'Garage');
        name = 'Workshop';
        expect((await cache.getLocation('loc-1')).name, 'Workshop');
      },
    );

    test('tree refreshes after a create (was frozen at first fetch)', () async {
      var nodes = [const LocationTreeNode(id: 'a', name: 'A')];
      when(
        () => inner.fetchLocationTree(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => nodes);
      expect(await cache.fetchLocationTree(), hasLength(1));
      nodes = [...nodes, const LocationTreeNode(id: 'b', name: 'B')];
      expect(await cache.fetchLocationTree(), hasLength(2));
    });

    test('serves the cached tree when the network is unreachable', () async {
      when(
        () => inner.fetchLocationTree(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          const LocationTreeNode(id: 'a', name: 'A', itemTypes: ['food']),
          const LocationTreeNode(id: 'b', name: 'B', itemTypes: ['clothing']),
        ],
      );
      await cache.fetchLocationTree();
      // The filtered read goes to the server first (L1); offline it falls
      // back to filtering the cached full tree.
      when(
        () => inner.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
          itemTypes: any(named: 'itemTypes'),
          assignedModules: any(named: 'assignedModules'),
        ),
      ).thenThrow(const NetworkException(message: 'offline'));
      final offline = await cache.fetchLocationTree(itemTypes: ['food']);
      expect(offline.map((n) => n.id), ['a']);
    });

    test('4xx answers are rethrown, not masked by the cache', () async {
      when(
        () =>
            inner.getLocation('loc-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleLocation());
      await cache.getLocation('loc-1');
      when(
        () =>
            inner.getLocation('loc-1', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NotFoundException(message: 'gone'));
      expect(
        () => cache.getLocation('loc-1'),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('offline flag serves cache without hitting the network', () async {
      var online = true;
      final offlineAware = CachedLocationsRepository(
        inner: inner,
        db: db,
        activeGroupId: () => activeGroupId,
        isOnline: () => online,
      );
      when(
        () =>
            inner.getLocation('loc-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleLocation());
      await offlineAware.getLocation('loc-1');
      online = false;
      await offlineAware.getLocation('loc-1');
      verify(
        () =>
            inner.getLocation('loc-1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });

    test(
      'a group switch mid-request does not file data under the new group',
      () async {
        final completer = Completer<LocationSummary>();
        when(
          () => inner.getLocation(
            'loc-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) => completer.future);
        final pending = cache.getLocation('loc-1');
        await Future<void>.delayed(Duration.zero);
        activeGroupId = 2;
        completer.complete(sampleLocation());
        await pending;
        final rows = await db.select(db.cachedEntities).get();
        expect(rows.where((r) => r.groupId == 2), isEmpty);
      },
    );

    test('offline filterChildren keeps only top-level locations', () async {
      when(
        () => inner.fetchLocationTree(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          const LocationTreeNode(
            id: 'root',
            name: 'Root',
            children: [LocationTreeNode(id: 'child', name: 'Child')],
          ),
        ],
      );
      await cache.fetchLocationTree();
      when(
        () => inner.fetchLocations(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [sampleLocation(id: 'root'), sampleLocation(id: 'child')],
      );
      await cache.fetchLocations();
      when(
        () => inner.fetchLocations(
          filterChildren: true,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NetworkException(message: 'offline'));
      final top = await cache.fetchLocations(filterChildren: true);
      expect(top.map((l) => l.id), ['root']);
    });
  });

  group('mutations update the cache', () {
    test('deleteLocation drops the cached detail', () async {
      when(
        () =>
            inner.getLocation('loc-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleLocation());
      when(
        () => inner.deleteLocation(
          'loc-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      await cache.getLocation('loc-1');
      await cache.deleteLocation('loc-1');
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityId == 'loc-1'), isEmpty);
    });

    test('deleteFloorPlan makes the offline answer "no plan"', () async {
      when(
        () => inner.fetchFloorPlan(
          'loc-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const FloorPlan(id: 'fp-1'));
      when(
        () => inner.deleteFloorPlan(
          'loc-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      await cache.fetchFloorPlan('loc-1');
      await cache.deleteFloorPlan('loc-1');
      when(
        () => inner.fetchFloorPlan(
          'loc-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NetworkException(message: 'offline'));
      expect(await cache.fetchFloorPlan('loc-1'), isNull);
    });
  });

  group('floor plan markers offline', () {
    test('an offline edit is queued and kept in the cached plan', () async {
      final outbox = OutboxController(
        db: db,
        activeGroupId: () => activeGroupId,
        sessionIdProvider: () => 's',
      );
      final offline = CachedLocationsRepository(
        inner: inner,
        db: db,
        activeGroupId: () => activeGroupId,
        outbox: outbox,
      );
      when(
        () => inner.fetchFloorPlan(
          'loc-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const FloorPlan(id: 'fp-1', imageUrl: '/img'));
      await offline.fetchFloorPlan('loc-1');

      final offlineError = DioException.connectionError(
        requestOptions: RequestOptions(path: '/floor-plan'),
        reason: 'offline',
      );
      when(
        () => inner.updateFloorPlanMarkers(
          'loc-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(offlineError);
      when(
        () => inner.fetchFloorPlan(
          'loc-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(offlineError);

      const marker = FloorPlanMarker(id: 'm1', x: 0.5, y: 0.25, itemId: 'i1');
      await expectLater(
        offline.updateFloorPlanMarkers('loc-1', const [marker]),
        throwsA(isA<QueuedOfflineException>()),
      );

      final row = (await db.select(db.outboxEntries).get()).single;
      expect(row.entityType, CachedLocationsRepository.floorMarkersEntityType);
      expect(row.status, 'pending');
      final cached = await offline.fetchFloorPlan('loc-1');
      expect(cached?.markers.single.itemId, 'i1');
    });
  });

  group('floor plan image offline', () {
    late Directory dir;
    late OutboxController outbox;
    late CachedLocationsRepository offline;
    late File picked;
    final offlineError = DioException.connectionError(
      requestOptions: RequestOptions(path: '/floor-plan'),
      reason: 'offline',
    );

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('floor_plans_test');
      picked = File('${dir.path}/picked.png')..writeAsBytesSync([1, 2, 3]);
      outbox = OutboxController(
        db: db,
        activeGroupId: () => activeGroupId,
        sessionIdProvider: () => 's',
      );
      offline = CachedLocationsRepository(
        inner: inner,
        db: db,
        activeGroupId: () => activeGroupId,
        outbox: outbox,
        floorPlanDir: () async => Directory('${dir.path}/plans'),
      );
      when(
        () => inner.fetchFloorPlan(
          'loc-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(offlineError);
    });

    tearDown(() => dir.delete(recursive: true));

    test('an offline upload is queued and shows as the cached plan', () async {
      when(
        () => inner.uploadFloorPlan(
          'loc-1',
          any(),
          filename: any(named: 'filename'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(offlineError);

      await expectLater(
        offline.uploadFloorPlan('loc-1', picked.path, filename: 'plan.png'),
        throwsA(isA<QueuedOfflineException>()),
      );

      final row = (await db.select(db.outboxEntries).get()).single;
      expect(row.entityType, CachedLocationsRepository.floorPlanFileEntityType);
      expect(row.operation, 'create');
      expect(row.status, 'pending');
      final payload = jsonDecode(row.payloadJson) as Map<String, dynamic>;
      expect(payload['locationId'], 'loc-1');
      expect(payload['filename'], 'plan.png');
      // A durable copy for the replay, and the one the image provider shows.
      expect(File(payload['filePath'] as String).readAsBytesSync(), [1, 2, 3]);
      expect(
        File(
          '${dir.path}/plans/loc-1_${CachedLocationsRepository.pendingFloorPlanId}',
        ).existsSync(),
        isTrue,
      );
      final cached = await offline.fetchFloorPlan('loc-1');
      expect(cached?.id, CachedLocationsRepository.pendingFloorPlanId);
    });

    test('an offline replace keeps the cached markers', () async {
      const marker = FloorPlanMarker(id: 'm1', x: 0.5, y: 0.25, itemId: 'i1');
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:location_floor_plan:floor:loc-1',
              groupId: 1,
              entityType: 'location_floor_plan',
              entityId: 'floor:loc-1',
              payloadJson: jsonEncode(
                const FloorPlan(
                  id: 'fp-1',
                  imageUrl: '/img',
                  markers: [marker],
                  version: 3,
                ).toJson(),
              ),
              updatedAt: 0,
            ),
          );
      when(
        () => inner.uploadFloorPlan(
          'loc-1',
          any(),
          filename: any(named: 'filename'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(offlineError);

      await expectLater(
        offline.uploadFloorPlan('loc-1', picked.path),
        throwsA(isA<QueuedOfflineException>()),
      );

      final cached = await offline.fetchFloorPlan('loc-1');
      expect(cached?.markers.single.itemId, 'i1');
      // The server bumps the version on replace, so none is carried.
      expect(cached?.version, isNull);
    });

    test('a rejected upload restores the cache and cleans up', () async {
      when(
        () => inner.uploadFloorPlan(
          'loc-1',
          any(),
          filename: any(named: 'filename'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/floor-plan'),
          response: Response(
            requestOptions: RequestOptions(path: '/floor-plan'),
            statusCode: 422,
          ),
          type: DioExceptionType.badResponse,
        ),
      );

      await expectLater(
        offline.uploadFloorPlan('loc-1', picked.path),
        throwsA(isA<DioException>()),
      );

      expect(await db.select(db.outboxEntries).get(), isEmpty);
      // The optimistic row is gone again: nothing was cached before.
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'location_floor_plan'), isEmpty);
      expect(Directory('${dir.path}/plans/queued').listSync(), isEmpty);
    });

    test('an offline delete is queued and the plan disappears', () async {
      when(
        () => inner.deleteFloorPlan(
          'loc-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(offlineError);

      await expectLater(
        offline.deleteFloorPlan('loc-1'),
        throwsA(isA<QueuedOfflineException>()),
      );

      final row = (await db.select(db.outboxEntries).get()).single;
      expect(row.entityType, CachedLocationsRepository.floorPlanFileEntityType);
      expect(row.operation, 'delete');
      expect(await offline.fetchFloorPlan('loc-1'), isNull);
    });

    test('deleting drops marker edits still queued for that plan', () async {
      when(
        () => inner.updateFloorPlanMarkers(
          'loc-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(offlineError);
      when(
        () => inner.deleteFloorPlan(
          'loc-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(offlineError);
      await expectLater(
        offline.updateFloorPlanMarkers('loc-1', const [
          FloorPlanMarker(id: 'm1', x: 0.5, y: 0.25, itemId: 'i1'),
        ]),
        throwsA(isA<QueuedOfflineException>()),
      );
      await expectLater(
        offline.deleteFloorPlan('loc-1'),
        throwsA(isA<QueuedOfflineException>()),
      );

      final rows = await db.select(db.outboxEntries).get();
      expect(rows.map((r) => r.entityType), [
        CachedLocationsRepository.floorPlanFileEntityType,
      ]);
    });
  });
}
