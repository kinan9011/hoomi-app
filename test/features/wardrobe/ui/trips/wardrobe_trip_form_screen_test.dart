// Widget tests for WardrobeTripFormScreen: required destination, dates sent
// as YYYY-MM-DD calendar days, activities, opening the new trip after
// create, a full-replace edit that keeps fields the form does not show, and
// layout at 320 px in Arabic with 2x text.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_trips_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/trips/wardrobe_trip_form_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockTripsRepository extends Mock implements WardrobeTripsRepository {}

WardrobeTrip _trip({
  String id = 'trip-9',
  String destination = 'Paris',
  String? weather,
  String? activities,
}) => WardrobeTrip(
  id: id,
  groupId: 'g-1',
  destination: destination,
  startDate: DateTime.utc(2026, 11, 2),
  endDate: DateTime.utc(2026, 11, 6),
  weatherSnapshot: weather,
  activitiesJson: activities,
  luggageCapacity: WardrobeLuggageCapacity.large,
  laundryAvailable: true,
  notes: 'Hotel near the station',
  createdAt: DateTime.utc(2026, 10, 1),
  updatedAt: DateTime.utc(2026, 10, 1),
);

void main() {
  late _MockTripsRepository repo;

  setUpAll(() {
    registerFallbackValue(
      WardrobeTripWriteRequest(
        destination: 'x',
        startDate: DateTime.utc(2026),
        endDate: DateTime.utc(2026),
      ),
    );
  });

  setUp(() {
    repo = _MockTripsRepository();
    when(
      () => repo.fetchTrips(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeTripsListResponse());
  });

  Widget app({
    required Widget child,
    Locale locale = const Locale('en'),
    double textScale = 1,
    GoRouter? router,
  }) {
    final theme = ThemeData.light().copyWith(extensions: [HoomiColors.light]);
    Widget scale(BuildContext context, Widget? child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    );
    return ProviderScope(
      overrides: [wardrobeTripsRepositoryProvider.overrideWithValue(repo)],
      child: router != null
          ? MaterialApp.router(
              theme: theme,
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: scale,
              routerConfig: router,
            )
          : MaterialApp(
              theme: theme,
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: scale,
              home: child,
            ),
    );
  }

  GoRouter router() => GoRouter(
    initialLocation: '/wardrobe/trips/new',
    routes: [
      GoRoute(
        path: '/wardrobe/trips/new',
        builder: (_, _) => const WardrobeTripFormScreen(),
      ),
      GoRoute(
        path: '/wardrobe/trips/:id',
        builder: (_, state) =>
            Scaffold(body: Text('detail ${state.pathParameters['id']}')),
      ),
    ],
  );

  Future<void> setSize(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('destination is required', (tester) async {
    await setSize(tester, const Size(800, 1400));
    await tester.pumpWidget(app(child: const SizedBox(), router: router()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('This field is required.'), findsOneWidget);
    verifyNever(
      () => repo.createTrip(any(), cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('create sends YYYY-MM-DD calendar days and opens the new trip', (
    tester,
  ) async {
    await setSize(tester, const Size(800, 1400));
    when(
      () => repo.createTrip(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _trip());
    await tester.pumpWidget(app(child: const SizedBox(), router: router()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, '  Paris ');
    await tester.tap(find.text('Formal event'));
    await tester.pump();
    await tester.ensureVisible(find.text('Save'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final request =
        verify(
              () => repo.createTrip(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeTripWriteRequest;
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final json = request.toJson();
    expect(json['destination'], 'Paris');
    String day(DateTime d) => d.toIso8601String().substring(0, 10);
    expect(json['start_date'], day(today.add(const Duration(days: 7))));
    expect(json['end_date'], day(today.add(const Duration(days: 14))));
    expect(json['activities_json'], '["formal"]');
    expect(json['luggage_capacity'], 'carry_on');
    expect(find.text('detail trip-9'), findsOneWidget);
  });

  testWidgets('a failed create keeps the form open with an error', (
    tester,
  ) async {
    await setSize(tester, const Size(800, 1400));
    when(
      () => repo.createTrip(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));
    await tester.pumpWidget(app(child: const SizedBox(), router: router()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Paris');
    await tester.ensureVisible(find.text('Save'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't save trip"), findsOneWidget);
    expect(find.byType(WardrobeTripFormScreen), findsOneWidget);
  });

  testWidgets('edit prefills and sends the whole trip back', (tester) async {
    await setSize(tester, const Size(800, 1400));
    final original = _trip(
      weather: 'sunny 22C',
      activities: '["beach","diving"]',
    );
    when(
      () => repo.fetchTrip('trip-9', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => WardrobeTripDetailResponse(trip: original));
    when(
      () => repo.updateTrip(
        'trip-9',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => original.copyWith(destination: 'Nice'));

    await tester.pumpWidget(
      app(
        child: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<bool>(
                    builder: (_) =>
                        WardrobeTripFormScreen(initialTrip: original),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Edit Trip'), findsOneWidget);
    expect(find.text('Paris'), findsOneWidget);
    expect(find.text('Hotel near the station'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Nice');
    await tester.ensureVisible(find.text('Save'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final request =
        verify(
              () => repo.updateTrip(
                'trip-9',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeTripWriteRequest;
    final json = request.toJson();
    expect(json['destination'], 'Nice');
    expect(json['start_date'], '2026-11-02');
    expect(json['end_date'], '2026-11-06');
    expect(json['weather_snapshot'], 'sunny 22C');
    expect(json['activities_json'], '["beach","diving"]');
    expect(json['luggage_capacity'], 'large');
    expect(json['laundry_available'], isTrue);
    expect(json['notes'], 'Hotel near the station');
    expect(find.byType(WardrobeTripFormScreen), findsNothing);
  });

  test('activities keep unknown values and free text', () {
    expect(encodeWardrobeTripActivities({'formal'}, null), '["formal"]');
    expect(encodeWardrobeTripActivities({}, '["formal"]'), isNull);
    expect(
      encodeWardrobeTripActivities({'beach'}, '["formal","diving"]'),
      '["beach","diving"]',
    );
    expect(encodeWardrobeTripActivities({}, 'gala dinner'), 'gala dinner');
    expect(decodeWardrobeTripActivities('not json'), isEmpty);
  });

  testWidgets('fits 320 px in Arabic with 2x text', (tester) async {
    await setSize(tester, const Size(320, 900));
    await tester.pumpWidget(
      app(
        child: const SizedBox(),
        router: router(),
        locale: const Locale('ar'),
        textScale: 2,
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -2000));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
