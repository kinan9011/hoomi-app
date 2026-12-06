import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/collections_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository mockRepo;
  late ProviderContainer container;

  final tCollection = AdminCollection(
    id: 'c1',
    name: 'My Home',
    owners: ['a@test.com'],
    memberCount: 42,
    createdAt: DateTime(2026, 1, 1),
  );

  setUp(() {
    mockRepo = MockAdminRepository();
    container = ProviderContainer(
      overrides: [
        collectionsControllerProvider.overrideWith(
          (ref) => CollectionsController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );
    // autoDispose: keep the provider alive for the whole test.
    container.listen(collectionsControllerProvider, (_, _) {});
  });

  tearDown(() => container.dispose());

  group('CollectionsController', () {
    test(
      'COL-01: load() sets state.collections to AsyncData<List<AdminCollection>>',
      () async {
        when(
          () =>
              mockRepo.fetchCollections(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tCollection]);

        final notifier = container.read(collectionsControllerProvider.notifier);
        await notifier.load();

        final state = container.read(collectionsControllerProvider);
        expect(state.collections, isA<AsyncData<List<AdminCollection>>>());
        expect(
          (state.collections as AsyncData<List<AdminCollection>>).value.length,
          1,
        );
      },
    );

    test('COL-02: load() sets AsyncError when repo throws', () async {
      when(
        () => mockRepo.fetchCollections(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('network'));

      final notifier = container.read(collectionsControllerProvider.notifier);
      await notifier.load();

      expect(
        container.read(collectionsControllerProvider).collections,
        isA<AsyncError>(),
      );
    });

    test(
      'COL-03: deleteCollection(id) calls repo.deleteCollection then load()',
      () async {
        when(
          () => mockRepo.deleteCollection(
            'c1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        when(
          () =>
              mockRepo.fetchCollections(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tCollection]);

        final notifier = container.read(collectionsControllerProvider.notifier);
        await notifier.deleteCollection('c1');

        verify(
          () => mockRepo.deleteCollection(
            'c1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'deleteCollection drops the row locally and reports success',
      () async {
        when(
          () =>
              mockRepo.fetchCollections(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tCollection]);
        when(
          () => mockRepo.deleteCollection(
            'c1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        final notifier = container.read(collectionsControllerProvider.notifier);
        await notifier.load();

        expect(await notifier.deleteCollection('c1'), isTrue);
        final state = container.read(collectionsControllerProvider);
        expect(state.collections.value, isEmpty);
        expect(state.deletingId, isNull);
      },
    );

    test('a failed delete returns false and keeps the row', () async {
      when(
        () => mockRepo.fetchCollections(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [tCollection]);
      when(
        () => mockRepo.deleteCollection(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('500'));
      final notifier = container.read(collectionsControllerProvider.notifier);
      await notifier.load();

      expect(await notifier.deleteCollection('c1'), isFalse);
      expect(container.read(collectionsControllerProvider).collections.value, [
        tCollection,
      ]);
    });

    test('search matches collection name or owner', () async {
      when(
        () => mockRepo.fetchCollections(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [tCollection]);
      final notifier = container.read(collectionsControllerProvider.notifier);
      await notifier.load();

      notifier.setSearchQuery('A@TEST');
      expect(container.read(collectionsControllerProvider).visibleCollections, [
        tCollection,
      ]);
      notifier.setSearchQuery('office');
      expect(
        container.read(collectionsControllerProvider).visibleCollections,
        isEmpty,
      );
    });
  });
}
