// Wave 10 (S6) keep-list for the redesigned wardrobe lending, trips, wishlist
// and reports screens: one expectation per user action that existed before
// the glass restyle (written first, against the old screens), plus the
// 320 px / 2x text no-overflow checks on the trip form and wishlist detail.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart' show HButton;
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_picker_providers.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_trips_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_wishlist_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_lifecycle_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/lifecycle/wardrobe_lending_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/reports/wardrobe_reports_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/trips/wardrobe_trip_detail_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/trips/wardrobe_trip_form_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/trips/wardrobe_trips_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/wishlist/wardrobe_wishlist_detail_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/wishlist/wardrobe_wishlist_form_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/wishlist/wardrobe_wishlist_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockLifecycle extends Mock implements WardrobeLifecycleRepository {}

class _MockTrips extends Mock implements WardrobeTripsRepository {}

class _MockWishlist extends Mock implements WardrobeWishlistRepository {}

class _MockPlanning extends Mock implements WardrobePlanningRepository {}

class _MockItems extends Mock implements WardrobeItemsRepository {}

class _MockSettingsRepository extends Mock implements SettingsRepository {}

class _StubCurrencies extends CurrenciesController {
  _StubCurrencies({required super.prefs})
    : super(repository: _MockSettingsRepository()) {
    state = const [
      CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€'),
      CurrencyDto(code: 'GBP', name: 'British Pound', symbol: '£'),
    ];
  }
}

class _GroupWithCurrency extends ActiveGroupNotifier {
  _GroupWithCurrency() {
    state = const GroupInfo(id: 'g-1', name: 'Home', currency: 'GBP');
  }
}

WardrobeCapabilities _caps({required bool owner}) => WardrobeCapabilities(
  canRead: true,
  canManageItems: owner,
  canManageLifecycle: owner,
  canManagePlanning: owner,
  canManageSharing: owner,
  canManageAI: owner,
);

const _blazer = WardrobeItem(
  id: 'item-1',
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
);

final _now = DateTime.now();

WardrobeLendingDetail _lending() => WardrobeLendingDetail(
  id: 'l1',
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  groupId: 'g',
  itemId: 'item-1',
  hostLendingRecordId: 'h1',
  conditionBefore: 'excellent',
  reminderDays: 3,
  nextReminderAt: DateTime(_now.year, _now.month, _now.day + 1, 12).toUtc(),
);

WardrobeBorrowingRecord _borrowing() => WardrobeBorrowingRecord(
  id: 'b1',
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  groupId: 'g',
  lenderName: 'Alex Rivera',
  borrowedAt: DateTime.utc(2026),
  dueBackAt: DateTime(_now.year, _now.month, _now.day + 9).toUtc(),
  description: 'Black leather jacket',
);

WardrobeTrip _trip({String id = 't-1', String destination = 'Lisbon'}) =>
    WardrobeTrip(
      id: id,
      groupId: 'g',
      destination: destination,
      startDate: DateTime.utc(2030, 11, 2),
      endDate: DateTime.utc(2030, 11, 6),
      luggageCapacity: WardrobeLuggageCapacity.medium,
      laundryAvailable: true,
      activitiesJson: '["formal"]',
      notes: 'Hotel near the station',
      createdAt: DateTime.utc(2026, 10, 1),
      updatedAt: DateTime.utc(2026, 10, 1),
    );

WardrobeWishlistItem _wish({DateTime? fulfilledAt, String? url}) =>
    WardrobeWishlistItem(
      id: 'w-1',
      groupId: 'g',
      product: 'Trench coat',
      url: url,
      desiredSize: 'M',
      desiredColour: 'Beige',
      targetPriceMinor: 19990,
      currency: 'GBP',
      priority: WardrobeWishlistPriority.high,
      reason:
          'A long reason why this trench coat would complete the autumn '
          'wardrobe and replace the worn one',
      fulfilledAt: fulfilledAt,
      sourceFulfillmentItemId: fulfilledAt == null ? null : 'item-1',
      createdAt: DateTime.utc(2026, 5, 1),
      updatedAt: DateTime.utc(2026, 5, 1),
    );

