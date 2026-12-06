// Widget coverage for the place/move sheet: client-side mirror of the
// backend's validateDestination (exactly one destination, "other" needs a
// note) and the locations load-failure state.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_move_location_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocationsRepository extends Mock implements LocationsRepository {}

void main() {
  late _MockLocationsRepository locations;
  late List<WardrobeMoveRequest> submitted;

  setUp(() {
    locations = _MockLocationsRepository();
    submitted = [];
  });

  void stubLocations(Future<List<LocationSummary>> Function() answer) {
    when(
      () => locations.fetchLocations(
        filterChildren: any(named: 'filterChildren'),
        cancelToken: any(named: 'cancelToken'),
        itemTypes: any(named: 'itemTypes'),
        assignedModules: any(named: 'assignedModules'),
      ),
    ).thenAnswer((_) => answer());
  }

  Future<void> pumpSheet(
    WidgetTester tester, {
    WardrobeLocationCurrent? current,
  }) async {
    tester.view.physicalSize = const Size(400, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [locationsRepositoryProvider.overrideWithValue(locations)],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: WardrobeMoveLocationSheet(
              current: current,
              onSubmit: (request) async {
                submitted.add(request);
                return true;
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final closet = LocationSummary(
    id: 'loc-1',
    name: 'Bedroom closet',
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );

  testWidgets('a specific location must be picked before saving', (
    tester,
  ) async {
    stubLocations(() async => [closet]);
    await pumpSheet(tester);

    await tester.tap(find.text('Save location'));
    await tester.pumpAndSettle();

    expect(find.text('Choose a location'), findsWidgets);
    expect(submitted, isEmpty);

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bedroom closet').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save location'));
    await tester.pumpAndSettle();

    expect(submitted.single.locationId, 'loc-1');
    expect(submitted.single.pseudoLocation, 'none');
  });

  testWidgets('"Other" needs a note; the note is sent with the move', (
    tester,
  ) async {
    stubLocations(() async => [closet]);
    await pumpSheet(
      tester,
      current: const WardrobeLocationCurrent(
        wardrobeProfileId: 'p1',
        pseudoLocation: 'other',
      ),
    );

    // An item in a pseudo place opens on the "Other place" tab.
    await tester.tap(find.text('Save location'));
    await tester.pumpAndSettle();
    expect(find.text('Add a short note for "Other"'), findsOneWidget);
    expect(submitted, isEmpty);

    await tester.enterText(find.byType(TextField).last, 'At my sister');
    await tester.tap(find.text('Save location'));
    await tester.pumpAndSettle();

    expect(submitted.single.pseudoLocation, 'other');
    expect(submitted.single.locationId, isNull);
    expect(submitted.single.note, 'At my sister');
  });

  testWidgets('a locations load failure offers a retry', (tester) async {
    var attempts = 0;
    stubLocations(() async {
      attempts++;
      if (attempts == 1) throw Exception('offline');
      return [closet];
    });
    await pumpSheet(tester);

    expect(find.text("Couldn't load your locations"), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(attempts, 2);
    expect(find.text("Couldn't load your locations"), findsNothing);
  });
}
