import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_locations_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_spool_create_screen.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

class _MockLocationsRepo extends Mock implements LocationsRepository {}

class _MockTagsRepo extends Mock implements TagsRepository {}

class _StubFilaments extends PrintingFilamentsController {
  _StubFilaments(PrintingRepository repo)
    : super(repository: repo, cancelToken: CancelToken()) {
    state = const PrintingFilamentsState(
      status: PrintingFilamentsStatus.loaded,
      filaments: [
        FilamentOut(id: 'mat-1', name: 'PLA Galaxy Black', material: 'PLA'),
      ],
      mutationStatus: PrintingFilamentMutationStatus.idle,
    );
  }
}

class _StubSpools extends PrintingSpoolsController {
  _StubSpools(PrintingRepository repo)
    : super(repository: repo, cancelToken: CancelToken());

  SpoolCreate? lastCreate;

  @override
  Future<SpoolOut> createSpool(SpoolCreate request) async {
    lastCreate = request;
    return SpoolOut(id: 'spool-x', weightTotal: request.weightTotal);
  }
}

class _StubLocations extends PrintingLocationsController {
  _StubLocations() : super(_MockLocationsRepo());

  @override
  PrintingLocationsState get state => const PrintingLocationsState(
    status: PrintingLocationsStatus.loaded,
    locations: [],
  );

  @override
  Future<void> refresh() async {}
}

class _StubTaxonomy extends TaxonomyController {
  _StubTaxonomy()
    : super(
        locationsRepository: _MockLocationsRepo(),
        tagsRepository: _MockTagsRepo(),
        cancelToken: CancelToken(),
      ) {
    state = const TaxonomyState(
      locationTree: [
        LocationTreeNode(
          id: 'home',
          name: 'Home',
          children: [LocationTreeNode(id: 'shelf', name: 'Shelf')],
        ),
      ],
      tags: [],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.empty,
      isRefreshing: false,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: <String>{},
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

Future<_StubSpools> _pumpCreate(WidgetTester tester) async {
  final repo = PrintingRepository(_MockDio());
  final spools = _StubSpools(repo);
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(body: Text('home')),
        routes: [
          GoRoute(
            path: 'create',
            builder: (context, state) => const PrintingSpoolCreateScreen(),
          ),
        ],
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dioProvider.overrideWithValue(_MockDio()),
        printingFilamentsControllerProvider.overrideWith(
          (ref) => _StubFilaments(repo),
        ),
        printingSpoolsControllerProvider.overrideWith((ref) => spools),
        printingLocationsControllerProvider.overrideWith(
          (ref) => _StubLocations(),
        ),
        taxonomyControllerProvider.overrideWith((ref) => _StubTaxonomy()),
      ],
      child: MaterialApp.router(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  router.push('/create');
  await tester.pumpAndSettle();
  return spools;
}

Future<void> _pickNestedShelf(WidgetTester tester) async {
  final field = find.byKey(const Key('spoolLocationField'));
  await tester.ensureVisible(field);
  await tester.tap(field);
  await tester.pumpAndSettle();
  // Expand "Home", then pick its child "Shelf".
  await tester.tap(find.byTooltip('Expand'), warnIfMissed: false);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Shelf'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('full UI submit parses decimal commas and remaining weight', (
    tester,
  ) async {
    final spools = await _pumpCreate(tester);

    await tester.tap(find.text('Material / Filament'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('PLA Galaxy Black'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), '1000,5');
    await tester.enterText(find.byType(TextFormField).at(1), '250');
    await tester.enterText(find.byType(TextFormField).at(2), '19,99');
    await tester.pumpAndSettle();

    await _pickNestedShelf(tester);
    // Nested locations resolve from the tree, not the flat printing list.
    expect(find.text('Shelf'), findsOneWidget);

    await tester.tap(find.text('Save Spool'));
    await tester.pumpAndSettle();

    final created = spools.lastCreate;
    expect(created, isNotNull);
    expect(created!.materialId, 'mat-1');
    expect(created.weightTotal, 1000.5);
    expect(created.weightUsed, closeTo(750.5, 1e-9));
    expect(created.price, 19.99);
    expect(created.locationId, 'shelf');
    expect(find.text('home'), findsOneWidget); // popped back
  });

  testWidgets('rejects a negative-looking or malformed price', (tester) async {
    final spools = await _pumpCreate(tester);

    await tester.tap(find.text('Material / Filament'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('PLA Galaxy Black'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), '1000');
    // The formatter blocks letters; a lone separator is still malformed.
    await tester.enterText(find.byType(TextFormField).at(2), ',');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save Spool'));
    await tester.pumpAndSettle();

    expect(spools.lastCreate, isNull);
    expect(find.text('Enter a valid price'), findsOneWidget);
  });

  testWidgets('dismissing the location picker keeps the current location', (
    tester,
  ) async {
    await _pumpCreate(tester);
    await _pickNestedShelf(tester);
    expect(find.text('Shelf'), findsOneWidget);

    final field = find.byKey(const Key('spoolLocationField'));
    await tester.ensureVisible(field);
    await tester.tap(field);
    await tester.pumpAndSettle();
    // The app bar also has a Close button; tap the sheet's (last) one.
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();

    expect(find.text('Shelf'), findsOneWidget);
  });
}
