// Width / text-scale / RTL regression tests for the locations module.
//
// User-reported bug: some elements got so narrow that text wrapped one
// letter per line. These tests pump the main locations surfaces at phone
// (320x640, textScaler 2.0), tablet (800) and desktop (1280) widths in
// German (long words) and Arabic (RTL) and assert there are no overflow
// exceptions and that key labels keep a readable width.
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/location_detail_screen.dart';
import 'package:hoomi_app/features/locations/ui/locations_screen.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_action_sheet.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_maintenance_sheet.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_form_sheet.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_label_dialog.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

const _longName = 'Kellerabstellraumregalfach Nummer drei';

/// A 6-level deep chain so the deepest row gets the maximum indent.
LocationTreeNode _deepChain(int depth, [int level = 0]) {
  return LocationTreeNode(
    id: 'loc-$level',
    name: '$_longName $level',
    recursiveItemCount: 12,
    directItemCount: 3,
    children: level + 1 < depth ? [_deepChain(depth, level + 1)] : const [],
    items: level + 1 == depth
        ? const [ItemTreeNode(id: 'item-1', name: 'Werkzeugkastenschublade')]
        : const [],
  );
}

TaxonomyState _deepTreeState() {
  final root = _deepChain(6);
  final ids = <String>{for (var i = 0; i < 6; i++) 'loc-$i'};
  return TaxonomyState(
    locationTree: [root],
    tags: const <InventoryTag>[],
    locationsStatus: TaxonomyLoadStatus.loaded,
    tagsStatus: TaxonomyLoadStatus.loaded,
    isRefreshing: false,
    mutationStatus: TaxonomyMutationStatus.idle,
    expandedLocationIds: ids,
    parentOfId: {for (var i = 1; i < 6; i++) 'loc-$i': 'loc-${i - 1}'},
  );
}

const _emptyTreeState = TaxonomyState(
  locationTree: <LocationTreeNode>[],
  tags: <InventoryTag>[],
  locationsStatus: TaxonomyLoadStatus.empty,
  tagsStatus: TaxonomyLoadStatus.empty,
  isRefreshing: false,
  mutationStatus: TaxonomyMutationStatus.idle,
  expandedLocationIds: <String>{},
);

class _Variant {
  const _Variant(
    this.name,
    this.size,
    this.locale,
    this.textScale, {
    this.brightness = Brightness.light,
  });
  final String name;
  final Size size;
  final Locale locale;
  final double textScale;
  final Brightness brightness;
}

const _variants = <_Variant>[
  _Variant('phone de x2', Size(320, 640), Locale('de'), 2.0),
  _Variant(
    'phone ar x2 (RTL, dark)',
    Size(320, 640),
    Locale('ar'),
    2.0,
    brightness: Brightness.dark,
  ),
  _Variant('phone en x1', Size(320, 640), Locale('en'), 1.0),
  _Variant('tablet de', Size(800, 1000), Locale('de'), 1.0),
  _Variant(
    'desktop ar (dark)',
    Size(1280, 900),
    Locale('ar'),
    1.0,
    brightness: Brightness.dark,
  ),
];

/// The real app theme (tokens, density, input decoration), not a stub.
ThemeData _theme(_Variant v) =>
    AppTheme.buildTheme(state: AppearanceState(), brightness: v.brightness);

