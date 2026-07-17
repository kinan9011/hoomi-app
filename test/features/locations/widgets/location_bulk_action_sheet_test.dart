import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_action_sheet.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('renders 8 dropdown items', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationDetailControllerProvider.overrideWith(
            (ref, id) => _StubController(),
          ),
          taxonomyControllerProvider.overrideWith((ref) => _StubTaxonomy()),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: LocationBulkActionSheet(
              locationId: 'loc-1',
              selectedCount: 3,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('bulkActionDropdown')));
    await tester.pumpAndSettle();
    expect(find.text('Move'), findsWidgets);
    expect(find.text('Add tags'), findsWidgets);
    expect(find.text('Remove tags'), findsWidgets);
    expect(find.text('Set field'), findsWidgets);
    expect(find.text('Create maintenance'), findsWidgets);
    expect(find.text('Duplicate'), findsWidgets);
    expect(find.text('Delete'), findsWidgets);
    expect(find.text('Export'), findsWidgets);
  });

  testWidgets('Move: tapping the picker field opens LocationSingleSelectPicker', (
    tester,
  ) async {
    final stub = _StubController();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationDetailControllerProvider.overrideWith((ref, id) => stub),
          taxonomyControllerProvider.overrideWith((ref) => _StubTaxonomy()),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: LocationBulkActionSheet(
              locationId: 'loc-1',
              selectedCount: 2,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Default action is Move — picker field shows "Select" label.
    // Tap the field's open-picker affordance (FilledButton.tonalIcon with tune icon).
    final openPicker = find.byIcon(Icons.tune);
    expect(openPicker, findsOneWidget);
    await tester.tap(openPicker);
    await tester.pumpAndSettle();

    // The single-select picker sheet opened — proves onOpenPicker is wired
    // (would fail before this fix because onOpenPicker was a no-op).
    // The seeded "Garage" location is in the tree and should be visible.
    expect(find.text('Garage'), findsOneWidget);
  });
}

class _StubController extends LocationDetailController {
  _StubController()
    : super(
        locationId: 'loc-1',
        repository: _FakeLocationsRepository(),
        itemsRepository: _FakeItemsRepository(),
        cancelToken: CancelToken(),
      );

  String? lastBulkSetLocationId;

  @override
  Future<void> bulkSetLocation(String locationId) async {
    lastBulkSetLocationId = locationId;
  }
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _StubTaxonomy extends TaxonomyController {
  _StubTaxonomy()
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = TaxonomyState(
      locationTree: const [
        LocationTreeNode(
          id: 'loc-root',
          name: 'Home',
          recursiveItemCount: 1,
          children: [
            LocationTreeNode(
              id: 'loc-garage',
              name: 'Garage',
              recursiveItemCount: 1,
            ),
          ],
        ),
      ],
      tags: const <InventoryTag>[],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.loaded,
      isRefreshing: false,
      expandedLocationIds: const <String>{},
      mutationStatus: TaxonomyMutationStatus.idle,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}
