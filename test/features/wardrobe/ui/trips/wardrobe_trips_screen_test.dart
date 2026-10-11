// Widget tests for WardrobeTripsScreen.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_trips_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/trips/wardrobe_trips_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockTripsRepository extends Mock implements WardrobeTripsRepository {}

void main() {
  late _MockTripsRepository repository;

  setUp(() {
    repository = _MockTripsRepository();
  });

  Future<void> pumpScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeTripsRepositoryProvider.overrideWithValue(repository),
          wardrobeCapabilitiesProvider.overrideWithValue(
            const WardrobeCapabilities(
              canRead: true,
              canManageItems: true,
              canManageLifecycle: true,
              canManagePlanning: true,
              canManageSharing: true,
              canManageAI: true,
            ),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const WardrobeTripsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('renders empty state when no trips exist', (tester) async {
    when(() => repository.fetchTrips(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const WardrobeTripsListResponse(trips: []));

    await pumpScreen(tester);

    expect(find.text('No trips planned'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsWidgets);
  });

  testWidgets('renders list of trips when available', (tester) async {
    when(() => repository.fetchTrips(cancelToken: any(named: 'cancelToken')))
        .thenAnswer(
      (_) async => WardrobeTripsListResponse(
        trips: [
          WardrobeTrip(
            id: 'trip-1',
            groupId: 'group-1',
            destination: 'Paris Fashion Week',
            startDate: DateTime.utc(2026, 9, 20),
            endDate: DateTime.utc(2026, 9, 27),
            luggageCapacity: WardrobeLuggageCapacity.carryOn,
            createdAt: DateTime.utc(2026, 9, 1),
            updatedAt: DateTime.utc(2026, 9, 1),
          ),
        ],
      ),
    );

    await pumpScreen(tester);

    expect(find.text('Paris Fashion Week'), findsOneWidget);
    expect(find.text('Carry-on'), findsOneWidget);
  });
}
