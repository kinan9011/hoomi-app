import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/locations_screen.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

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

  bool refreshCalled = false;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {
    refreshCalled = true;
  }
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  Future<_LocationsScreenController> pumpScreen(
    WidgetTester tester, {
    required TaxonomyState state,
  }) async {
    final controller = _LocationsScreenController(initialState: state);
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taxonomyControllerProvider.overrideWith((ref) => controller),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const LocationsScreen(),
        ),
      ),
    );
    await tester.pump();
    return controller;
  }

  TaxonomyState buildLoadedState({bool isRefreshing = false}) {
    return TaxonomyState(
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
      isRefreshing: isRefreshing,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: const <String>{},
    );
  }

  testWidgets('loaded roots are collapsed initially and expand on tap', (
    tester,
  ) async {
    await pumpScreen(tester, state: buildLoadedState());

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Garage'), findsNothing);

    await tester.tap(find.byTooltip('Expand'));
    await tester.pumpAndSettle();

    expect(find.text('Garage'), findsOneWidget);
  });

  testWidgets('empty state shows Create First Location', (tester) async {
    await pumpScreen(
      tester,
      state: const TaxonomyState(
        locationTree: <LocationTreeNode>[],
        tags: <InventoryTag>[],
        locationsStatus: TaxonomyLoadStatus.empty,
        tagsStatus: TaxonomyLoadStatus.empty,
        isRefreshing: false,
        mutationStatus: TaxonomyMutationStatus.idle,
        expandedLocationIds: <String>{},
      ),
    );

    expect(find.text('Create First Location'), findsOneWidget);
  });

  testWidgets('create action opens the form sheet', (tester) async {
    await pumpScreen(tester, state: buildLoadedState());

    await tester.tap(find.text('Create Location'));
    await tester.pumpAndSettle();

    expect(find.text('Location Name'), findsOneWidget);
  });

  testWidgets('delete action opens confirmation before controller delete', (
    tester,
  ) async {
    await pumpScreen(tester, state: buildLoadedState());

    await tester.tap(find.byTooltip('Delete Location'));
    await tester.pumpAndSettle();

    expect(find.text('Delete location?'), findsOneWidget);
  });

  testWidgets('refresh indicator path keeps rows visible', (tester) async {
    await pumpScreen(tester, state: buildLoadedState(isRefreshing: true));

    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });
}
