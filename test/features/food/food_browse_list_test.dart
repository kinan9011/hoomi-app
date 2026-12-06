import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/food/data/food_overview_data.dart';
import 'package:hoomi_app/features/food/data/food_by_location_provider.dart';
import 'package:hoomi_app/features/food/data/food_categories_controller.dart';
import 'package:hoomi_app/features/food/data/food_controller.dart';
import 'package:hoomi_app/features/food/data/food_expiry_stats_provider.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/data/food_stats_provider.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/food_by_location_screen.dart';
import 'package:hoomi_app/features/food/ui/food_dashboard_screen.dart';
import 'package:hoomi_app/features/food/ui/food_items_list_screen.dart';
import 'package:hoomi_app/features/food/ui/widgets/food_filter_sheet.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';

import '../../helpers/screen_matrix.dart';
import 'food_browse_test_utils.dart';

class _NoPreferences implements ServerPreferencesStore {
  @override
  Future<String?> getString(String key) async => null;

  @override
  Future<void> setString(String key, String value) async {}

  @override
  Future<void> remove(String key) async {}
}

class _FakeCategoriesController extends FoodCategoriesController {
  _FakeCategoriesController()
    : super(repository: FoodRepository(Dio()), cancelToken: CancelToken());

  @override
  Future<void> load() async {
    state = state.copyWith(
      status: FoodCategoriesStatus.loaded,
      categories: const [
        FoodCategoryOut(
          id: 'cat-Milchprodukte',
          name: 'Milchprodukte',
          description: '',
          itemCount: 1,
        ),
        FoodCategoryOut(
          id: 'cat-long',
          name: 'Fleischwarenabteilung und Wurstwaren',
          description: '',
          itemCount: 1,
        ),
      ],
    );
  }
}

class _FakeLocations extends LocationsRepository {
  _FakeLocations() : super(Dio());

  @override
  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
    CancelToken? cancelToken,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) async => [
    LocationSummary(
      id: 'loc-Kühlschrank',
      name: 'Kühlschrank',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  ];
}

List<Override> _overrides(FakeFoodController controller) => [
  foodControllerProvider.overrideWith((ref) => controller),
  serverPreferencesStoreProvider.overrideWithValue(_NoPreferences()),
  foodCategoriesControllerProvider.overrideWith(
    (ref) => _FakeCategoriesController()..load(),
  ),
  locationsRepositoryProvider.overrideWithValue(_FakeLocations()),
];

Future<void> _pumpList(
  WidgetTester tester,
  FakeFoodController controller, {
  String location = '/root',
  double width = 390,
  MatrixLocale locale = kMatrixLocaleEn,
}) {
  return pumpFoodScreen(
    tester,
    screenBuilder: () => const FoodItemsListScreen(),
    overrides: _overrides(controller),
    location: location,
    width: width,
    // Tall viewport: every card is built and tappable without scrolling.
    height: 2400,
    locale: locale,
  );
}