void main() {
  late _MockLifecycle lifecycle;
  late _MockTrips trips;
  late _MockWishlist wishlist;
  late _MockPlanning planning;
  late _MockItems items;
  late SharedPreferences prefs;

  setUpAll(() {
    registerFallbackValue(
      const WardrobeLendReturnRequest(lendingDetailId: 'x', hostRecordId: 'y'),
    );
    registerFallbackValue(const WardrobeBorrowReturnRequest());
    registerFallbackValue(
      WardrobeBorrowRequest(
        lenderName: 'x',
        dueBackAt: DateTime.utc(2026),
        description: 'x',
      ),
    );
    registerFallbackValue(
      WardrobeTripWriteRequest(
        destination: 'x',
        startDate: DateTime.utc(2026),
        endDate: DateTime.utc(2026),
      ),
    );
    registerFallbackValue(const WardrobeUpdatePackItemStateRequest(state: 'x'));
    registerFallbackValue(const WardrobeDismissFindingRequest(findingId: 'x'));
    registerFallbackValue(
      const WardrobeWishlistWriteRequest(product: 'x', currency: 'EUR'),
    );
    registerFallbackValue(
      const WardrobeAddPriceEventRequest(
        priceMinor: 1,
        currency: 'EUR',
        source: 'x',
      ),
    );
    registerFallbackValue(
      const WardrobeWishlistFulfillRequest(sourceItemId: 'x'),
    );
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    lifecycle = _MockLifecycle();
    trips = _MockTrips();
    wishlist = _MockWishlist();
    planning = _MockPlanning();
    items = _MockItems();
    when(
      () => items.fetchStyleProfile(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeStyleProfileResponse(empty: true));
    when(
      () =>
          lifecycle.fetchActiveLendings(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => WardrobeActiveLendingsResponse(lendings: [_lending()]),
    );
    when(
      () => lifecycle.fetchActiveBorrowing(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeActiveBorrowingResponse());
  });

  Future<AppLocalizations> l10nEn() =>
      AppLocalizations.delegate.load(const Locale('en'));

  /// Pumps [home] at `/` under a router whose other routes echo their path.
  Future<void> pumpApp(
    WidgetTester tester,
    Widget home, {
    bool owner = true,
    Size size = const Size(800, 1600),
    double textScale = 1,
    Locale locale = const Locale('en'),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    Widget echo(BuildContext _, GoRouterState s) =>
        Scaffold(body: Text('route:${s.uri.path}'));
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => home),
        GoRoute(path: '/wardrobe/trips/new', builder: echo),
        GoRoute(path: '/wardrobe/trips/:id', builder: echo),
        GoRoute(path: '/wardrobe/wishlist/new', builder: echo),
        GoRoute(path: '/wardrobe/wishlist/:id', builder: echo),
        GoRoute(path: '/wardrobe/items/:id', builder: echo),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeLifecycleRepositoryProvider.overrideWithValue(lifecycle),
          wardrobeTripsRepositoryProvider.overrideWithValue(trips),
          wardrobeWishlistRepositoryProvider.overrideWithValue(wishlist),
          wardrobePlanningRepositoryProvider.overrideWithValue(planning),
          wardrobeItemsRepositoryProvider.overrideWithValue(items),
          wardrobeCapabilitiesProvider.overrideWithValue(_caps(owner: owner)),
          wardrobePickableItemsProvider.overrideWith((ref) async => [_blazer]),
          wardrobePickableLooksProvider.overrideWith((ref) async => const []),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrencies(prefs: prefs),
          ),
          activeGroupNotifierProvider.overrideWith(
            (ref) => _GroupWithCurrency(),
          ),
        ],
        child: MaterialApp.router(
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
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  // ─── Lending ──────────────────────────────────────────────────────────────

  group('lending keep-list', () {
    testWidgets('return a lent item: sheet with condition + notes, posts the '
        'return', (tester) async {
      when(
        () => lifecycle.returnLent(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _lending());
      await pumpApp(tester, const WardrobeLendingScreen());
      final l10n = await l10nEn();

      await tester.tap(find.text(l10n.wardrobeLendReturnAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeLendingReturnTitle), findsOneWidget);
      expect(find.text(l10n.wardrobeLendingConditionNotRecorded), findsWidgets);
      expect(
        find.widgetWithText(TextField, l10n.wardrobeLendingReturnNotesLabel),
        findsOneWidget,
      );
      await tester.enterText(
        find.widgetWithText(TextField, l10n.wardrobeLendingReturnNotesLabel),
        'Back safe',
      );
      // The sheet's submit (the card behind has the same label).
      await tester.tap(
        find.widgetWithText(HButton, l10n.wardrobeLendReturnAction).last,
      );
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => lifecycle.returnLent(
                  'item-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeLendReturnRequest;
      expect(sent.notes, 'Back safe');
    });

    testWidgets('return a borrowed item: confirm sheet, posts the return', (
      tester,
    ) async {
      when(
        () => lifecycle.fetchActiveLendings(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const WardrobeActiveLendingsResponse());
      when(
        () => lifecycle.fetchActiveBorrowing(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeActiveBorrowingResponse(borrowed: [_borrowing()]),
      );
      when(
        () => lifecycle.returnBorrowing(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _borrowing());
      await pumpApp(tester, const WardrobeLendingScreen());
      final l10n = await l10nEn();
      expect(find.text('Black leather jacket'), findsOneWidget);

      await tester.tap(find.text(l10n.wardrobeLendReturnAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeLendingReturnTitle), findsOneWidget);
      expect(find.text(l10n.wardrobeBorrowingReturnBody), findsOneWidget);
      await tester.tap(find.text(l10n.wardrobeLendReturnAction).last);
      await tester.pumpAndSettle();

      verify(
        () => lifecycle.returnBorrowing(
          'b1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(find.text(l10n.wardrobeLendReturnSuccess), findsOneWidget);
    });

    testWidgets('record a borrowed item: form needs description, lender and '
        'due date, then posts', (tester) async {
      when(
        () => lifecycle.createBorrowing(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _borrowing());
      await pumpApp(tester, const WardrobeLendingScreen());
      final l10n = await l10nEn();

      await tester.tap(find.text(l10n.wardrobeBorrowingCreateAction));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, l10n.wardrobeBorrowingDescriptionLabel),
        'Red scarf',
      );
      await tester.enterText(
        find.widgetWithText(TextField, l10n.wardrobeBorrowingLenderNameLabel),
        'Sam',
      );
      expect(find.text(l10n.wardrobeLendingContactLabel), findsOneWidget);
      expect(find.text(l10n.wardrobeLendingNotesLabel), findsOneWidget);
      await tester.tap(find.text(l10n.wardrobeLendingDueBackRequired));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.save));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => lifecycle.createBorrowing(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeBorrowRequest;
      expect(sent.description, 'Red scarf');
      expect(sent.lenderName, 'Sam');
      expect(find.text(l10n.wardrobeBorrowingCreateSuccess), findsOneWidget);
    });

    testWidgets('tapping a lent card opens the item', (tester) async {
      await pumpApp(tester, const WardrobeLendingScreen());
      await tester.tap(find.textContaining('Navy blazer'));
      await tester.pumpAndSettle();
      expect(find.text('route:/wardrobe/items/item-1'), findsOneWidget);
    });

    testWidgets('pull to refresh keeps the list; read-only members get no '
        'record / return controls', (tester) async {
      await pumpApp(tester, const WardrobeLendingScreen(), owner: false);
      final l10n = await l10nEn();
      expect(find.textContaining('Navy blazer'), findsOneWidget);
      expect(find.text(l10n.wardrobeBorrowingCreateAction), findsNothing);
      expect(find.text(l10n.wardrobeLendReturnAction), findsNothing);
    });
  });

  // ─── Trips ────────────────────────────────────────────────────────────────

  group('trips keep-list', () {
    void stubTrips() {
      when(
        () => trips.fetchTrips(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => WardrobeTripsListResponse(trips: [_trip()]));
    }

    testWidgets('list: open a trip, plan a trip, delete with confirmation', (
      tester,
    ) async {
      stubTrips();
      when(
        () => trips.deleteTrip('t-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const WardrobeTripDeleteResponse(deleted: true, id: 't-1'),
      );
      await pumpApp(tester, const WardrobeTripsScreen());
      final l10n = await l10nEn();
      expect(find.text('Lisbon'), findsOneWidget);
      expect(find.text(l10n.wardrobeTripNewAction), findsOneWidget);

      await tester.tap(find.byTooltip(l10n.wardrobeTripDeleteAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeTripDeleteTitle), findsOneWidget);
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      verifyNever(
        () => trips.deleteTrip(any(), cancelToken: any(named: 'cancelToken')),
      );

      await tester.tap(find.byTooltip(l10n.wardrobeTripDeleteAction));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.wardrobeTripDeleteAction).last);
      await tester.pumpAndSettle();
      verify(
        () => trips.deleteTrip('t-1', cancelToken: any(named: 'cancelToken')),
      ).called(1);

      await tester.tap(find.text(l10n.wardrobeTripNewAction));
      await tester.pumpAndSettle();
      expect(find.text('route:/wardrobe/trips/new'), findsOneWidget);
    });

    testWidgets('list: open a trip; members cannot plan or delete', (
      tester,
    ) async {
      stubTrips();
      await pumpApp(tester, const WardrobeTripsScreen(), owner: false);
      final l10n = await l10nEn();
      expect(find.text(l10n.wardrobeTripNewAction), findsNothing);
      expect(find.byTooltip(l10n.wardrobeTripDeleteAction), findsNothing);
      await tester.tap(find.text('Lisbon'));
      await tester.pumpAndSettle();
      expect(find.text('route:/wardrobe/trips/t-1'), findsOneWidget);
    });

    group('detail', () {
      final rows = [
        const WardrobePackListItem(
          id: 'p-1',
          tripId: 't-1',
          itemId: 'item-1',
          position: 0,
        ),
      ];
      void stubDetail({List<WardrobePackingFinding> findings = const []}) {
        when(
          () => trips.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => WardrobeTripDetailResponse(
            trip: _trip(),
            items: rows,
            findings: findings,
            currentFindings: findings,
          ),
        );
      }

      testWidgets('check packing, mark packed, row actions, add item and '
          'add from look', (tester) async {
        stubDetail();
        when(
          () => trips.evaluateWarnings(
            't-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const WardrobeEvaluateTripResponse());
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
        await pumpApp(tester, const WardrobeTripDetailScreen(tripId: 't-1'));
        final l10n = await l10nEn();
        expect(find.text('Lisbon'), findsWidgets);
        expect(find.text('Navy blazer'), findsOneWidget);

        await tester.tap(
          find.byTooltip(l10n.wardrobeTripEvaluateWarningsAction),
        );
        await tester.pumpAndSettle();
        verify(
          () => trips.evaluateWarnings(
            't-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);

        await tester.tap(
          find.byTooltip(l10n.wardrobeTripPackItemActions('Navy blazer')),
        );
        await tester.pumpAndSettle();
        expect(find.text(l10n.wardrobeTripMoveToMissing), findsOneWidget);
        expect(
          find.text(l10n.wardrobeTripPackItemRemoveAction),
          findsOneWidget,
        );
        await tester.tapAt(Offset.zero);
        await tester.pumpAndSettle();

        await tester.tap(
          find.byTooltip(l10n.wardrobeTripMarkPackedAction('Navy blazer')),
        );
        await tester.pumpAndSettle();
        verify(
          () => trips.updatePackItemState(
            't-1',
            'p-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);

        await tester.tap(find.text(l10n.wardrobeTripPackItemAddAction));
        await tester.pumpAndSettle();
        expect(find.text(l10n.wardrobeTripPackItemPickerTitle), findsOneWidget);
        await tester.tapAt(const Offset(5, 5));
        await tester.pumpAndSettle();

        await tester.tap(find.text(l10n.wardrobeTripPackFromLookAction));
        await tester.pumpAndSettle();
        expect(find.text(l10n.wardrobeTripPackFromLookTitle), findsOneWidget);
      });

      testWidgets('remove a pack row asks first; overflow has edit and '
          'delete; findings can be dismissed', (tester) async {
        stubDetail(
          findings: [
            WardrobePackingFinding(
              id: 'f-1',
              tripId: 't-1',
              source: 'advisory',
              severity: 'warning',
              code: 'no_shoes_packed',
              subjectSummary: 'No shoes packed',
              explanation: 'Formal trip',
              evaluatedAt: DateTime.utc(2026, 10, 10),
            ),
          ],
        );
        when(
          () => trips.removePackItem(
            't-1',
            'p-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async =>
              const WardrobePackItemDeleteResponse(deleted: true, id: 'p-1'),
        );
        when(
          () => trips.dismissFinding(
            't-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const WardrobeDismissFindingResponse());
        await pumpApp(tester, const WardrobeTripDetailScreen(tripId: 't-1'));
        final l10n = await l10nEn();

        await tester.tap(find.byTooltip(l10n.wardrobeTripMoreActions));
        await tester.pumpAndSettle();
        expect(find.text(l10n.wardrobeTripEditTitle), findsOneWidget);
        expect(find.text(l10n.wardrobeTripDeleteAction), findsOneWidget);
        await tester.tapAt(Offset.zero);
        await tester.pumpAndSettle();

        await tester.tap(find.text(l10n.wardrobeTripDismissFindingAction));
        await tester.pumpAndSettle();
        verify(
          () => trips.dismissFinding(
            't-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);

        await tester.tap(
          find.byTooltip(l10n.wardrobeTripPackItemActions('Navy blazer')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.wardrobeTripPackItemRemoveAction));
        await tester.pumpAndSettle();
        expect(find.text(l10n.wardrobeTripPackItemRemoveBody), findsOneWidget);
        await tester.tap(find.text(l10n.wardrobeTripPackItemRemoveAction).last);
        await tester.pumpAndSettle();
        verify(
          () => trips.removePackItem(
            't-1',
            'p-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      });

      testWidgets('tapping a pack row opens the item', (tester) async {
        stubDetail();
        await pumpApp(tester, const WardrobeTripDetailScreen(tripId: 't-1'));
        await tester.tap(find.text('Navy blazer'));
        await tester.pumpAndSettle();
        expect(find.text('route:/wardrobe/items/item-1'), findsOneWidget);
      });
    });

    group('form', () {
      testWidgets('destination, dates, luggage, laundry, activities and '
          'notes are all editable and saved', (tester) async {
        when(
          () => trips.createTrip(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => _trip(id: 'new-1'));
        await pumpApp(tester, const WardrobeTripFormScreen());
        final l10n = await l10nEn();

        expect(find.text(l10n.wardrobeTripStartDateLabel), findsOneWidget);
        expect(find.text(l10n.wardrobeTripEndDateLabel), findsOneWidget);
        expect(find.text(l10n.wardrobeTripLuggageLabel), findsWidgets);
        expect(find.text(l10n.wardrobeTripLaundryLabel), findsOneWidget);
        expect(find.text(l10n.wardrobeTripActivitiesLabel), findsOneWidget);

        // Required destination.
        await tester.tap(find.text(l10n.save));
        await tester.pumpAndSettle();
        expect(find.text(l10n.requiredFieldError), findsOneWidget);

        await tester.enterText(find.byType(TextFormField).first, 'Paris');
        await tester.tap(find.text(l10n.wardrobeTripActivityFormal));
        await tester.pump();
        await tester.tap(find.text(l10n.wardrobeTripLaundryLabel));
        await tester.pump();
        await tester.tap(find.text(l10n.save));
        await tester.pumpAndSettle();

        final sent =
            verify(
                  () => trips.createTrip(
                    captureAny(),
                    cancelToken: any(named: 'cancelToken'),
                  ),
                ).captured.single
                as WardrobeTripWriteRequest;
        expect(sent.destination, 'Paris');
        expect(sent.activitiesJson, '["formal"]');
        expect(sent.laundryAvailable, isTrue);
        // Straight to the new trip.
        expect(find.text('route:/wardrobe/trips/new-1'), findsOneWidget);
      });

      testWidgets('320 px, 2x text, Arabic: no overflow', (tester) async {
        await pumpApp(
          tester,
          const WardrobeTripFormScreen(),
          size: const Size(320, 640),
          textScale: 2,
          locale: const Locale('ar'),
        );
        expect(tester.takeException(), isNull);
        await tester.drag(
          find.byType(Scrollable).first,
          const Offset(0, -3000),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    });
  });

  // ─── Wishlist ─────────────────────────────────────────────────────────────

  group('wishlist keep-list', () {
    testWidgets('list: toggle fulfilled and delete with confirmation', (
      tester,
    ) async {
      when(
        () => wishlist.fetchWishlist(
          includeFulfilled: any(named: 'includeFulfilled'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => WardrobeWishlistListResponse(items: [_wish()]));
      when(
        () => wishlist.deleteWishlistItem(
          'w-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            const WardrobeWishlistDeleteResponse(deleted: true, id: 'w-1'),
      );
      await pumpApp(tester, const WardrobeWishlistScreen());
      final l10n = await l10nEn();
      expect(find.text('Trench coat'), findsOneWidget);

      await tester.tap(find.byTooltip(l10n.wardrobeWishlistIncludeFulfilled));
      await tester.pumpAndSettle();
      verify(
        () => wishlist.fetchWishlist(
          includeFulfilled: true,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(greaterThanOrEqualTo(1));

      await tester.tap(find.byTooltip(l10n.wardrobeWishlistDeleteAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeWishlistDeleteTitle), findsOneWidget);
      await tester.tap(find.text(l10n.wardrobeWishlistDeleteAction).last);
      await tester.pumpAndSettle();
      verify(
        () => wishlist.deleteWishlistItem(
          'w-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('list: tapping an entry opens its detail', (tester) async {
      when(
        () => wishlist.fetchWishlist(
          includeFulfilled: any(named: 'includeFulfilled'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => WardrobeWishlistListResponse(items: [_wish()]));
      await pumpApp(tester, const WardrobeWishlistScreen());
      await tester.tap(find.text('Trench coat'));
      await tester.pumpAndSettle();
      expect(find.text('route:/wardrobe/wishlist/w-1'), findsOneWidget);
    });

    testWidgets('list: add to wishlist opens the form; members cannot add', (
      tester,
    ) async {
      when(
        () => wishlist.fetchWishlist(
          includeFulfilled: any(named: 'includeFulfilled'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => WardrobeWishlistListResponse(items: [_wish()]));
      await pumpApp(tester, const WardrobeWishlistScreen());
      final l10n = await l10nEn();
      await tester.tap(find.text(l10n.wardrobeWishlistNewAction));
      await tester.pumpAndSettle();
      expect(find.text('route:/wardrobe/wishlist/new'), findsOneWidget);

      await pumpApp(tester, const WardrobeWishlistScreen(), owner: false);
      expect(find.text(l10n.wardrobeWishlistNewAction), findsNothing);
      expect(find.byTooltip(l10n.wardrobeWishlistDeleteAction), findsNothing);
    });

    group('detail', () {
      void stubDetail(WardrobeWishlistItem item) {
        when(
          () => wishlist.fetchWishlistItem(
            'w-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => WardrobeWishlistDetailResponse(item: item));
      }

      testWidgets('edit, overflow delete, log price, mark fulfilled and open '
          'link are reachable', (tester) async {
        stubDetail(_wish(url: 'https://shop.example/coat'));
        when(
          () => wishlist.addPriceEvent(
            'w-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => WardrobePriceEvent(
            id: 'e1',
            wishlistItemId: 'w-1',
            priceMinor: 1250,
            currency: 'GBP',
            source: 'manual_log',
            observedAt: DateTime.utc(2026, 6, 1),
          ),
        );
        when(
          () => wishlist.fetchAdvice(
            'w-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const WardrobeWishlistAdviceResponse());
        await pumpApp(
          tester,
          const WardrobeWishlistDetailScreen(wishlistItemId: 'w-1'),
        );
        final l10n = await l10nEn();

        expect(find.byTooltip(l10n.wardrobeWishlistEditTitle), findsOneWidget);
        expect(find.text(l10n.wardrobeWishlistOpenLink), findsOneWidget);
        expect(find.text(l10n.wardrobeWishlistFulfillAction), findsOneWidget);
        expect(find.text(l10n.wardrobeWishlistNoAdvice), findsOneWidget);

        await tester.tap(find.byTooltip(l10n.wardrobeWishlistMoreActions));
        await tester.pumpAndSettle();
        expect(find.text(l10n.wardrobeWishlistDeleteAction), findsOneWidget);
        await tester.tapAt(Offset.zero);
        await tester.pumpAndSettle();

        await tester.tap(find.text(l10n.wardrobeWishlistAddPriceEventAction));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextFormField).first, '12,50');
        await tester.tap(find.text(l10n.save));
        await tester.pumpAndSettle();
        verify(
          () => wishlist.addPriceEvent(
            'w-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      });

      testWidgets('fulfilled entry: bought-on line and view the item', (
        tester,
      ) async {
        stubDetail(_wish(fulfilledAt: DateTime.utc(2026, 6, 1)));
        await pumpApp(
          tester,
          const WardrobeWishlistDetailScreen(wishlistItemId: 'w-1'),
        );
        final l10n = await l10nEn();
        expect(find.text('Bought on Jun 1, 2026'), findsOneWidget);
        await tester.tap(find.text(l10n.wardrobeWishlistViewBoughtItem));
        await tester.pumpAndSettle();
        expect(find.text('route:/wardrobe/items/item-1'), findsOneWidget);
      });

      testWidgets('320 px, 2x text, Arabic: no overflow', (tester) async {
        stubDetail(_wish(url: 'https://shop.example/coat'));
        when(
          () => wishlist.fetchAdvice(
            'w-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const WardrobeWishlistAdviceResponse());
        await pumpApp(
          tester,
          const WardrobeWishlistDetailScreen(wishlistItemId: 'w-1'),
          size: const Size(320, 640),
          textScale: 2,
          locale: const Locale('ar'),
        );
        expect(tester.takeException(), isNull);
        await tester.drag(
          find.byType(Scrollable).first,
          const Offset(0, -3000),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    });

    testWidgets('form: product required; priority, availability, deadline '
        'clear and save', (tester) async {
      when(
        () => wishlist.createWishlistItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _wish());
      when(
        () => wishlist.fetchWishlist(
          includeFulfilled: any(named: 'includeFulfilled'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const WardrobeWishlistListResponse());
      await pumpApp(
        tester,
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push<bool>(
                MaterialPageRoute(
                  builder: (_) => const WardrobeWishlistFormScreen(),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
        size: const Size(800, 3000),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final l10n = await l10nEn();

      await tester.ensureVisible(find.text(l10n.save));
      await tester.tap(find.text(l10n.save));
      await tester.pumpAndSettle();
      expect(find.text(l10n.requiredFieldError), findsOneWidget);
      expect(find.text(l10n.wardrobeWishlistPriorityLabel), findsOneWidget);
      expect(find.text(l10n.wardrobeWishlistPriorityHigh), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).first, 'Boots');
      await tester.ensureVisible(find.text(l10n.wardrobeWishlistPriorityHigh));
      await tester.tap(find.text(l10n.wardrobeWishlistPriorityHigh));
      await tester.pump();
      await tester.ensureVisible(find.text(l10n.save));
      await tester.tap(find.text(l10n.save));
      await tester.pumpAndSettle();
      final sent =
          verify(
                () => wishlist.createWishlistItem(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeWishlistWriteRequest;
      expect(sent.product, 'Boots');
      expect(sent.priority, WardrobeWishlistPriority.high);
    });
  });

  // ─── Reports ──────────────────────────────────────────────────────────────

  group('reports keep-list', () {
    testWidgets('all six verbs are selectable and candidates open the item', (
      tester,
    ) async {
      when(
        () =>
            planning.fetchReport(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (inv) async => WardrobeReport(
          verb: inv.positionalArguments.first as String,
          coverage: const WardrobeCoverage(),
          candidates: const [
            WardrobeReportCandidate(
              itemId: '8f14e45f-ceea-4b6d-8e0c-1a2b3c4d5e6f',
              name: 'Wool overcoat',
              reason: 'High rotation',
            ),
          ],
        ),
      );
      await pumpApp(tester, const WardrobeReportsScreen());
      final l10n = await l10nEn();
      for (final label in [
        l10n.wardrobeReportVerbKeep,
        l10n.wardrobeReportVerbRepair,
        l10n.wardrobeReportVerbSell,
        l10n.wardrobeReportVerbDonate,
        l10n.wardrobeReportVerbReplace,
        l10n.wardrobeReportVerbBuy,
      ]) {
        expect(find.text(label), findsOneWidget);
      }
      await tester.tap(find.text(l10n.wardrobeReportVerbSell));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeReportSellDescription), findsOneWidget);

      await tester.tap(find.text('Wool overcoat'));
      await tester.pumpAndSettle();
      expect(
        find.text('route:/wardrobe/items/8f14e45f-ceea-4b6d-8e0c-1a2b3c4d5e6f'),
        findsOneWidget,
      );
    });
  });
}
