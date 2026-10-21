import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_analytics_screen.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_store_detail_screen.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_stores_screen.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_templates_screen.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_analytics_common.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_store_card.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_store_form_sheet.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/store_aisle_category_map_sheet.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockShoppingRepo extends Mock implements ShoppingRepository {}

class _MockAnalyticsRepo extends Mock implements ShoppingAnalyticsRepository {}

class _MockFoodRepo extends Mock implements FoodRepository {}

const _produce = StoreAisle(id: 'a1', name: 'Produce', position: 0);
const _dairy = StoreAisle(id: 'a2', name: 'Dairy', position: 1);

const _costco = StoreOut(
  id: 's1',
  name: 'Costco',
  address: 'Main Street 1',
  aisles: [_produce, _dairy],
);

List<StoreOut> _stores(int count) => [
  for (var i = 0; i < count; i++)
    StoreOut(id: 's$i', name: 'Store ${String.fromCharCode(0x41 + i)}'),
];

void main() {
  setUpAll(() {
    registerFallbackValue(const StoreUpdate(name: 'x'));
    registerFallbackValue(const ShoppingListQuery());
  });

  // -------------------------------------------------------------------------
  // Stores (List pattern)
  // -------------------------------------------------------------------------
  group('stores screen keep-list', () {
    late _MockShoppingRepo repo;

    setUp(() {
      repo = _MockShoppingRepo();
    });

    Future<GoRouter> pumpStores(
      WidgetTester tester,
      List<StoreOut> stores, {
      double width = 390,
      MatrixLocale locale = kMatrixLocaleEn,
    }) {
      when(
        () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => stores);
      return pumpScreenAt(
        tester,
        width: width,
        locale: locale,
        screenBuilder: () => const ShoppingStoresScreen(showAppBar: true),
        overrides: [shoppingRepositoryProvider.overrideWithValue(repo)],
      );
    }

    testWidgets('renders the title, count and one card per store', (
      tester,
    ) async {
      await pumpStores(tester, _stores(3));

      expect(find.text('Stores'), findsWidgets);
      expect(find.byType(ShoppingStoreCard), findsNWidgets(3));
      expect(tester.takeException(), isNull);
    });

    testWidgets('tapping a store opens its detail', (tester) async {
      final router = await pumpStores(tester, _stores(2));

      await tester.tap(find.byType(ShoppingStoreCard).first);
      await tester.pumpAndSettle();

      expect(
        router.routerDelegate.currentConfiguration.matches.last.matchedLocation,
        '/shopping/stores/s0',
      );
    });

    testWidgets('Add store (empty state) opens the create sheet', (
      tester,
    ) async {
      await pumpStores(tester, const []);

      expect(find.text('No stores saved'), findsOneWidget);
      await tester.tap(find.text('Add store'));
      await tester.pumpAndSettle();

      expect(find.byType(ShoppingStoreFormSheet), findsOneWidget);
      expect(find.text('New Store'), findsOneWidget);
    });

    testWidgets('desktop: Add store opens the create form as a dialog', (
      tester,
    ) async {
      await pumpStores(tester, const [], width: 1280);

      await tester.tap(find.text('Add store').first);
      await tester.pumpAndSettle();

      expect(find.byType(ShoppingStoreFormSheet), findsOneWidget);
      expect(find.byType(BottomSheet), findsNothing);
      final sheet = tester.getRect(
        find
            .descendant(
              of: find.byType(GlassFooterSheet),
              matching: find.byType(ClipRRect),
            )
            .first,
      );
      final screen = tester.getRect(find.byType(MaterialApp));
      expect(sheet.center.dx, closeTo(screen.center.dx, 1));
      expect(sheet.center.dy, closeTo(screen.center.dy, 1));

      // An untouched form closes on a barrier tap.
      await tester.tapAt(const Offset(8, 8));
      await tester.pumpAndSettle();
      expect(find.byType(ShoppingStoreFormSheet), findsNothing);
    });

    testWidgets('Add store stays reachable once stores exist', (tester) async {
      await pumpStores(tester, _stores(2));

      expect(find.text('Add store'), findsOneWidget);
      await tester.tap(find.text('Add store'));
      await tester.pumpAndSettle();

      expect(find.byType(ShoppingStoreFormSheet), findsOneWidget);
    });

    testWidgets('sort menu appears with several stores and reorders them', (
      tester,
    ) async {
      await pumpStores(tester, [
        StoreOut(id: 'a', name: 'A', updatedAt: DateTime.utc(2026, 1, 1)),
        StoreOut(id: 'b', name: 'B', updatedAt: DateTime.utc(2026, 5, 1)),
      ]);

      List<String> names() => tester
          .widgetList<ShoppingStoreCard>(find.byType(ShoppingStoreCard))
          .map((c) => c.store.name)
          .toList();
      expect(names(), ['A', 'B']);

      await tester.tap(find.byTooltip('Sort stores'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Recently updated'));
      await tester.pumpAndSettle();

      expect(names(), ['B', 'A']);
    });

    testWidgets('no sort menu for a single store', (tester) async {
      await pumpStores(tester, _stores(1));
      expect(find.byTooltip('Sort stores'), findsNothing);
    });

    testWidgets('meets the 44 px tap-target and label guidelines', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await pumpStores(tester, _stores(2));
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('renders at 320 px and in Arabic at 200% without overflow', (
      tester,
    ) async {
      await pumpStores(tester, _stores(3), width: 320);
      expect(tester.takeException(), isNull);
      await pumpStores(
        tester,
        _stores(3),
        width: 1024,
        locale: kMatrixLocaleArScaled,
      );
      expect(tester.takeException(), isNull);
    });
  });

  // -------------------------------------------------------------------------
  // Store detail (Detail pattern)
  // -------------------------------------------------------------------------
  group('store detail keep-list', () {
    late _MockShoppingRepo repo;
    late _MockFoodRepo food;

    setUp(() {
      repo = _MockShoppingRepo();
      food = _MockFoodRepo();
      when(
        () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_costco]);
      when(
        () => repo.fetchStore('s1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _costco);
      when(
        () => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const [
          ShoppingListOut(
            id: 'l1',
            name: 'Weekly shop',
            status: ShoppingListStatus.active,
            storeId: 's1',
            itemCount: 4,
            checkedCount: 1,
          ),
        ],
      );
      when(() => food.fetchCategories()).thenAnswer(
        (_) async => const [
          FoodCategoryOut(
            id: 'c1',
            name: 'Fruit',
            description: '',
            itemCount: 0,
          ),
        ],
      );
    });

    Future<GoRouter> pumpDetail(
      WidgetTester tester, {
      double width = 390,
      MatrixLocale locale = kMatrixLocaleEn,
    }) {
      return pumpScreenAt(
        tester,
        width: width,
        height: 1400,
        locale: locale,
        screenBuilder: () =>
            const ShoppingStoreDetailScreen(storeId: 's1', showAppBar: true),
        overrides: [
          shoppingRepositoryProvider.overrideWithValue(repo),
          foodRepositoryProvider.overrideWithValue(food),
        ],
      );
    }

    testWidgets('shows name, aisles, lists and the mapping panel', (
      tester,
    ) async {
      await pumpDetail(tester);

      expect(find.text('Costco'), findsWidgets);
      expect(find.text('Main Street 1'), findsOneWidget);
      expect(find.text('Produce'), findsOneWidget);
      expect(find.text('Dairy'), findsOneWidget);
      expect(find.text('Lists for this store'), findsOneWidget);
      expect(find.text('Weekly shop'), findsOneWidget);
      expect(find.text('Category ↔ Aisle mapping'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Edit store opens the prefilled form sheet', (tester) async {
      await pumpDetail(tester);

      await tester.tap(find.text('Edit store'));
      await tester.pumpAndSettle();

      expect(find.byType(ShoppingStoreFormSheet), findsOneWidget);
      expect(find.text('Edit Store'), findsOneWidget);
      expect(find.text('Costco'), findsWidgets);
    });

    testWidgets('Delete store confirms, deletes and leaves the screen', (
      tester,
    ) async {
      when(
        () => repo.deleteStore('s1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      final router = await pumpDetail(tester);

      await tester.tap(find.text('Delete store'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Delete "Costco"?'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Delete'),
        ),
      );
      await tester.pumpAndSettle();

      verify(
        () => repo.deleteStore('s1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(
        router.routerDelegate.currentConfiguration.matches.last.matchedLocation,
        '/shopping/stores',
      );
    });

    testWidgets('Delete store can be cancelled', (tester) async {
      await pumpDetail(tester);

      await tester.tap(find.text('Delete store'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      verifyNever(
        () => repo.deleteStore(any(), cancelToken: any(named: 'cancelToken')),
      );
      expect(find.text('Costco'), findsWidgets);
    });

    testWidgets('deleting an aisle asks first, then saves without it', (
      tester,
    ) async {
      StoreUpdate? sent;
      when(
        () => repo.updateStore(
          's1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        sent = inv.positionalArguments[1] as StoreUpdate;
        return _costco.copyWith(aisles: sent!.aisles);
      });
      await pumpDetail(tester);

      await tester.tap(find.byTooltip('Delete').first);
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Delete'),
        ),
      );
      await tester.pumpAndSettle();

      expect(sent!.aisles.map((a) => a.name), ['Dairy']);
      expect(find.text('Produce'), findsNothing);
    });

    testWidgets('aisles stay drag-reorderable and add-aisle stays reachable', (
      tester,
    ) async {
      await pumpDetail(tester);

      expect(find.byType(ReorderableListView), findsOneWidget);
      expect(find.byTooltip('Add aisle'), findsOneWidget);
    });

    testWidgets('tapping a list for this store opens it', (tester) async {
      final router = await pumpDetail(tester);

      await tester.tap(find.text('Weekly shop'));
      await tester.pumpAndSettle();

      expect(
        router.routerDelegate.currentConfiguration.matches.last.matchedLocation,
        '/shopping/l1',
      );
    });

    testWidgets('mapping Edit opens the category-to-aisle sheet', (
      tester,
    ) async {
      await pumpDetail(tester);

      await tester.ensureVisible(find.text('Category ↔ Aisle mapping'));
      // The mapping "Edit" is the only control labelled exactly "Edit".
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();

      expect(find.byType(StoreAisleCategoryMapSheet), findsOneWidget);
      // One chip per aisle.
      expect(find.text('Fruit'), findsNWidgets(2));
      expect(find.text('Save mapping'), findsOneWidget);
    });

    testWidgets('meets the 44 px tap-target and label guidelines', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await pumpDetail(tester);
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('the edit sheet renders in Arabic at 200% without overflow', (
      tester,
    ) async {
      await pumpDetail(tester, locale: kMatrixLocaleArScaled);
      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester.pumpAndSettle();

      expect(find.byType(ShoppingStoreFormSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders at 320 px and wide RTL at 200% without overflow', (
      tester,
    ) async {
      await pumpDetail(tester, width: 320);
      expect(tester.takeException(), isNull);
      await pumpDetail(tester, width: 1024, locale: kMatrixLocaleArScaled);
      expect(tester.takeException(), isNull);
    });
  });

  // -------------------------------------------------------------------------
  // Analytics (Charts pattern)
  // -------------------------------------------------------------------------
  group('analytics keep-list', () {
    late _MockAnalyticsRepo repo;

    setUp(() {
      repo = _MockAnalyticsRepo();
      when(
        () => repo.fetchSpending(
          period: any(named: 'period'),
          months: any(named: 'months'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const SpendingOverview(
          totals: [SpendingPeriod(period: '2026-01', total: 1200)],
          byStore: [StoreSpending(storeId: 's1', storeName: 'M', total: 1200)],
          topItems: [TopItem(name: 'Milk', total: 400, count: 8)],
        ),
      );
      when(
        () => repo.fetchFrequency(
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const FrequencyResult(
          items: [FrequencyItem(name: 'Bread', purchaseCount: 4)],
        ),
      );
      when(
        () => repo.fetchSeasonal(
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const SeasonalResult(
          suggestions: [
            SeasonalItem(name: 'Pumpkin', lastBought: null, yearsBought: 2),
          ],
        ),
      );
    });

    Future<void> pumpAnalytics(
      WidgetTester tester, {
      double width = 390,
      MatrixLocale locale = kMatrixLocaleEn,
    }) => pumpScreenAt(
      tester,
      width: width,
      height: 1400,
      locale: locale,
      screenBuilder: () => const ShoppingAnalyticsScreen(showAppBar: true),
      overrides: [shoppingAnalyticsRepositoryProvider.overrideWithValue(repo)],
    );

    testWidgets('keeps the three sections and the period choices', (
      tester,
    ) async {
      await pumpAnalytics(tester);

      expect(find.text('Shopping Analytics'), findsOneWidget);
      expect(find.text('Spending'), findsOneWidget);
      expect(find.text('Purchase frequency'), findsOneWidget);
      expect(find.text('Seasonal suggestions'), findsOneWidget);
      expect(find.text('Week'), findsOneWidget);
      expect(find.text('Month'), findsOneWidget);
      expect(find.text('Year'), findsOneWidget);
      expect(find.text('Milk'), findsWidgets);
      expect(find.text('Pumpkin'), findsOneWidget);
    });

    testWidgets('Year requests yearly totals', (tester) async {
      await pumpAnalytics(tester);

      await tester.tap(find.text('Year'));
      await tester.pumpAndSettle();

      verify(
        () => repo.fetchSpending(
          period: 'year',
          months: any(named: 'months'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('Refresh all reloads every section', (tester) async {
      await pumpAnalytics(tester);
      clearInteractions(repo);

      await tester.tap(find.byTooltip('Refresh all'));
      await tester.pumpAndSettle();

      verify(
        () => repo.fetchSpending(
          period: any(named: 'period'),
          months: any(named: 'months'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verify(
        () => repo.fetchFrequency(
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verify(
        () => repo.fetchSeasonal(
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('a failed section offers retry and recovers', (tester) async {
      var calls = 0;
      when(
        () => repo.fetchSeasonal(
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        calls++;
        if (calls == 1) throw const _Boom();
        return const SeasonalResult(
          suggestions: [
            SeasonalItem(name: 'Pumpkin', lastBought: null, yearsBought: 2),
          ],
        );
      });
      await pumpAnalytics(tester);

      expect(
        find.text(
          'This section could not be loaded. Check the connection and try again.',
        ),
        findsOneWidget,
      );
      await tester.ensureVisible(find.text('Retry'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('Pumpkin'), findsOneWidget);
    });

    testWidgets('meets the 44 px tap-target and label guidelines', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await pumpAnalytics(tester);
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('renders at 320 px and wide RTL at 200% without overflow', (
      tester,
    ) async {
      await pumpAnalytics(tester, width: 320);
      expect(tester.takeException(), isNull);
      await pumpAnalytics(tester, width: 1024, locale: kMatrixLocaleArScaled);
      expect(tester.takeException(), isNull);
    });
  });

  // -------------------------------------------------------------------------
  // Templates (List pattern)
  // -------------------------------------------------------------------------
  test('analytics segments are >= 3:1 on every card and >= 50 deg from '
      'the highlight', () {
    double contrast(Color a, Color b) {
      final l1 = a.computeLuminance(), l2 = b.computeLuminance();
      final hi = l1 > l2 ? l1 : l2, lo = l1 > l2 ? l2 : l1;
      return (hi + 0.05) / (lo + 0.05);
    }

    final cards = <String, Color>{
      for (final tint in HoomiGlassTint.values)
        for (final b in Brightness.values)
          '${tint.name}/${b.name}': HoomiGlass.resolve(
            AppearanceState(glassTint: tint),
            b,
          ).glassBase,
      // Light cards sit on a white-ish page; the worst case is pure white.
      'white': Colors.white,
    };
    final colors = [
      for (var i = 0; i < 10; i++) shoppingAnalyticsSegmentColor(i),
    ];
    expect(colors.toSet(), hasLength(10));
    expect(colors.first, shoppingAnalyticsHighlight());

    final highlightHue = HoomiColors.hueOf(colors.first);
    for (var i = 1; i < colors.length; i++) {
      for (final card in cards.entries) {
        expect(
          contrast(colors[i], card.value),
          greaterThanOrEqualTo(3.0),
          reason: 'segment $i on ${card.key}',
        );
      }
      final d = (HoomiColors.hueOf(colors[i]) - highlightHue).abs() % 360;
      expect(d > 180 ? 360 - d : d, greaterThanOrEqualTo(50), reason: 'seg $i');
    }
  });

  group('templates keep-list', () {
    late _MockShoppingRepo repo;
    late ShoppingListsController controller;

    const template = ShoppingListOut(
      id: 't1',
      name: 'Weekly base',
      description: 'Staples',
      status: ShoppingListStatus.active,
      isTemplate: true,
      itemCount: 5,
    );

    setUp(() {
      repo = _MockShoppingRepo();
      controller = ShoppingListsController(
        repository: repo,
        cancelToken: CancelToken(),
      );
    });

    Future<GoRouter> pumpTemplates(
      WidgetTester tester, {
      double width = 390,
      MatrixLocale locale = kMatrixLocaleEn,
    }) => pumpScreenAt(
      tester,
      width: width,
      locale: locale,
      screenBuilder: () => const ShoppingTemplatesScreen(showAppBar: true),
      overrides: [
        shoppingListsControllerProvider.overrideWith((ref) => controller),
      ],
    );

    testWidgets('shows name, description, item count and both actions', (
      tester,
    ) async {
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.loaded,
        items: const [template],
      );
      await pumpTemplates(tester);

      expect(find.text('List Templates'), findsWidgets);
      expect(find.text('Weekly base'), findsOneWidget);
      expect(find.text('Staples'), findsOneWidget);
      expect(find.text('5 items'), findsWidgets);
      expect(find.text('Use template'), findsOneWidget);
      expect(find.byTooltip('More template actions'), findsOneWidget);
    });

    testWidgets('empty state sends the user to the lists screen', (
      tester,
    ) async {
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.empty,
      );
      final router = await pumpTemplates(tester);

      await tester.tap(find.text('Go to shopping lists'));
      await tester.pumpAndSettle();

      expect(
        router.routerDelegate.currentConfiguration.matches.last.matchedLocation,
        '/shopping',
      );
    });

    testWidgets('Use template shows a spinner while the list is created', (
      tester,
    ) async {
      final pending = Completer<ShoppingListOut>();
      when(
        () => repo.createFromTemplate(
          't1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => pending.future);
      when(
        () => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [template]);
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.loaded,
        items: const [template],
      );
      await pumpTemplates(tester);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      final buttonHeight = tester.getSize(find.byType(HButton)).height;

      await tester.tap(find.text('Use template'));
      await tester.pump();

      expect(find.text('Creating list…'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      // The button keeps its size while working.
      expect(tester.getSize(find.byType(HButton)).height, buttonHeight);
      // HButton.loading contract: not dimmed while creating, and a second
      // tap is ignored (no duplicate list).
      final opacity = tester.widget<Opacity>(
        find
            .descendant(
              of: find.byType(HButton),
              matching: find.byType(Opacity),
            )
            .first,
      );
      expect(opacity.opacity, 1);
      await tester.tap(find.text('Creating list…'), warnIfMissed: false);
      await tester.pump();
      verify(
        () => repo.createFromTemplate(
          't1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      pending.complete(
        const ShoppingListOut(
          id: 'new-list',
          name: 'Weekly base',
          status: ShoppingListStatus.active,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('delete can be cancelled and keeps the template', (
      tester,
    ) async {
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.loaded,
        items: const [template],
      );
      await pumpTemplates(tester);

      await tester.tap(find.byTooltip('More template actions'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete template'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Keep template'));
      await tester.pumpAndSettle();

      verifyNever(
        () => repo.deleteList(any(), cancelToken: any(named: 'cancelToken')),
      );
      expect(find.text('Weekly base'), findsOneWidget);
    });

    testWidgets('meets the 44 px tap-target and label guidelines', (
      tester,
    ) async {
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.loaded,
        items: const [template],
      );
      final handle = tester.ensureSemantics();
      await pumpTemplates(tester);
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('renders at 320 px and wide RTL at 200% without overflow', (
      tester,
    ) async {
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.loaded,
        items: const [template],
      );
      await pumpTemplates(tester, width: 320);
      expect(tester.takeException(), isNull);
      await pumpTemplates(tester, width: 1024, locale: kMatrixLocaleArScaled);
      expect(tester.takeException(), isNull);
    });
  });
}

class _Boom implements Exception {
  const _Boom();
}
