// Layout + behaviour tests for the shared taxonomy widgets (taxonomy picker,
// picker field, catalog chips). These widgets are reused by items, tags and
// templates, so they must survive 320x640 at textScaler 2.0 in German (long
// words) and Arabic (RTL) without overflow or letter-per-line wrapping.
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/location_catalog_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/catalog_chips.dart';
import 'package:hoomi_app/features/locations/ui/widgets/taxonomy_picker.dart';
import 'package:hoomi_app/features/locations/ui/widgets/taxonomy_picker_field.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

const _longName =
    'Kellerabstellraumregalfachunterteilung mit sehr langem Namen';

class _Taxonomy extends TaxonomyController {
  _Taxonomy(TaxonomyState initial)
    : super(
        locationsRepository: LocationsRepository(Dio()),
        tagsRepository: TagsRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  int refreshCalls = 0;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async => refreshCalls++;
}

TaxonomyState _state({
  List<LocationTreeNode> tree = const [],
  List<InventoryTag> tags = const [],
  TaxonomyLoadStatus locationsStatus = TaxonomyLoadStatus.loaded,
  TaxonomyLoadStatus tagsStatus = TaxonomyLoadStatus.loaded,
}) => TaxonomyState(
  locationTree: tree,
  tags: tags,
  locationsStatus: locationsStatus,
  tagsStatus: tagsStatus,
  isRefreshing: false,
  mutationStatus: TaxonomyMutationStatus.idle,
  expandedLocationIds: const <String>{},
);

final _tree = [
  const LocationTreeNode(
    id: 'house',
    name: 'House',
    recursiveItemCount: 4,
    children: [
      LocationTreeNode(
        id: 'kitchen',
        name: 'Kitchen',
        recursiveItemCount: 2,
        children: [
          LocationTreeNode(id: 'deep', name: _longName, recursiveItemCount: 1),
        ],
      ),
    ],
  ),
  const LocationTreeNode(id: 'garage', name: 'Garage'),
];

class _Catalog extends LocationCatalogController {
  _Catalog(LocationCatalog catalog)
    : super(repository: LocationsRepository(Dio())) {
    state = LocationCatalogState(
      catalog: catalog,
      isLoading: false,
      loaded: true,
    );
  }
}

const _catalog = LocationCatalog(
  core: [
    ItemTypeSpec(key: 'food', label: 'Food'),
    ItemTypeSpec(key: 'supplies', label: 'Supplies'),
    ItemTypeSpec(key: 'other', label: 'Other'),
  ],
  modules: [
    ItemTypeSpecGroup(
      moduleId: 'printing',
      name: '3D Printing',
      types: [
        ItemTypeSpec(key: 'filament', label: 'Filament'),
        ItemTypeSpec(key: 'spare', label: 'Spare parts'),
      ],
    ),
    ItemTypeSpecGroup(
      moduleId: 'wardrobe',
      name: 'Wardrobe',
      types: [ItemTypeSpec(key: 'accessory', label: 'Accessory')],
    ),
  ],
);

/// Fails when any multi-character label is squeezed narrower than 48px
/// while its natural width is larger (the "one letter per line" bug).
void expectNoLetterStacking(WidgetTester tester, String reason) {
  for (final p in tester.allRenderObjects.whereType<RenderParagraph>()) {
    if (!p.hasSize || p.size.isEmpty) continue;
    final text = p.text.toPlainText().trim();
    if (text.runes.length < 6) continue;
    final natural = p.getMaxIntrinsicWidth(double.infinity);
    expect(
      p.size.width >= math.min(natural - 1, 48),
      isTrue,
      reason: '"$text" squeezed to ${p.size.width}px ($reason)',
    );
  }
}

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  TaxonomyState? taxonomy,
  LocationCatalog catalog = _catalog,
  Locale locale = const Locale('en'),
  double textScale = 1,
  Size size = const Size(390, 844),
  _Taxonomy? controller,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final taxonomyController = controller ?? _Taxonomy(taxonomy ?? _state());
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        taxonomyControllerProvider.overrideWith((ref) => taxonomyController),
        locationCatalogProvider.overrideWith((ref) => _Catalog(catalog)),
      ],
      child: MaterialApp(
        locale: locale,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, app) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: app!,
        ),
        home: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('taxonomy picker behaviour', () {
    testWidgets('location options show item counts, not raw ids', (
      tester,
    ) async {
      await _pump(
        tester,
        LocationMultiSelectPicker(
          initialSelectedIds: const [],
          onApply: (_) {},
        ),
        taxonomy: _state(tree: _tree),
      );
      expect(find.text('House'), findsOneWidget);
      expect(find.text('4 items'), findsOneWidget);
      expect(find.text('house'), findsNothing);
      expect(find.textContaining('selected state'), findsNothing);
    });

    testWidgets('search matches names and shows the parent path', (
      tester,
    ) async {
      await _pump(
        tester,
        LocationMultiSelectPicker(
          initialSelectedIds: const [],
          onApply: (_) {},
        ),
        taxonomy: _state(tree: _tree),
      );
      await tester.enterText(find.byType(TextField), 'kitch');
      await tester.pumpAndSettle();
      expect(find.text('Kitchen'), findsOneWidget);
      expect(find.text('Garage'), findsNothing);
      expect(find.textContaining('House / Kitchen'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pumpAndSettle();
      expect(find.text('No matches'), findsOneWidget);
    });

    testWidgets('single select keeps one id and toggles off', (tester) async {
      String? applied = 'unset';
      await _pump(
        tester,
        LocationSingleSelectPicker(
          initialSelectedId: 'garage',
          onApply: (id) => applied = id,
        ),
        taxonomy: _state(tree: _tree),
      );
      expect(find.text('Select location'), findsOneWidget);
      await tester.tap(find.text('Kitchen'));
      await tester.pump();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();
      expect(applied, 'kitchen');
    });

    testWidgets('apply drops ids that no longer exist', (tester) async {
      List<String>? applied;
      await _pump(
        tester,
        LocationMultiSelectPicker(
          initialSelectedIds: const ['house', 'deleted-id'],
          onApply: (ids) => applied = ids,
        ),
        taxonomy: _state(tree: _tree),
      );
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();
      expect(applied, ['house']);
    });

    testWidgets('clear selection empties a multi selection', (tester) async {
      List<String>? applied;
      await _pump(
        tester,
        LocationMultiSelectPicker(
          initialSelectedIds: const ['house', 'garage'],
          onApply: (ids) => applied = ids,
        ),
        taxonomy: _state(tree: _tree),
      );
      expect(find.text('2 selected'), findsOneWidget);
      await tester.tap(find.text('Clear selection'));
      await tester.pump();
      expect(find.text('Nothing selected'), findsOneWidget);
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();
      expect(applied, isEmpty);
    });

    testWidgets('failure without data shows a retry that refreshes', (
      tester,
    ) async {
      final controller = _Taxonomy(
        _state(tagsStatus: TaxonomyLoadStatus.failure),
      );
      await _pump(
        tester,
        TagMultiSelectPicker(initialSelectedIds: const [], onApply: (_) {}),
        controller: controller,
      );
      expect(find.textContaining("Couldn't load the options"), findsOneWidget);
      await tester.tap(find.text('Retry'));
      await tester.pump();
      expect(controller.refreshCalls, 1);
    });

    testWidgets('empty tags show an empty state, not a load error', (
      tester,
    ) async {
      await _pump(
        tester,
        TagMultiSelectPicker(initialSelectedIds: const [], onApply: (_) {}),
        taxonomy: _state(tagsStatus: TaxonomyLoadStatus.empty),
      );
      expect(find.text('No tags yet'), findsOneWidget);
    });
  });

  group('catalog chips', () {
    testWidgets('labels are localized and module names come from l10n', (
      tester,
    ) async {
      await _pump(
        tester,
        CatalogChips(
          itemTypes: const [],
          assignedModules: const [],
          onItemTypesChanged: (_) {},
          onAssignedModulesChanged: (_) {},
        ),
        locale: const Locale('de'),
      );
      expect(find.text('Ersatzteile'), findsOneWidget);
      expect(find.text('Spare parts'), findsNothing);
      expect(find.text('Kleiderschrank'), findsOneWidget);
      expect(find.text('Wardrobe'), findsNothing);
    });

    testWidgets('selected values missing from the catalog stay removable', (
      tester,
    ) async {
      List<String>? modules;
      await _pump(
        tester,
        CatalogChips(
          itemTypes: const [],
          assignedModules: const ['retired-module'],
          onItemTypesChanged: (_) {},
          onAssignedModulesChanged: (v) => modules = v,
        ),
      );
      await tester.tap(find.text('retired-module'));
      expect(modules, isEmpty);
    });

    testWidgets('empty catalog shows a single hint and no module header', (
      tester,
    ) async {
      await _pump(
        tester,
        CatalogChips(
          itemTypes: const [],
          assignedModules: const [],
          onItemTypesChanged: (_) {},
          onAssignedModulesChanged: (_) {},
        ),
        catalog: const LocationCatalog(),
      );
      expect(find.text('Catalog unavailable'), findsOneWidget);
      expect(find.text('Used by modules'), findsNothing);
    });

    testWidgets('CatalogBadges shows localized names', (tester) async {
      await _pump(
        tester,
        const CatalogBadges(
          itemTypes: ['filament'],
          assignedModules: ['printing'],
        ),
        locale: const Locale('de'),
      );
      expect(find.text('Filament'), findsOneWidget);
      expect(find.text('3D-Druck'), findsOneWidget);
      expect(find.text('3D Printing'), findsNothing);
    });
  });

  group('320x640 @2.0x layout', () {
    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets('picker in ${locale.languageCode}', (tester) async {
        await _pump(
          tester,
          LocationMultiSelectPicker(
            initialSelectedIds: const ['deep'],
            onApply: (_) {},
          ),
          taxonomy: _state(tree: _tree),
          locale: locale,
          textScale: 2,
          size: const Size(320, 640),
        );
        expect(tester.takeException(), isNull);
        expectNoLetterStacking(tester, 'picker ${locale.languageCode}');
      });

      testWidgets('picker field in ${locale.languageCode}', (tester) async {
        await _pump(
          tester,
          TaxonomyPickerField(
            label: 'Lagerorte und Unterbereiche',
            selectedItems: const [
              TaxonomyPickerSelection(id: 'deep', label: _longName),
              TaxonomyPickerSelection(id: 'k', label: 'Kitchen'),
            ],
            onOpenPicker: () {},
            onRemove: (_) {},
          ),
          locale: locale,
          textScale: 2,
          size: const Size(320, 640),
        );
        expect(tester.takeException(), isNull);
        expectNoLetterStacking(tester, 'field ${locale.languageCode}');
      });

      testWidgets('catalog chips in ${locale.languageCode}', (tester) async {
        await _pump(
          tester,
          CatalogChips(
            itemTypes: const ['spare'],
            assignedModules: const ['printing'],
            onItemTypesChanged: (_) {},
            onAssignedModulesChanged: (_) {},
          ),
          locale: locale,
          textScale: 2,
          size: const Size(320, 640),
        );
        expect(tester.takeException(), isNull);
        expectNoLetterStacking(tester, 'chips ${locale.languageCode}');
      });
    }
  });
}
