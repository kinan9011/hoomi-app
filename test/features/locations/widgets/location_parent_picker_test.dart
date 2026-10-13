import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_parent_picker.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

const _tree = [
  LocationTreeNode(
    id: 'house',
    name: 'House',
    children: [
      LocationTreeNode(
        id: 'kitchen',
        name: 'Kitchen',
        children: [LocationTreeNode(id: 'drawer', name: 'Drawer')],
      ),
    ],
  ),
  LocationTreeNode(id: 'garage', name: 'Garage'),
];

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _StubTaxonomy extends TaxonomyController {
  _StubTaxonomy()
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = const TaxonomyState(
      locationTree: _tree,
      tags: <InventoryTag>[],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.loaded,
      isRefreshing: false,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: <String>{},
    );
  }

  @override
  Future<void> load() async {}
}

void main() {
  group('flattenParentOptions / descendantIdsOf', () {
    test('flattens depth-first with levels and breadcrumb paths', () {
      final options = flattenParentOptions(_tree);
      expect(options.map((o) => o.id), [
        'house',
        'kitchen',
        'drawer',
        'garage',
      ]);
      expect(options.map((o) => o.level), [0, 1, 2, 0]);
      expect(options[2].path, 'House / Kitchen / Drawer');
    });

    test('collects every transitive descendant', () {
      final options = flattenParentOptions(_tree);
      expect(descendantIdsOf(options, 'house'), {'kitchen', 'drawer'});
      expect(descendantIdsOf(options, 'garage'), isEmpty);
    });
  });

  Future<List<String?>> pumpPicker(
    WidgetTester tester, {
    String? editing,
    String? selected,
  }) async {
    final picked = <String?>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taxonomyControllerProvider.overrideWith((ref) => _StubTaxonomy()),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: LocationParentPicker(
              selectedParentId: selected,
              editingLocationId: editing,
              onChanged: picked.add,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return picked;
  }

  testWidgets('field shows the selected parent path', (tester) async {
    await pumpPicker(tester, selected: 'kitchen');
    expect(find.text('House / Kitchen'), findsOneWidget);
  });

  testWidgets('editing blocks the location itself and its descendants', (
    tester,
  ) async {
    final picked = await pumpPicker(tester, editing: 'kitchen');

    await tester.tap(find.byKey(const Key('locationParentPickerField')));
    await tester.pumpAndSettle();

    ListTile tile(String id) =>
        tester.widget<ListTile>(find.byKey(ValueKey('parentOption-$id')));
    expect(tile('kitchen').enabled, isFalse);
    expect(tile('drawer').enabled, isFalse);
    expect(tile('house').enabled, isTrue);
    expect(find.text("Can't move a location inside itself"), findsNWidgets(2));
    // No raw UUIDs as subtitles any more.
    expect(find.text('house'), findsNothing);

    await tester.tap(find.text('Garage'));
    await tester.pumpAndSettle();
    expect(picked, ['garage']);
  });

  testWidgets('top-level choice clears the parent', (tester) async {
    final picked = await pumpPicker(tester, selected: 'house');

    await tester.tap(find.byKey(const Key('locationParentPickerField')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('None (top level)').last);
    await tester.pumpAndSettle();
    expect(picked, [null]);
  });
}