void _setSurface(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Widget _scaled(BuildContext context, Widget? child, double scale) {
  return MediaQuery(
    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
    child: child!,
  );
}

/// Fails when a text box is squeezed far below its natural single-line
/// width (the "one letter per line" bug).
void _expectReadableWidth(WidgetTester tester, Finder finder) {
  for (final element in finder.evaluate()) {
    final paragraph = element.renderObject;
    if (paragraph is! RenderParagraph || !paragraph.hasSize) continue;
    final natural = paragraph.getMaxIntrinsicWidth(double.infinity);
    final floor = math.min(natural, 90.0);
    expect(
      paragraph.size.width,
      greaterThanOrEqualTo(floor - 0.5),
      reason:
          '"${paragraph.text.toPlainText()}" squeezed to '
          '${paragraph.size.width.toStringAsFixed(1)}px',
    );
  }
}

/// All rendered Text widgets in the tree must keep a readable width.
void _expectNoSqueezedText(WidgetTester tester) {
  _expectReadableWidth(tester, find.byType(RichText));
}

void _drainExceptions(WidgetTester tester, String label) {
  final errors = <Object>[];
  Object? e;
  while ((e = tester.takeException()) != null) {
    errors.add(e!);
  }
  expect(errors, isEmpty, reason: '$label: $errors');
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());

  // CatalogChips loads the catalog; keep tests off the network.
  @override
  Future<LocationCatalog> fetchCatalog({CancelToken? cancelToken}) async =>
      LocationCatalog.empty();

  @override
  Future<LocationSummary> getLocation(
    String id, {
    CancelToken? cancelToken,
  }) async => _detailLocation();
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _StubTaxonomy extends TaxonomyController {
  _StubTaxonomy(TaxonomyState initial)
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _StubDetail extends LocationDetailController {
  _StubDetail(LocationDetailState initial)
    : super(
        locationId: initial.locationId,
        repository: _FakeLocationsRepository(),
        itemsRepository: _FakeItemsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> reload() async {}
}

LocationSummary _detailLocation() => LocationSummary(
  id: 'loc-1',
  name: '$_longName mit Überlänge',
  description: 'Beschreibung',
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
  parent: const LocationRelationSummary(id: 'loc-0', name: _longName),
  children: const [
    LocationRelationSummary(id: 'loc-2', name: 'Unterfach links oben'),
    LocationRelationSummary(id: 'loc-3', name: 'Unterfach rechts'),
  ],
  itemCount: 4,
);

LocationDetailState _detailState({bool selection = false}) {
  final loc = _detailLocation();
  final items = [
    for (var i = 0; i < 3; i++)
      ItemSummary(
        id: 'item-$i',
        assetId: 'A-$i',
        name: 'Akkuschraubergehäuse $i',
        quantity: 1,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
  ];
  return LocationDetailState(
    locationId: loc.id,
    status: LocationDetailStatus.loaded,
    location: loc,
    query: ItemsQuery(locationIds: [loc.id]),
    viewMode: ItemsViewMode.grid,
    selectedItemIds: selection ? {'item-0', 'item-1'} : const <String>{},
    items: items,
    total: items.length,
    page: 1,
    isLoadingMore: false,
  );
}

Future<void> _pumpLocations(
  WidgetTester tester,
  _Variant v,
  TaxonomyState state,
) async {
  _setSurface(tester, v.size);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        taxonomyControllerProvider.overrideWith((ref) => _StubTaxonomy(state)),
        locationsRepositoryProvider.overrideWithValue(
          _FakeLocationsRepository(),
        ),
      ],
      child: MaterialApp(
        locale: v.locale,
        theme: _theme(v),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (c, child) => _scaled(c, child, v.textScale),
        home: const LocationsScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _pumpDetail(
  WidgetTester tester,
  _Variant v,
  LocationDetailState state,
) async {
  _setSurface(tester, v.size);
  final router = GoRouter(
    initialLocation: '${Routes.locations_}/loc-1',
    routes: [
      GoRoute(
        path: Routes.locations_,
        builder: (context, s) => const Scaffold(body: Text('root')),
        routes: [
          GoRoute(
            path: ':id',
            builder: (context, s) =>
                LocationDetailScreen(locationId: s.pathParameters['id']!),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        locationDetailControllerProvider.overrideWith(
          (ref, id) => _StubDetail(state),
        ),
        taxonomyControllerProvider.overrideWith(
          (ref) => _StubTaxonomy(_deepTreeState()),
        ),
        locationsRepositoryProvider.overrideWithValue(
          _FakeLocationsRepository(),
        ),
      ],
      child: MaterialApp.router(
        locale: v.locale,
        theme: _theme(v),
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (c, child) => _scaled(c, child, v.textScale),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _pumpSheet(WidgetTester tester, _Variant v, Widget sheet) async {
  _setSurface(tester, v.size);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        taxonomyControllerProvider.overrideWith(
          (ref) => _StubTaxonomy(_deepTreeState()),
        ),
        locationsRepositoryProvider.overrideWithValue(
          _FakeLocationsRepository(),
        ),
        locationDetailControllerProvider.overrideWith(
          (ref, id) => _StubDetail(_detailState(selection: true)),
        ),
      ],
      child: MaterialApp(
        locale: v.locale,
        theme: _theme(v),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (c, child) => _scaled(c, child, v.textScale),
        home: Scaffold(body: sheet),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  for (final v in _variants) {
    group(v.name, () {
      testWidgets('locations tree (6 levels deep) has no squeezed text', (
        tester,
      ) async {
        await _pumpLocations(tester, v, _deepTreeState());
        _drainExceptions(tester, 'rooms');
        _expectNoSqueezedText(tester);
        // The hierarchy lives in the Tree segment (Rooms is the default).
        await tester.tap(
          find.bySemanticsLabel(switch (v.locale.languageCode) {
            'de' => 'Baum',
            'ar' => 'شجرة',
            _ => 'Tree',
          }),
        );
        await tester.pumpAndSettle();
        _drainExceptions(tester, 'tree');
        // The deepest location row must still be readable.
        final deepest = find.text('$_longName 5');
        await tester.scrollUntilVisible(
          deepest,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        _drainExceptions(tester, 'tree scrolled');
        _expectNoSqueezedText(tester);
      });

      testWidgets('locations empty state has no overflow', (tester) async {
        await _pumpLocations(tester, v, _emptyTreeState);
        _drainExceptions(tester, 'empty');
        _expectNoSqueezedText(tester);
      });

      testWidgets('location detail has no overflow', (tester) async {
        await _pumpDetail(tester, v, _detailState());
        _drainExceptions(tester, 'detail');
        _expectNoSqueezedText(tester);
      });

      testWidgets('location detail in selection mode has no overflow', (
        tester,
      ) async {
        await _pumpDetail(tester, v, _detailState(selection: true));
        _drainExceptions(tester, 'detail selection');
        _expectNoSqueezedText(tester);
      });

      testWidgets('form sheet (edit) has no overflow', (tester) async {
        await _pumpSheet(
          tester,
          v,
          const LocationFormSheet(
            editingLocationId: 'loc-1',
            initialName: _longName,
            initialDescription: 'Beschreibung',
            initialParentId: 'loc-0',
          ),
        );
        _drainExceptions(tester, 'form');
        _expectNoSqueezedText(tester);
      });

      testWidgets('bulk action + maintenance sheets have no overflow', (
        tester,
      ) async {
        await _pumpSheet(
          tester,
          v,
          const LocationBulkActionSheet(locationId: 'loc-1', selectedCount: 2),
        );
        _drainExceptions(tester, 'bulk');
        _expectNoSqueezedText(tester);

        await _pumpSheet(
          tester,
          v,
          LocationBulkMaintenanceSheet(count: 2, onSubmit: (_) {}),
        );
        _drainExceptions(tester, 'maintenance');
        _expectNoSqueezedText(tester);
      });

      testWidgets('label dialog has no overflow', (tester) async {
        await _pumpSheet(
          tester,
          v,
          Builder(
            builder: (context) => Center(
              child: FilledButton(
                onPressed: () => LocationLabelDialog.show(
                  context,
                  location: _detailLocation(),
                  breadcrumb: '$_longName / $_longName',
                  itemCount: 4,
                ),
                child: const Text('open'),
              ),
            ),
          ),
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        _drainExceptions(tester, 'label');
        _expectNoSqueezedText(tester);
      });
    });
  }
}
