import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/features/tags/data/cached_tags_repository.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockTagsRepository extends Mock implements TagsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const TagCreateInput(name: 'fallback'));
  });

  late _MockTagsRepository inner;
  late AppDatabase db;
  late CachedTagsRepository cache;
  late int activeGroupId;

  setUp(() {
    inner = _MockTagsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedTagsRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
  });

  InventoryTag sampleTag({String id = 'tag-1'}) => InventoryTag(
    id: id,
    name: 'Lighting',
    description: 'Lights and lamps',
    color: '#FFAA00',
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
  );

  group('getTag', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.getTag('tag-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleTag());

      final result = await cache.getTag('tag-1');

      expect(result.id, 'tag-1');
      verify(
        () => inner.getTag('tag-1', cancelToken: any(named: 'cancelToken')),
      ).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows, hasLength(1));
      expect(rows.single.groupId, 1);
      expect(rows.single.entityType, 'tag_detail');
      expect(rows.single.entityId, 'tag-1');
    });

    Future<void> seedDetail(String name) => db
        .into(db.cachedEntities)
        .insert(
          CachedEntitiesCompanion.insert(
            id: '1:tag_detail:tag-1',
            groupId: 1,
            entityType: 'tag_detail',
            entityId: 'tag-1',
            payloadJson:
                '{"id":"tag-1","name":"$name","description":"","color":"#000000","createdAt":"2026-05-01T08:30:00.000Z","updatedAt":"2026-05-02T09:45:00.000Z"}',
            updatedAt: 1700000000000,
          ),
        );

    test('network wins over a cached row and refreshes it', () async {
      await seedDetail('Cached');
      when(
        () => inner.getTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleTag());

      final result = await cache.getTag('tag-1');
      expect(result.name, 'Lighting');
      final row = await db.select(db.cachedEntities).getSingle();
      expect(row.payloadJson, contains('Lighting'));
    });

    test('serves the cached row when the network is down', () async {
      await seedDetail('Cached');
      when(
        () => inner.getTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      final result = await cache.getTag('tag-1');
      expect(result.name, 'Cached');
    });

    test('rethrows a network error when nothing is cached', () async {
      when(
        () => inner.getTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      expect(() => cache.getTag('tag-1'), throwsA(isA<NetworkException>()));
    });

    test('404 drops the cached row instead of serving it', () async {
      await seedDetail('Cached');
      when(
        () => inner.getTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NotFoundException(message: 'gone'));

      await expectLater(
        cache.getTag('tag-1'),
        throwsA(isA<NotFoundException>()),
      );
      expect(await db.select(db.cachedEntities).get(), isEmpty);
    });

    test('403 is not masked by the cache', () async {
      await seedDetail('Cached');
      when(
        () => inner.getTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const ForbiddenException(message: 'no'));

      expect(() => cache.getTag('tag-1'), throwsA(isA<ForbiddenException>()));
    });

    test(
      'group isolation: row for group 2 is invisible when activeGroupId=1',
      () async {
        await db
            .into(db.cachedEntities)
            .insert(
              CachedEntitiesCompanion.insert(
                id: '2:tag_detail:tag-1',
                groupId: 2,
                entityType: 'tag_detail',
                entityId: 'tag-1',
                payloadJson:
                    '{"id":"tag-1","name":"OtherGroup","description":"","color":"#FFF","createdAt":"2026-05-01T08:30:00.000Z"}',
                updatedAt: 1700000000000,
              ),
            );
        when(
          () => inner.getTag('tag-1', cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => sampleTag());

        final result = await cache.getTag('tag-1');
        expect(result.name, 'Lighting');
        verify(
          () => inner.getTag('tag-1', cancelToken: any(named: 'cancelToken')),
        ).called(1);
      },
    );
  });

  group('fetchTags', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleTag()]);

      final result = await cache.fetchTags();
      expect(result, hasLength(1));
      verify(
        () => inner.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'tag_list'), isNotEmpty);
    });

    test('refetches after a create instead of replaying the cache', () async {
      when(
        () => inner.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleTag()]);
      await cache.fetchTags();

      when(
        () => inner.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleTag(), sampleTag(id: 'tag-2')]);
      final second = await cache.fetchTags();

      expect(second.map((t) => t.id), ['tag-1', 'tag-2']);
      final listRows = (await db.select(db.cachedEntities).get()).where(
        (r) => r.entityType == 'tag_list',
      );
      expect(listRows, hasLength(1), reason: 'one stable list row');
    });

    test('serves the last list when offline', () async {
      when(
        () => inner.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleTag()]);
      await cache.fetchTags();

      when(
        () => inner.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const ServerException(message: '503'));
      final offline = await cache.fetchTags();
      expect(offline.single.id, 'tag-1');
    });
  });

  group('mutations bypass cache', () {
    test('createTag delegates to inner', () async {
      when(
        () => inner.createTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleTag(id: 'tag-new'));

      final result = await cache.createTag(TagCreateInput(name: 'New'));
      expect(result.id, 'tag-new');
      verify(
        () => inner.createTag(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });

    test('deleteTag drops the cached detail row', () async {
      when(
        () => inner.getTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleTag());
      when(
        () => inner.deleteTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await cache.getTag('tag-1');

      await cache.deleteTag('tag-1');
      expect(await db.select(db.cachedEntities).get(), isEmpty);
    });
  });
}
