import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/locations_screen.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../helpers/screen_matrix.dart';

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _LocationsScreenController extends TaxonomyController {
  _LocationsScreenController({required TaxonomyState initialState})
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

final _loadedState = TaxonomyState(
  locationTree: const [
    LocationTreeNode(
      id: 'loc-root',
      name: 'Home',
      recursiveItemCount: 2,
      children: [
        LocationTreeNode(
          id: 'loc-garage',
          name: 'Garage',
          recursiveItemCount: 1,
        ),
      ],
    ),
  ],
  tags: const [],
  locationsStatus: TaxonomyLoadStatus.loaded,
  tagsStatus: TaxonomyLoadStatus.empty,
  isRefreshing: false,
  mutationStatus: TaxonomyMutationStatus.idle,
  expandedLocationIds: const <String>{},
);

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  final overrides = <Override>[
    taxonomyControllerProvider.overrideWith(
      (ref) => _LocationsScreenController(initialState: _loadedState),
    ),
  ];

  testWidgets(
    'LocationsScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const LocationsScreen(),
        overrides: overrides,
      );
    },
  );

  testWidgets(
    'LocationsScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const LocationsScreen(),
        overrides: overrides,
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
