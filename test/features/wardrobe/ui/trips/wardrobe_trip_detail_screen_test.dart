// Widget tests for WardrobeTripDetailScreen: item names instead of raw ids,
// only valid pack-state moves offered, one-tap "packed", localized packing
// advice with dismissed rows hidden, not-found state, and layout at 320 px
// in Arabic (RTL) with 2x text in dark mode.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_trips_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/trips/wardrobe_trip_detail_screen.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockTripsRepository extends Mock implements WardrobeTripsRepository {}

class _MockItemsRepository extends Mock implements WardrobeItemsRepository {}

const _owner = WardrobeCapabilities(
  canRead: true,
  canManageItems: true,
  canManageLifecycle: true,
  canManagePlanning: true,
  canManageSharing: true,
  canManageAI: true,
);

WardrobeItem _item(String id, String name) => WardrobeItem(
  id: id,
  groupId: 'g-1',
  name: name,
  attributes: const WardrobeItemAttributes(wardrobeType: 'clothing'),
);

final _trip = WardrobeTrip(
  id: 't-1',
  groupId: 'g-1',
  destination: 'Lisbon',
  startDate: DateTime.utc(2026, 11, 2),
  endDate: DateTime.utc(2026, 11, 6),
  luggageCapacity: WardrobeLuggageCapacity.medium,
  activitiesJson: '["formal"]',
  createdAt: DateTime.utc(2026, 10, 1),
  updatedAt: DateTime.utc(2026, 10, 1),
);