void main() {
  group('FoodItemsListScreen', () {
    testWidgets('locationId route param applies the server filter + chip', (
      tester,
    ) async {
      final controller = FakeFoodController(
        query: const FoodItemQuery(categoryId: 'cat-x', lowStock: true),
      );
      await _pumpList(
        tester,
        controller,
        location: '/root?locationId=loc-Fridge&locationName=Fridge',
      );

      final applied = controller.appliedQueries.last;
      expect(applied.locationId, 'loc-Fridge');
      // Opened for one location: other filters are cleared.
      expect(applied.categoryId, isNull);
      expect(applied.lowStock, isNull);
      expect(
        find.descendant(
          of: find.byTooltip('Remove filter'),
          matching: find.text('Fridge'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.byTooltip('Remove filter'));
      await tester.pumpAndSettle();
      expect(controller.appliedQueries.last.locationId, isNull);
    });

    testWidgets('noLocation=true shows only items without a location', (
      tester,
    ) async {
      final controller = FakeFoodController();
      await _pumpList(tester, controller, location: '/root?noLocation=true');

      // The server filters the bucket (`locationId=none`, F11).
      expect(controller.appliedQueries.last.locationId, kFoodNoLocationId);
      expect(
        find.descendant(
          of: find.byTooltip('Remove filter'),
          matching: find.text('No Location'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.byTooltip('Remove filter'));
      await tester.pumpAndSettle();
      expect(controller.appliedQueries.last.locationId, isNull);
    });

    testWidgets('search narrows locally and asks the server (debounced)', (
      tester,
    ) async {
      final controller = FakeFoodController();
      await _pumpList(tester, controller);

      await tester.enterText(find.byType(TextField), 'bread');
      await tester.pumpAndSettle();

      expect(controller.searches.last, 'bread');
      expect(find.text('Bread'), findsOneWidget);
      expect(find.text('Vollmilch'), findsNothing);
    });

    testWidgets('closing the filter sheet disposes its busy/dismissible '
        'notifiers', (tester) async {
      await _pumpList(tester, FakeFoodController());
      final button = find.byIcon(Icons.tune_rounded);
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pumpAndSettle();

      final busy = tester
          .widget<FoodFilterSheet>(find.byType(FoodFilterSheet))
          .busy!;
      // The sheet header listens to the inverse `dismissible` notifier.
      final dismissible =
          tester
                  .widget<ValueListenableBuilder<bool>>(
                    find
                        .descendant(
                          of: find.byType(BottomSheet),
                          matching: find.byType(ValueListenableBuilder<bool>),
                        )
                        .first,
                  )
                  .valueListenable
              as ChangeNotifier;
      ChangeNotifier.debugAssertNotDisposed(busy);
      ChangeNotifier.debugAssertNotDisposed(dismissible);

      Navigator.of(tester.element(find.byType(BottomSheet))).pop();
      await tester.pumpAndSettle();

      expect(find.byType(FoodFilterSheet), findsNothing);
      expect(tester.takeException(), isNull);
      expect(
        () => ChangeNotifier.debugAssertNotDisposed(busy),
        throwsFlutterError,
      );
      expect(
        () => ChangeNotifier.debugAssertNotDisposed(dismissible),
        throwsFlutterError,
      );
    });

    testWidgets('quick filter chip applies the server filter', (tester) async {
      final controller = FakeFoodController();
      await _pumpList(tester, controller);

      final expiredChip = find.widgetWithText(HChip, 'Expired');
      await tester.ensureVisible(expiredChip);
      await tester.pumpAndSettle();
      await tester.tap(expiredChip);
      await tester.pumpAndSettle();

      expect(controller.appliedQueries.last.expired, isTrue);
      expect(controller.appliedQueries.last.expiringSoon, isNull);
    });

    testWidgets('"Expiring soon" uses the 7-day stats window', (tester) async {
      final controller = FakeFoodController(
        query: const FoodItemQuery(expired: true),
      );
      await _pumpList(tester, controller);

      final chip = find.widgetWithText(HChip, 'Expiring Soon');
      await tester.ensureVisible(chip);
      await tester.pumpAndSettle();
      await tester.tap(chip);
      await tester.pumpAndSettle();

      final query = controller.state.query;
      expect(query.expiresWithinDays, 7);
      expect(query.expiringSoon, isNull);
      expect(query.expired, isNull);
      final selected = tester.widget<HChip>(chip);
      expect(selected.selected, isTrue);
    });

    testWidgets('a failed mark-consumed shows the error snackbar', (
      tester,
    ) async {
      await _pumpList(tester, FakeFoodController(failMutations: true));

      await tester.tap(find.byTooltip('Item options').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mark Consumed').last);
      await tester.pumpAndSettle();

      expect(
        find.text('The item could not be marked as consumed. Try again.'),
        findsOneWidget,
      );
    });

    testWidgets('a successful mark-consumed removes the item', (tester) async {
      final controller = FakeFoodController();
      await _pumpList(tester, controller);
      final first = controller.state.items.first.name;

      await tester.tap(find.byTooltip('Item options').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mark Consumed').last);
      await tester.pumpAndSettle();

      expect(find.text('Item marked as consumed.'), findsOneWidget);
      expect(find.text(first), findsNothing);
    });

    testWidgets('sort sheet sorts on the server (expiry, soonest first)', (
      tester,
    ) async {
      final controller = FakeFoodController();
      await _pumpList(tester, controller, width: 1024);

      await tester.tap(find.byIcon(Icons.arrow_upward_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Expiry').last);
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      // F10: every page comes back in this order from the server.
      expect(
        controller.appliedQueries.last.sort,
        FoodItemQuery.sortByExpiryDate,
      );
      expect(controller.appliedQueries.last.order, 'asc');
    });

    for (final locale in [
      const MatrixLocale(Locale('de'), 2.0),
      kMatrixLocaleArScaled,
    ]) {
      testWidgets('filter, sort and columns sheets fit 320dp ($locale)', (
        tester,
      ) async {
        await _pumpList(
          tester,
          FakeFoodController(),
          width: 320,
          locale: locale,
        );

        Future<void> openAndCheck(Finder button) async {
          await tester.ensureVisible(button);
          await tester.tap(button);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          expectNoNarrowText(tester, reason: '$button');
          Navigator.of(tester.element(find.byType(BottomSheet))).pop();
          await tester.pumpAndSettle();
        }

        await openAndCheck(find.byIcon(Icons.tune_rounded));
        await openAndCheck(find.byIcon(Icons.arrow_upward_rounded));
        final tableToggle = find.byIcon(Icons.table_rows_outlined);
        await tester.ensureVisible(tableToggle);
        await tester.tap(tableToggle);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expectNoNarrowText(tester, reason: 'table view');
        await openAndCheck(find.byIcon(Icons.view_column_outlined));
      });
    }
  });

  group('FoodDashboardScreen', () {
    List<Override> dashboardOverrides(List<FoodItemOut> items) => [
      foodOverviewProvider.overrideWith(
        (ref) async => FoodOverview.fromItems(items),
      ),
      foodStatsProvider.overrideWith(
        (ref) async => const FoodStats(totalItems: 4, expiringSoon: 1),
      ),
      foodExpiryStatsProvider.overrideWith(
        (ref) async => const FoodExpiryStats(expiredCount: 1),
      ),
      // A filtered-to-nothing food list must not blank the dashboard.
      foodControllerProvider.overrideWith(
        (ref) => FakeFoodController(items: const [], status: FoodStatus.empty),
      ),
    ];

    testWidgets('ignores the food list filters and shows the overview', (
      tester,
    ) async {
      await pumpFoodScreen(
        tester,
        screenBuilder: () => const FoodDashboardScreen(),
        overrides: dashboardOverrides(kFoodBrowseFixtures),
        height: 2400,
      );

      expect(find.text('Your pantry is empty'), findsNothing);
      // Expired + 2-day item are in the 7-day window; the 180-day one isn't.
      expect(find.textContaining('Rindfleisch'), findsWidgets);
      // Use-soon pill (design wording).
      expect(find.text('2 days'), findsWidgets);
    });

    testWidgets('empty pantry shows the first-run state with two CTAs', (
      tester,
    ) async {
      Uri? opened;
      await pumpFoodScreen(
        onNavigated: (uri) => opened = uri,
        tester,
        screenBuilder: () => const FoodDashboardScreen(),
        overrides: dashboardOverrides(const []),
      );

      expect(find.text('Your pantry is empty'), findsOneWidget);
      await tester.tap(find.text('Scan barcode'));
      await tester.pumpAndSettle();
      expect(opened?.path, '/scan/food');
    });

    testWidgets('renders in dark mode without exceptions', (tester) async {
      await pumpFoodScreen(
        tester,
        screenBuilder: () => const FoodDashboardScreen(),
        overrides: dashboardOverrides(kFoodBrowseFixtures),
        brightness: Brightness.dark,
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('FoodByLocationScreen', () {
    final overrides = [
      foodByLocationProvider.overrideWith(
        (ref) async => const [
          LocationCount(locationId: 'l1', locationName: 'Fridge', count: 4),
          LocationCount(locationId: '', locationName: '', count: 3),
        ],
      ),
    ];

    testWidgets('opening a location passes its id and name to the list', (
      tester,
    ) async {
      Uri? opened;
      await pumpFoodScreen(
        onNavigated: (uri) => opened = uri,
        tester,
        screenBuilder: () => const FoodByLocationScreen(),
        overrides: overrides,
      );

      await tester.tap(find.text('Fridge'));
      await tester.pumpAndSettle();
      final uri = opened!;
      expect(uri.path, '/pantry/food');
      expect(uri.queryParameters, {
        'locationId': 'l1',
        'locationName': 'Fridge',
      });
    });

    testWidgets('the no-location bucket opens the list with noLocation', (
      tester,
    ) async {
      Uri? opened;
      await pumpFoodScreen(
        onNavigated: (uri) => opened = uri,
        tester,
        screenBuilder: () => const FoodByLocationScreen(),
        overrides: overrides,
      );

      await tester.tap(find.text('No Location'));
      await tester.pumpAndSettle();
      expect(opened?.queryParameters, {'noLocation': 'true'});
    });

    testWidgets('search with no match offers to clear it', (tester) async {
      await pumpFoodScreen(
        tester,
        screenBuilder: () => const FoodByLocationScreen(),
        overrides: overrides,
      );

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pumpAndSettle();
      expect(find.text('Fridge'), findsNothing);

      await tester.tap(find.text('Clear location search'));
      await tester.pumpAndSettle();
      expect(find.text('Fridge'), findsOneWidget);
    });
  });
}
