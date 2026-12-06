// D4 shortcut audit (Wave 12): the one-tap links the old dashboard sections
// had, now in the wide Home widget bodies. Each test taps the link and checks
// the pushed route. The subscriptions block (whose old widget only opened
// the module) is covered in `home_screen_test.dart`.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_upcoming_provider.dart';
import 'package:hoomi_app/features/dashboard/home/home_widget_registry.dart';
import 'package:hoomi_app/features/dashboard/home/today_attention_provider.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/recipes/data/recipe_list_controller.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/shopping/data/shopping_list_preview_provider.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_picker_providers.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_dashboard_summary_provider.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../core/widgets/glass/glass_test_app.dart';
import '../../helpers/screen_matrix.dart' show kHoomiTapTargetGuideline;
import '../recipes/meal_plan_fakes.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

/// Target pages: each shows where it is.
const _targets = [
  '/wardrobe/today',
  '/wardrobe/lending',
  '/wardrobe/items/:id',
  '/3d-printing/create',
  '/3d-printing/:id',
  '/maintenance/:id',
  '/items/:id',
  '/subscription-tracker/:id',
  '/recipes/:id',
  '/pantry/food/:id',
  '/shopping/:id',
];

/// Pumps [module]'s wide Home body (4×2 block body: 320 × 134) as the
/// router's `/` page.
Future<void> _pumpWide(
  WidgetTester tester,
  HoomiModule module,
  List<Override> overrides, {
  double textScale = 1,
}) async {
  final spec = homeWidgetRegistry(_l10n)[module.id]!;
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: Center(
            child: SizedBox(
              width: 320,
              height: 134,
              child: Builder(
                builder: (context) => spec.body(context, HomeBlockSize.wide),
              ),
            ),
          ),
        ),
      ),
      for (final path in _targets)
        GoRoute(
          path: path,
          builder: (context, state) =>
              Scaffold(body: Text('at:${state.uri.path}')),
        ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(
        theme: glassTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

/// Taps the shortcut labelled [label] and expects [route] on screen.
Future<void> _tapExpect(WidgetTester tester, String label, String route) async {
  await tester.ensureVisible(find.text(label));
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
  expect(find.text('at:$route'), findsOneWidget);
}

class _Dashboard extends DashboardController {
  _Dashboard(List<MaintenanceAlert> alerts)
    : super(
        repository: DashboardRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = state.copyWith(
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(
        alerts,
      ),
    );
  }

  @override
  Future<void> load() async {}
}

class _Spools extends PrintingSpoolsController {
  _Spools(List<SpoolOut> spools, {List<SpoolOut> low = const []})
    : super(repository: PrintingRepository(Dio()), cancelToken: CancelToken()) {
    state = PrintingSpoolsState(
      status: PrintingSpoolsStatus.loaded,
      allSpools: spools,
      filteredSpools: spools,
      searchQuery: '',
      isRefreshing: false,
      lowStockSpools: low,
    );
  }

  @override
  Future<void> load() async {}
}

SpoolOut _spool(String id, String name, {bool archived = false}) => SpoolOut(
  id: id,
  archived: archived,
  filament: FilamentOut(id: 'f-$id', name: name, material: 'PLA'),
);

enum _Summary { data, loading, error }

const _blazer = WardrobeItem(
  id: 'w1',
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
);

List<Override> _wardrobe({
  WardrobeCostPerWearRow? top,
  List<WardrobeItem> items = const [],
  _Summary summary = _Summary.data,
}) => [
  wardrobePickableItemsProvider.overrideWith((ref) async => items),
  wardrobeDashboardSummaryProvider.overrideWith(
    (ref) => switch (summary) {
      _Summary.data => Future.value(
        WardrobeDashboardSummary(
          todayWornCount: 0,
          dueLendings: const [],
          topCostPerWear: [?top],
        ),
      ),
      _Summary.loading => Completer<WardrobeDashboardSummary>().future,
      _Summary.error => Future<WardrobeDashboardSummary>.error(
        StateError('offline'),
      ),
    },
  ),
];

void main() {
  group('wardrobe', () {
    const top = WardrobeCostPerWearRow(
      profileId: 'p',
      itemId: 'w7',
      name: 'Rain jacket',
    );

    testWidgets("today's outfit opens Today", (tester) async {
      await _pumpWide(tester, HoomiModule.wardrobe, _wardrobe(top: top));
      await _tapExpect(
        tester,
        _l10n.wardrobeHomeTodaysOutfit,
        Routes.wardrobeToday_,
      );
    });

    testWidgets('lending opens Lending', (tester) async {
      await _pumpWide(tester, HoomiModule.wardrobe, _wardrobe(top: top));
      await _tapExpect(
        tester,
        _l10n.wardrobeLendingAction,
        Routes.wardrobeLending_,
      );
    });

    testWidgets('the top cost-per-wear item opens its page', (tester) async {
      await _pumpWide(tester, HoomiModule.wardrobe, _wardrobe(top: top));
      await _tapExpect(
        tester,
        'Rain jacket',
        Routes.wardrobeItemDetail_(id: 'w7'),
      );
    });

    testWidgets('links meet the tap-target and label guidelines', (
      tester,
    ) async {
      await _pumpWide(tester, HoomiModule.wardrobe, _wardrobe(top: top));
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });

    testWidgets('the links row fits the block at 2x text', (tester) async {
      await _pumpWide(
        tester,
        HoomiModule.wardrobe,
        _wardrobe(top: top),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(find.text(_l10n.wardrobeHomeTodaysOutfit), findsOneWidget);
    });

    testWidgets('no item link while the summary loads', (tester) async {
      await _pumpWide(
        tester,
        HoomiModule.wardrobe,
        _wardrobe(items: const [_blazer], summary: _Summary.loading),
      );
      expect(find.text(_l10n.wardrobeLendingAction), findsOneWidget);
      expect(find.text('Navy blazer'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a failed summary falls back to the first item', (
      tester,
    ) async {
      await _pumpWide(
        tester,
        HoomiModule.wardrobe,
        _wardrobe(items: const [_blazer], summary: _Summary.error),
      );
      expect(tester.takeException(), isNull);
      await _tapExpect(
        tester,
        'Navy blazer',
        Routes.wardrobeItemDetail_(id: 'w1'),
      );
    });

    testWidgets('no wear history yet falls back to the first item', (
      tester,
    ) async {
      await _pumpWide(
        tester,
        HoomiModule.wardrobe,
        _wardrobe(items: const [_blazer]),
      );
      expect(find.text('Navy blazer'), findsOneWidget);
    });

    testWidgets('no item link until the summary has one', (tester) async {
      await _pumpWide(tester, HoomiModule.wardrobe, _wardrobe());
      expect(find.text(_l10n.wardrobeLendingAction), findsOneWidget);
      expect(find.text('Rain jacket'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });

  group('printing', () {
    List<Override> spools() => [
      printingSpoolsControllerProvider.overrideWith(
        (ref) => _Spools(
          [
            _spool('s1', 'Galaxy Black'),
            _spool('s2', 'Old White', archived: true),
            _spool('s3', 'Signal Red'),
          ],
          low: [_spool('s3', 'Signal Red')],
        ),
      ),
    ];

    testWidgets('add spool opens the create page', (tester) async {
      await _pumpWide(tester, HoomiModule.printing, spools());
      await _tapExpect(
        tester,
        _l10n.printingAddSpoolTooltip,
        Routes.printingCreate_,
      );
    });

    testWidgets('a spool opens its page, low spools first', (tester) async {
      await _pumpWide(tester, HoomiModule.printing, spools());
      // Low (s3) before the other active one (s1); archived never shown.
      final red = tester.getTopLeft(find.text('Signal Red')).dx;
      final black = tester.getTopLeft(find.text('Galaxy Black')).dx;
      expect(red, lessThan(black));
      expect(find.text('Old White'), findsNothing);
      await _tapExpect(
        tester,
        'Signal Red',
        Routes.printingSpoolDetail_(id: 's3'),
      );
    });
  });

  group('maintenance', () {
    final alert = MaintenanceAlert(
      id: 'm1',
      itemId: 'i1',
      itemName: 'Boiler',
      name: 'Annual service',
      scheduledDate: DateTime.now().add(const Duration(days: 2)),
    );
    List<Override> alerts() => [
      dashboardControllerProvider.overrideWith((ref) => _Dashboard([alert])),
    ];

    testWidgets("the alert's item opens item detail", (tester) async {
      await _pumpWide(tester, HoomiModule.maintenance, alerts());
      await _tapExpect(tester, 'Boiler', Routes.itemsDetail_(id: 'i1'));
    });

    testWidgets('the alert opens its maintenance task', (tester) async {
      await _pumpWide(tester, HoomiModule.maintenance, alerts());
      await _tapExpect(
        tester,
        'Annual service',
        Routes.maintenanceDetail_(id: 'm1'),
      );
    });
  });

  group('calendar (old Upcoming strip)', () {
    final now = DateTime.now();
    final events = [
      UpcomingEvent(
        date: now,
        title: 'Netflix',
        icon: Icons.subscriptions_rounded,
        route: Routes.subscriptionTrackerDetail_(id: 'sub1'),
      ),
      UpcomingEvent(
        date: now.add(const Duration(days: 1)),
        title: 'Lasagne',
        icon: Icons.restaurant_rounded,
        route: Routes.recipesDetail_(id: 'r1'),
      ),
    ];
    List<Override> upcoming() => [
      dashboardUpcomingProvider.overrideWith((ref) async => events),
    ];

    testWidgets('each event opens its own route', (tester) async {
      await _pumpWide(tester, HoomiModule.calendar, upcoming());
      // The first event is also the figure's caption; its link is the
      // button.
      await tester.tap(
        find.descendant(
          of: find.byType(SingleChildScrollView),
          matching: find.text('Netflix'),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('at:${Routes.subscriptionTrackerDetail_(id: 'sub1')}'),
        findsOneWidget,
      );
    });

    testWidgets('a later event opens its route', (tester) async {
      await _pumpWide(tester, HoomiModule.calendar, upcoming());
      await _tapExpect(tester, 'Lasagne', Routes.recipesDetail_(id: 'r1'));
    });
  });

  // Final verification: the old pantry section's cards (expiring food,
  // active shopping list, active recipes) opened their rows in one tap.
  group('pantry', () {
    testWidgets('an expiring food opens its page', (tester) async {
      final milk = FoodItemOut(
        id: 'f1',
        name: 'Milk',
        description: '',
        unit: PantryUnit.piece,
        expiryDate: DateTime.now().add(const Duration(days: 1)),
        lowStockThreshold: 0,
        barcode: '',
        notes: '',
        icon: '',
        imageURL: '',
      );
      await _pumpWide(tester, HoomiModule.food, [
        attentionFoodProvider.overrideWith(
          (ref) async => (total: 1, items: [milk]),
        ),
      ]);
      await _tapExpect(
        tester,
        'Milk · ${_l10n.homeFoodTomorrow}',
        Routes.pantryFoodDetail_(id: 'f1'),
      );
    });

    testWidgets('the active shopping list opens', (tester) async {
      await _pumpWide(tester, HoomiModule.shopping, [
        shoppingListsControllerProvider.overrideWith(
          (ref) => FakeShoppingListsController([
            shoppingList(id: 'l1', name: 'Weekly shop'),
          ]),
        ),
        shoppingListPreviewProvider.overrideWith((ref, id) async => const []),
      ]);
      await _tapExpect(
        tester,
        'Weekly shop',
        Routes.shoppingListDetail_(id: 'l1'),
      );
    });

    testWidgets('a recipe opens its page', (tester) async {
      await _pumpWide(tester, HoomiModule.recipes, [
        recipePickerControllerProvider.overrideWith(
          (ref) => FakeRecipeListController(const [
            RecipeOutSummary(id: 'r1', name: 'Pancakes'),
          ]),
        ),
      ]);
      await _tapExpect(tester, 'Pancakes', Routes.recipesDetail_(id: 'r1'));
    });
  });

  testWidgets('small bodies stay figure-only', (tester) async {
    final spec = homeWidgetRegistry(_l10n)[HoomiModule.wardrobe.id]!;
    await tester.pumpWidget(
      ProviderScope(
        overrides: _wardrobe(),
        child: MaterialApp(
          theme: glassTheme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 140,
                height: 134,
                child: Builder(
                  builder: (context) => spec.body(context, HomeBlockSize.small),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text(_l10n.wardrobeLendingAction), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