void main() {
  late _MockTripsRepository trips;
  late _MockItemsRepository items;

  setUpAll(() {
    registerFallbackValue(
      const WardrobeUpdatePackItemStateRequest(state: 'planned'),
    );
  });

  setUp(() {
    trips = _MockTripsRepository();
    items = _MockItemsRepository();
    when(
      () => items.fetchItems(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [_item('item-1', 'Linen shirt'), _item('item-2', 'Loafers')],
    );
  });

  void stubDetail({
    List<WardrobePackListItem> rows = const [],
    List<WardrobePackingFinding> findings = const [],
  }) {
    when(
      () => trips.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => WardrobeTripDetailResponse(
        trip: _trip,
        items: rows,
        findings: findings,
        currentFindings: [
          for (final f in findings)
            if (!f.dismissed) f,
        ],
      ),
    );
  }

  Future<void> pump(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    Size size = const Size(800, 1600),
    double textScale = 1,
    bool dark = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final brightness = dark ? Brightness.dark : Brightness.light;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeTripsRepositoryProvider.overrideWithValue(trips),
          wardrobeItemsRepositoryProvider.overrideWithValue(items),
          wardrobeCapabilitiesProvider.overrideWithValue(_owner),
        ],
        child: MaterialApp(
          theme: (dark ? ThemeData.dark() : ThemeData.light()).copyWith(
            extensions: [HoomiColors.forHue(340, brightness)],
          ),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const WardrobeTripDetailScreen(tripId: 't-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final rows = [
    const WardrobePackListItem(
      id: 'p-1',
      tripId: 't-1',
      itemId: 'item-1',
      position: 0,
    ),
    const WardrobePackListItem(
      id: 'p-2',
      tripId: 't-1',
      itemId: 'item-2',
      state: WardrobePackState.packed,
      position: 1,
    ),
    const WardrobePackListItem(
      id: 'p-3',
      tripId: 't-1',
      itemId: 'deleted-item',
      state: WardrobePackState.missing,
      source: WardrobePackSource.fromLook,
      position: 2,
    ),
  ];

  testWidgets('shows item names, progress and only valid moves', (
    tester,
  ) async {
    stubDetail(rows: rows);
    await pump(tester);

    expect(find.text('Linen shirt'), findsOneWidget);
    expect(find.text('Loafers'), findsOneWidget);
    expect(find.text('Wardrobe item'), findsOneWidget);
    expect(find.textContaining('deleted-item'), findsNothing);
    expect(find.text('1 of 3 packed'), findsOneWidget);
    expect(find.text('1 item marked missing'), findsOneWidget);
    expect(find.textContaining('From a look'), findsOneWidget);

    await tester.tap(find.byTooltip('Actions for Linen shirt'));
    await tester.pumpAndSettle();
    expect(find.text('Mark as packed'), findsOneWidget);
    expect(find.text('Mark as missing'), findsOneWidget);
    expect(find.text('Mark as returned'), findsNothing);
    expect(find.text('Remove from list'), findsOneWidget);
    await tester.tapAt(Offset.zero);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Actions for Loafers'));
    await tester.pumpAndSettle();
    expect(find.text('Mark as returned'), findsOneWidget);
    expect(find.text('Mark as packed'), findsNothing);
  });

  testWidgets('one tap marks a planned item as packed', (tester) async {
    stubDetail(rows: rows);
    when(
      () => trips.updatePackItemState(
        't-1',
        'p-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => rows.first.copyWith(state: WardrobePackState.packed),
    );
    await pump(tester);

    await tester.tap(find.byTooltip('Mark Linen shirt as packed'));
    await tester.pumpAndSettle();

    final request =
        verify(
              () => trips.updatePackItemState(
                't-1',
                'p-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeUpdatePackItemStateRequest;
    expect(request.state, WardrobePackState.packed);
    expect(find.text('2 of 3 packed'), findsOneWidget);
  });

  testWidgets('a rejected move shows an error snackbar', (tester) async {
    stubDetail(rows: rows);
    when(
      () => trips.updatePackItemState(
        't-1',
        'p-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const ValidationException(message: 'invalid'));
    await pump(tester);

    await tester.tap(find.byTooltip('Mark Linen shirt as packed'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't update the item"), findsOneWidget);
  });

  testWidgets('packing advice is localized by code, unknown codes fall back '
      'to the English text, dismissed rows stay hidden (WR36/WR37)', (
    tester,
  ) async {
    final run = DateTime.utc(2026, 10, 10, 9);
    stubDetail(
      rows: rows,
      findings: [
        WardrobePackingFinding(
          id: 'f-1',
          tripId: 't-1',
          source: 'advisory',
          severity: 'warning',
          code: 'no_shoes_packed',
          subjectSummary: 'No shoes packed',
          explanation: 'Your trip has a formal activity but...',
          evaluatedAt: run,
        ),
        WardrobePackingFinding(
          id: 'f-2',
          tripId: 't-1',
          source: 'advisory',
          severity: 'warning',
          code: 'brand_new_check',
          subjectSummary: 'Pack an umbrella',
          explanation: 'Rain is likely.',
          evaluatedAt: run,
        ),
        WardrobePackingFinding(
          id: 'f-3',
          tripId: 't-1',
          source: 'advisory',
          severity: 'warning',
          code: 'no_formal_outfit',
          subjectSummary: 'No formal outfit',
          explanation: 'A formal activity...',
          dismissed: true,
          evaluatedAt: run,
        ),
      ],
    );
    await pump(tester, locale: const Locale('de'));

    expect(find.text('Keine Schuhe eingepackt'), findsOneWidget);
    expect(find.text('No shoes packed'), findsNothing);
    expect(find.text('Pack an umbrella'), findsOneWidget);
    expect(find.text('Kein formelles Outfit'), findsNothing);
    expect(find.text('Formeller Anlass'), findsOneWidget);
  });

  testWidgets('a deleted trip shows a not-found state with an app bar', (
    tester,
  ) async {
    when(
      () => trips.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NotFoundException(message: 'gone'));
    await pump(tester);

    expect(find.text('Trip not found'), findsOneWidget);
    expect(find.byType(GlassTopBar), findsOneWidget);
  });

  testWidgets('fits 320 px in Arabic with 2x text in dark mode', (
    tester,
  ) async {
    stubDetail(
      rows: [
        ...rows,
        const WardrobePackListItem(
          id: 'p-4',
          tripId: 't-1',
          itemId: 'item-1',
          note: 'Pack in the garment bag next to the suit jacket',
          position: 3,
        ),
      ],
    );
    await pump(
      tester,
      locale: const Locale('ar'),
      size: const Size(320, 900),
      textScale: 2,
      dark: true,
    );

    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(
      find.text('Loafers'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    final title = tester.getSize(find.text('Loafers'));
    expect(title.width, greaterThan(60), reason: 'no letter-per-line text');
  });
}
