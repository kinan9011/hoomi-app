import 'dart:async';

import 'package:dio/dio.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _MockLocationsRepository extends Mock implements LocationsRepository {}

class _MockTagsRepository extends Mock implements TagsRepository {}

void main() {
  late _MockLocationsRepository locationsRepository;
  late _MockTagsRepository tagsRepository;
  late TaxonomyController controller;

  final locationTree = [
    const LocationTreeNode(
      id: 'root',
      name: 'Home',
      recursiveItemCount: 3,
      children: [
        LocationTreeNode(id: 'child', name: 'Garage', recursiveItemCount: 1),
      ],
    ),
  ];

  final prunedLocationTree = [
    const LocationTreeNode(id: 'root', name: 'Home', recursiveItemCount: 2),
  ];

  final tags = [
    InventoryTag(
      id: 'tag-1',
      name: 'Fragile',
      color: '#2563EB',
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T08:30:00.000Z'),
    ),
  ];

  setUpAll(() {
    registerFallbackValue(
      const LocationCreateInput(
        name: 'Kitchen',
        description: '',
        parentId: null,
      ),
    );
    registerFallbackValue(
      const LocationUpdateInput(
        name: 'Kitchen',
        description: '',
        parentId: null,
      ),
    );
    registerFallbackValue(
      const TagCreateInput(name: 'Fragile', description: '', color: ''),
    );
    registerFallbackValue(
      const TagUpdateInput(name: 'Fragile', description: '', color: ''),
    );
    registerFallbackValue(CancelToken());
  });

  setUp(() async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues({});
    locationsRepository = _MockLocationsRepository();
    tagsRepository = _MockTagsRepository();
    controller = TaxonomyController(
      locationsRepository: locationsRepository,
      tagsRepository: tagsRepository,
      cancelToken: CancelToken(),
    );
  });

  test('load populates location tree and tags with loaded statuses', () async {
    when(
      () => locationsRepository.fetchLocationTree(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => locationTree);
    when(
      () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => tags);

    await controller.load();

    expect(controller.state.locationsStatus, TaxonomyLoadStatus.loaded);
    expect(controller.state.tagsStatus, TaxonomyLoadStatus.loaded);
    expect(controller.state.locationTree.single.id, 'root');
    expect(controller.state.tags.single.id, 'tag-1');
  });

  test(
    'refresh keeps item counts after pull-to-refresh (no showItems gate)',
    () async {
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => locationTree);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);

      await controller.load();
      expect(
        controller.state.locationTree.single.recursiveItemCount,
        greaterThan(0),
      );

      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => locationTree);
      await controller.refresh();

      expect(
        controller.state.locationTree.single.recursiveItemCount,
        greaterThan(0),
      );
    },
  );

  test('refresh preserves existing data while isRefreshing is true', () async {
    when(
      () => locationsRepository.fetchLocationTree(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => locationTree);
    when(
      () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => tags);
    await controller.load();

    final locationCompleter = Completer<List<LocationTreeNode>>();
    final tagsCompleter = Completer<List<InventoryTag>>();
    when(
      () => locationsRepository.fetchLocationTree(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => locationCompleter.future);
    when(
      () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => tagsCompleter.future);

    final refreshFuture = controller.refresh();
    await Future<void>.delayed(Duration.zero);

    expect(controller.state.isRefreshing, isTrue);
    expect(controller.state.locationTree, isNotEmpty);
    expect(controller.state.tags, isNotEmpty);

    locationCompleter.complete(locationTree);
    tagsCompleter.complete(tags);
    await refreshFuture;

    expect(controller.state.isRefreshing, isFalse);
  });

  test('toggleExpanded remembers IDs for current session only in state', () {
    controller.toggleExpanded('root');
    expect(controller.state.expandedLocationIds, {'root'});

    controller.toggleExpanded('root');
    expect(controller.state.expandedLocationIds, isEmpty);
  });

  test(
    'successful deleteLocation refreshes taxonomy and prunes removed expanded IDs',
    () async {
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => locationTree);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);
      await controller.load();
      controller.toggleExpanded('root');
      controller.toggleExpanded('child');

      when(
        () => locationsRepository.deleteLocation(
          'child',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => prunedLocationTree);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);

      await controller.deleteLocation('child');

      expect(controller.state.mutationStatus, TaxonomyMutationStatus.success);
      expect(controller.state.expandedLocationIds, {'root'});
      expect(
        controller.state.mutationNote?.type,
        TaxonomyMutationNoteType.success,
      );
    },
  );

  test(
    'deleteTag exposes stale active filter IDs through note and helper',
    () async {
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => locationTree);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);
      await controller.load();

      when(
        () => tagsRepository.deleteTag(
          'tag-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => locationTree);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const []);

      await controller.deleteTag(
        'tag-1',
        activeLocationFilterIds: const ['missing-location', 'root'],
        activeTagFilterIds: const ['tag-1', 'tag-2'],
      );

      expect(
        controller.state.mutationNote?.type,
        TaxonomyMutationNoteType.staleFiltersPruned,
      );
      expect(controller.state.lastStaleIds.locationIds, ['missing-location']);
      expect(controller.state.lastStaleIds.tagIds, ['tag-1', 'tag-2']);

      final stale = controller.findStaleFilterIds(
        activeLocationIds: const ['root', 'ghost'],
        activeTagIds: const ['ghost-tag'],
      );
      expect(stale.locationIds, ['ghost']);
      expect(stale.tagIds, ['ghost-tag']);
    },
  );

  // Phase 17 TREE-01 to TREE-04 tests

  test(
    'TREE-01: expandAll sets all location IDs in expandedLocationIds',
    () async {
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => locationTree);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);
      await controller.load();

      controller.expandAll();

      expect(
        controller.state.expandedLocationIds,
        containsAll(['root', 'child']),
      );
      expect(controller.state.expandedLocationIds.length, 2);
    },
  );

  test('TREE-02: collapseAll clears expandedLocationIds', () async {
    when(
      () => locationsRepository.fetchLocationTree(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => locationTree);
    when(
      () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => tags);
    await controller.load();

    controller.toggleExpanded('root');
    controller.toggleExpanded('child');
    expect(controller.state.expandedLocationIds, isNotEmpty);

    controller.collapseAll();

    expect(controller.state.expandedLocationIds, isEmpty);
  });

  test(
    'mutation failure preserves loaded data and exposes mutationError',
    () async {
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => locationTree);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);
      await controller.load();

      when(
        () => tagsRepository.createTag(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NetworkException(message: 'offline'));

      await controller.createTag(
        const TagCreateInput(name: 'New', description: '', color: '#2563EB'),
      );

      expect(controller.state.mutationStatus, TaxonomyMutationStatus.failure);
      expect(controller.state.mutationError, isA<NetworkException>());
      expect(controller.state.tags, isNotEmpty);
    },
  );

  test(
    'successful mutation with failed refresh keeps prior data and notes refresh failure',
    () async {
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => locationTree);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);
      await controller.load();

      when(
        () => locationsRepository.updateLocation(
          'root',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => LocationSummary(
          id: 'root',
          name: 'Home',
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-02T08:30:00.000Z'),
        ),
      );
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NetworkException(message: 'offline'));
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);

      await controller.updateLocation(
        'root',
        const LocationUpdateInput(name: 'Home Updated'),
      );

      expect(controller.state.mutationStatus, TaxonomyMutationStatus.success);
      expect(
        controller.state.mutationNote?.type,
        TaxonomyMutationNoteType.refreshFailure,
      );
      expect(controller.state.locationTree.single.id, 'root');
      expect(controller.state.locationsStatus, TaxonomyLoadStatus.failure);
    },
  );

  group('mutation results', () {
    LocationSummary created() => LocationSummary(
      id: 'new',
      name: 'Kitchen',
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );

    void stubReload() {
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => locationTree);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);
    }

    test('createLocation returns true on success', () async {
      stubReload();
      when(
        () => locationsRepository.createLocation(any()),
      ).thenAnswer((_) async => created());
      expect(
        await controller.createLocation(const LocationCreateInput(name: 'K')),
        isTrue,
      );
      expect(controller.state.mutationStatus, TaxonomyMutationStatus.success);
    });

    test('createLocation returns false and records the error', () async {
      when(
        () => locationsRepository.createLocation(any()),
      ).thenThrow(const ValidationException(message: 'bad'));
      expect(
        await controller.createLocation(const LocationCreateInput(name: 'K')),
        isFalse,
      );
      expect(controller.state.mutationStatus, TaxonomyMutationStatus.failure);
    });

    test('disposal mid-mutation (WebSocket echo rebuilds the provider) '
        'still reports success and does not throw', () async {
      final gate = Completer<List<LocationTreeNode>>();
      when(
        () => locationsRepository.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => gate.future);
      when(
        () => tagsRepository.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tags);
      when(
        () => locationsRepository.createLocation(any()),
      ).thenAnswer((_) async => created());

      final result = controller.createLocation(
        const LocationCreateInput(name: 'K'),
      );
      await Future<void>.delayed(Duration.zero);
      controller.dispose();
      gate.complete(locationTree);
      expect(await result, isTrue);
    });
  });
}
