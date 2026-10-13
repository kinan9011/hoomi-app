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

  Future<void> pumpScreen(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    Size size = const Size(800, 1400),
    double textScale = 1,
  }) async {
    tester.view.physicalSize = size;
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
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const WardrobeTripsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('renders empty state when no trips exist', (tester) async {
    when(
      () => repository.fetchTrips(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeTripsListResponse(trips: []));

    await pumpScreen(tester);

    expect(find.text('No trips planned'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsWidgets);
  });

  testWidgets('renders list of trips when available', (tester) async {
    when(
      () => repository.fetchTrips(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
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

  WardrobeTrip trip(String id, String destination, DateTime start) =>
      WardrobeTrip(
        id: id,
        groupId: 'group-1',
        destination: destination,
        startDate: start,
        endDate: start.add(const Duration(days: 3)),
        packedCount: 2,
        missingCount: 1,
        createdAt: DateTime.utc(2020),
        updatedAt: DateTime.utc(2020),
      );

  testWidgets('upcoming trips come before past ones, with readable dates', (
    tester,
  ) async {
    final now = DateTime.now();
    final soon = DateTime.utc(
      now.year,
      now.month,
      now.day,
    ).add(const Duration(days: 10));
    when(
      () => repository.fetchTrips(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => WardrobeTripsListResponse(
        trips: [
          trip('old', 'Old trip', DateTime.utc(2020, 3, 1)),
          trip('next', 'Next trip', soon),
        ],
      ),
    );

    await pumpScreen(tester);

    final next = tester.getTopLeft(find.text('Next trip')).dy;
    final old = tester.getTopLeft(find.text('Old trip')).dy;
    expect(next, lessThan(old));
    expect(find.text('Mar 1, 2020 – Mar 4, 2020'), findsOneWidget);
    expect(find.text('In 10 days'), findsOneWidget);
    expect(find.text('Past trip'), findsOneWidget);
    expect(find.textContaining('T00:00'), findsNothing);
  });

  testWidgets('delete asks first and reports the result', (tester) async {
    when(
      () => repository.fetchTrips(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => WardrobeTripsListResponse(
        trips: [trip('t-1', 'Rome', DateTime.utc(2020, 3, 1))],
      ),
    );
    when(
      () =>
          repository.deleteTrip('t-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeTripDeleteResponse(deleted: true, id: 't-1'),
    );
    await pumpScreen(tester);

    await tester.tap(find.byTooltip('Delete trip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    verifyNever(
      () =>
          repository.deleteTrip(any(), cancelToken: any(named: 'cancelToken')),
    );

    await tester.tap(find.byTooltip('Delete trip'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete trip'));
    await tester.pumpAndSettle();

    expect(find.text('Trip deleted'), findsOneWidget);
    expect(find.text('No trips planned'), findsOneWidget);
  });

  testWidgets('fits 320 px in Arabic with 2x text', (tester) async {
    when(
      () => repository.fetchTrips(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => WardrobeTripsListResponse(
        trips: [
          trip(
            't-1',
            'A very long destination name for a summer holiday by the sea',
            DateTime.utc(2020, 3, 1),
          ),
        ],
      ),
    );
    await pumpScreen(
      tester,
      locale: const Locale('ar'),
      size: const Size(320, 800),
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
  });
}
