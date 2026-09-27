import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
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
}
