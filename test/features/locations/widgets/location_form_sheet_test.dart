import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/locations_screen.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_form_sheet.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());

  @override
  Future<LocationCatalog> fetchCatalog({CancelToken? cancelToken}) async =>
      LocationCatalog.empty();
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
      locationTree: [LocationTreeNode(id: 'garage', name: 'Garage')],
      tags: <InventoryTag>[],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.loaded,
      isRefreshing: false,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: <String>{},
    );
  }

  final created = <LocationCreateInput>[];
  final updated = <LocationUpdateInput>[];
  bool succeed = true;
  Object? failWith;
  Completer<void>? gate;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<bool> createLocation(
    LocationCreateInput input, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) async {
    created.add(input);
    await gate?.future;
    return succeed;
  }

  @override
  Future<bool> updateLocation(
    String id,
    LocationUpdateInput input, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) async {
    updated.add(input);
    if (failWith != null) {
      state = state.copyWith(mutationError: failWith);
    }
    return succeed;
  }
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  Future<_StubTaxonomy> pump(
    WidgetTester tester, {
    Widget Function(BuildContext context)? home,
  }) async {
    final taxonomy = _StubTaxonomy();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taxonomyControllerProvider.overrideWith((ref) => taxonomy),
          locationsRepositoryProvider.overrideWithValue(
            _FakeLocationsRepository(),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) =>
                home?.call(context) ??
                Scaffold(
                  body: Center(
                    child: TextButton(
                      onPressed: () => LocationFormSheet.show(context),
                      child: const Text('open'),
                    ),
                  ),
                ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return taxonomy;
  }

  Widget editHost(BuildContext context) => Scaffold(
    body: Center(
      child: TextButton(
        onPressed: () => LocationFormSheet.show(
          context,
          editingLocationId: 'garage',
          initialName: 'Garage',
        ),
        child: const Text('open'),
      ),
    ),
  );

  testWidgets('create succeeds: sheet closes and a snackbar confirms', (
    tester,
  ) async {
    final taxonomy = await pump(tester);
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('locationNameField')),
      '  Attic ',
    );
    await tester.tap(find.byKey(const Key('locationSubmitButton')));
    await tester.pumpAndSettle();

    expect(taxonomy.created.single.name, 'Attic');
    expect(find.byType(LocationFormSheet), findsNothing);
    expect(find.text('Location created'), findsOneWidget);
  });

  testWidgets('create failure keeps the sheet open with an inline error', (
    tester,
  ) async {
    final taxonomy = await pump(tester);
    taxonomy.succeed = false;
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('locationNameField')), 'Attic');
    await tester.tap(find.byKey(const Key('locationSubmitButton')));
    await tester.pumpAndSettle();

    expect(find.byType(LocationFormSheet), findsOneWidget);
    expect(
      find.text(
        'Hoomi could not create this location. Check the connection and '
        'try again.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('double tap on submit sends one request', (tester) async {
    final taxonomy = await pump(tester);
    taxonomy.gate = Completer<void>();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('locationNameField')), 'Attic');
    await tester.tap(find.byKey(const Key('locationSubmitButton')));
    await tester.pump();
    await tester.tap(
      find.byKey(const Key('locationSubmitButton')),
      warnIfMissed: false,
    );
    await tester.pump();
    taxonomy.gate!.complete();
    await tester.pumpAndSettle();

    expect(taxonomy.created, hasLength(1));
  });

  testWidgets('edit without a known description omits it (no pre-fetch)', (
    tester,
  ) async {
    final taxonomy = await pump(tester, home: editHost);
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(
      find.byKey(const Key('locationDescriptionField')),
    );
    expect(field.controller!.text, isEmpty);
    expect(
      find.text('Leave empty to keep the current description.'),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const Key('locationSubmitButton')));
    await tester.pumpAndSettle();
    // Null = the PUT omits description and the server keeps it (L33).
    expect(taxonomy.updated.single.description, isNull);
    expect(find.text('Location updated'), findsOneWidget);
  });

  testWidgets('invalid_location_parent shows the parent error', (tester) async {
    final taxonomy = await pump(tester, home: editHost);
    taxonomy
      ..succeed = false
      ..failWith = const ValidationException(
        message: 'bad parent',
        code: 'invalid_location_parent',
      );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('locationSubmitButton')));
    await tester.pumpAndSettle();

    expect(
      find.text("This parent can't be used. Choose a different location."),
      findsOneWidget,
    );
  });

  testWidgets('?create=1 opens the create sheet on first frame', (
    tester,
  ) async {
    await pump(tester, home: (_) => const LocationsScreen(openCreate: true));
    expect(find.text('New location'), findsOneWidget);
  });
}
