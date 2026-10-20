// Behaviour tests for the food create/edit/detail/batches/categories/audit
// journeys: validation, whole-number quantities, unsaved-changes guard,
// double-submit, delete flows and the per-item audit filter.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/food/data/food_detail_controller.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/food_audit_screen.dart';
import 'package:hoomi_app/features/food/ui/food_batches_screen.dart';
import 'package:hoomi_app/features/food/ui/food_categories_screen.dart';
import 'package:hoomi_app/features/food/ui/food_item_create_screen.dart';
import 'package:hoomi_app/features/food/ui/food_item_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import 'food_edit_fixtures.dart';

/// Pumps [screen] pushed on top of a home route, so pops have somewhere to
/// go. Returns the router.
Future<GoRouter> _pushScreen(
  WidgetTester tester,
  Widget screen, {
  required List<Override> overrides,
  Locale locale = const Locale('en'),
  Size size = const Size(390, 844),
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        builder: (context, state) => const Scaffold(body: Text('home')),
      ),
      GoRoute(path: '/screen', builder: (context, state) => screen),
      GoRoute(
        path: '/:rest(.*)',
        builder: (context, state) => const Scaffold(body: Text('elsewhere')),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: brightness,
        ),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pump();
  router.push('/screen');
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
  return router;
}

/// Drops focus (stops the cursor-blink timer) and lets scroll and route
/// animations finish, so taps land on settled widgets.
Future<void> _settle(WidgetTester tester) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
}

Finder _field(String label) =>
    find.ancestor(of: find.text(label), matching: find.byType(TextFormField));

void main() {
  group('create', () {
    testWidgets('accepts a fractional first-batch quantity (F3)', (
      tester,
    ) async {
      final foodController = StubFoodController();
      await _pushScreen(
        tester,
        const FoodItemCreateScreen(),
        overrides: foodEditOverrides(foodController: foodController),
        locale: const Locale('de'),
      );

      await tester.enterText(_field('Name'), 'Joghurt');
      // Open the collapsed first-batch section.
      await _settle(tester);
      await tester.ensureVisible(find.text('Erste Charge (optional)'));
      await _settle(tester);
      await tester.tap(find.text('Erste Charge (optional)'));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.enterText(_field('Menge'), '2,5');
      await tester.enterText(_field('Preis'), '1,5');
      await tester.tap(
        find.widgetWithText(FilledButton, 'Lebensmittel hinzufügen'),
      );
      await tester.pump(const Duration(milliseconds: 400));

      expect(foodController.created, hasLength(1));
      final batch = foodController.created.single.firstBatch;
      expect(batch.quantity, 2.5);
      expect(batch.price, 1.5);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('an invalid quantity in the collapsed batch section is '
        'revealed instead of silently dropping the batch', (tester) async {
      final foodController = StubFoodController();
      await _pushScreen(
        tester,
        const FoodItemCreateScreen(),
        overrides: foodEditOverrides(foodController: foodController),
      );

      await tester.enterText(_field('Name'), 'Yoghurt');
      await _settle(tester);
      await tester.ensureVisible(find.text('First Batch (optional)'));
      await _settle(tester);
      await tester.tap(find.text('First Batch (optional)'));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.enterText(_field('Quantity'), '0');
      // Collapse again: the field must still validate.
      await _settle(tester);
      await tester.tap(find.text('First Batch (optional)'));
      await _settle(tester);
      expect(find.text('Quantity', skipOffstage: true), findsNothing);

      await tester.tap(find.widgetWithText(FilledButton, 'Add Food Item'));
      await tester.pump(const Duration(milliseconds: 600));

      expect(foodController.created, isEmpty);
      expect(find.text('Quantity'), findsOneWidget);
    });

    testWidgets('Back with unsaved changes asks before discarding', (
      tester,
    ) async {
      await _pushScreen(
        tester,
        const FoodItemCreateScreen(),
        overrides: foodEditOverrides(),
      );

      await tester.enterText(_field('Name'), 'Half-typed');
      await tester.pump();
      await tester.tap(find.byType(BackButton));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Discard changes?'), findsOneWidget);
      await tester.tap(find.text('Keep editing'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Half-typed'), findsOneWidget);

      await tester.tap(find.byType(BackButton));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Discard'));
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('Back on an untouched form leaves without asking', (
      tester,
    ) async {
      await _pushScreen(
        tester,
        const FoodItemCreateScreen(),
        overrides: foodEditOverrides(),
      );

      await tester.tap(find.byType(BackButton));
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('Discard changes?'), findsNothing);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('a double tap on save creates the item once', (tester) async {
      final foodController = StubFoodController();
      await _pushScreen(
        tester,
        const FoodItemCreateScreen(),
        overrides: foodEditOverrides(foodController: foodController),
      );

      await tester.enterText(_field('Name'), 'Rice');
      final save = find.widgetWithText(FilledButton, 'Add Food Item');
      await tester.tap(save);
      await tester.tap(save, warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 600));

      expect(foodController.created, hasLength(1));
    });
  });

  group('product facts (FB3)', () {
    const scanned = FoodBarcodeResult(
      barcode: '3017620422003',
      name: 'Nutella',
      description: 'Hazelnut spread',
      brand: 'Ferrero',
      quantity: '400 g',
      imageURL: '',
      allergens: ['milk', 'nuts'],
      nutriScore: 'e',
      novaGroup: 4,
      nutrimentsPer100g: FoodNutriments(energyKcal: 539, fat: 30.9),
    );

    Future<void> scan(WidgetTester tester, GoRouter router) async {
      await tester.tap(find.byTooltip('Scan barcode'));
      await tester.pumpAndSettle();
      router.pop(scanned.barcode);
      await tester.pumpAndSettle();
    }

    testWidgets('a scan prefills brand and package size and creates the '
        'item with its facts, leaving stock quantity alone', (tester) async {
      final repository = FakeFoodRepository()..barcodeResult = scanned;
      final foodController = StubFoodController();
      final router = await _pushScreen(
        tester,
        const FoodItemCreateScreen(),
        overrides: foodEditOverrides(
          repository: repository,
          foodController: foodController,
        ),
      );

      await scan(tester, router);
      expect(repository.lookedUpBarcode, scanned.barcode);
      expect(find.text('Ferrero'), findsOneWidget);
      expect(find.text('400 g'), findsOneWidget);

      await tester.enterText(_field('Brand'), 'Ferrero Italia');
      await tester.tap(find.widgetWithText(FilledButton, 'Add Food Item'));
      await tester.pump(const Duration(milliseconds: 600));

      final created = foodController.created.single;
      expect(created.name, 'Nutella');
      expect(created.brand, 'Ferrero Italia');
      expect(created.packageSize, '400 g');
      expect(created.allergens, ['milk', 'nuts']);
      expect(created.nutriScore, 'e');
      expect(created.nutrimentsPer100g, scanned.nutrimentsPer100g);
      expect(created.firstBatch.quantity, isNot(400));
    });

    testWidgets('an edit leaves untouched facts out of the PUT', (
      tester,
    ) async {
      final controller = StubFoodDetailController(
        FoodDetailState.initial('item-1').copyWith(
          status: FoodDetailStatus.loaded,
          detail: foodFixtureItem.copyWith(
            brand: 'Andechser',
            packageSize: '500 g',
            nutriScore: 'a',
          ),
        ),
      );
      await _pushScreen(
        tester,
        const FoodItemCreateScreen(itemId: 'item-1'),
        overrides: foodEditOverrides(detailController: controller),
      );

      expect(find.text('Andechser'), findsOneWidget);
      await tester.enterText(_field('Package size'), '');
      await tester.tap(find.text('Save Changes'));
      await tester.pump(const Duration(milliseconds: 600));

      final update = controller.updated!;
      expect(update.brand, isNull);
      expect(update.packageSize, '');
      expect(update.allergens, isNull);
      expect(update.nutriScore, isNull);
      expect(update.nutrimentsPer100g, isNull);
    });

    testWidgets('a scan while editing replaces the stored facts', (
      tester,
    ) async {
      final repository = FakeFoodRepository()..barcodeResult = scanned;
      final controller = StubFoodDetailController(
        FoodDetailState.initial(
          'item-1',
        ).copyWith(status: FoodDetailStatus.loaded, detail: foodFixtureItem),
      );
      final router = await _pushScreen(
        tester,
        const FoodItemCreateScreen(itemId: 'item-1'),
        overrides: foodEditOverrides(
          repository: repository,
          detailController: controller,
        ),
      );

      await scan(tester, router);
      await tester.tap(find.text('Save Changes'));
      await tester.pump(const Duration(milliseconds: 600));

      final update = controller.updated!;
      expect(update.brand, 'Ferrero');
      expect(update.packageSize, '400 g');
      expect(update.allergens, ['milk', 'nuts']);
      expect(update.nutriScore, 'e');
      expect(update.nutrimentsPer100g, scanned.nutrimentsPer100g);
    });
  });

  group('edit', () {
    testWidgets('waits for the item instead of showing an empty form', (
      tester,
    ) async {
      await _pushScreen(
        tester,
        const FoodItemCreateScreen(itemId: 'item-1'),
        overrides: foodEditOverrides(
          detailState: const FoodDetailState.initial(
            'item-1',
          ).copyWith(status: FoodDetailStatus.loading),
        ),
      );

      expect(find.text('Loading item...'), findsWidgets);
      expect(find.byType(TextFormField), findsNothing);
    });

    testWidgets('shows a retry when the item fails to load', (tester) async {
      await _pushScreen(
        tester,
        const FoodItemCreateScreen(itemId: 'item-1'),
        overrides: foodEditOverrides(
          detailState: const FoodDetailState.initial(
            'item-1',
          ).copyWith(status: FoodDetailStatus.failure),
        ),
      );

      expect(find.text('Could not load item.'), findsOneWidget);
      expect(find.byType(TextFormField), findsNothing);
      expect(find.byType(BackButton), findsOneWidget);
    });

    testWidgets('prefills every field and PUTs the full item', (tester) async {
      final controller = StubFoodDetailController(
        FoodDetailState.initial(
          'item-1',
        ).copyWith(status: FoodDetailStatus.loaded, detail: foodFixtureItem),
      );
      await _pushScreen(
        tester,
        const FoodItemCreateScreen(itemId: 'item-1'),
        overrides: foodEditOverrides(detailController: controller),
      );

      expect(find.text(foodFixtureItem.name), findsOneWidget);
      expect(find.text(foodFixtureItem.barcode), findsOneWidget);
      // No first-batch section when editing.
      expect(find.text('First Batch (optional)'), findsNothing);

      await tester.enterText(_field('Low stock threshold'), '7');
      await tester.tap(find.text('Save Changes'));
      await tester.pump(const Duration(milliseconds: 600));

      final update = controller.updated!;
      expect(update.name, foodFixtureItem.name);
      expect(update.categoryId, 'cat-1');
      expect(update.locationId, 'loc-1');
      expect(update.lowStockThreshold, 7);
      expect(update.icon, foodFixtureItem.icon);
      expect(find.text('home'), findsOneWidget);
    });
  });

  group('detail', () {
    testWidgets('deleting the item leaves the screen without crashing', (
      tester,
    ) async {
      final controller = StubFoodDetailController(
        FoodDetailState.initial(
          'item-1',
        ).copyWith(status: FoodDetailStatus.loaded, detail: foodFixtureItem),
      );
      await _pushScreen(
        tester,
        const FoodItemDetailScreen(itemId: 'item-1', showAppBar: true),
        overrides: foodEditOverrides(detailController: controller),
      );
      await _settle(tester);

      await tester.tap(find.byTooltip('More'));
      await _settle(tester);
      await tester.tap(find.text('Delete item'));
      await _settle(tester);
      await tester.tap(find.widgetWithText(HButton, 'Delete'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 800));

      expect(tester.takeException(), isNull);
      expect(controller.deleted, isTrue);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('offers the full batches screen', (tester) async {
      await _pushScreen(
        tester,
        const FoodItemDetailScreen(itemId: 'item-1', showAppBar: true),
        overrides: foodEditOverrides(),
      );

      final manage = find.text('Manage batches');
      await tester.scrollUntilVisible(
        manage,
        300,
        scrollable: find
            .descendant(
              of: find.byType(CustomScrollView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await _settle(tester);
      await tester.tap(manage);
      await _settle(tester);

      // The catch-all test route stands in for the batches screen.
      expect(find.text('elsewhere'), findsOneWidget);
    });
  });

  group('batches', () {
    testWidgets('deleting a batch confirms and reports the result', (
      tester,
    ) async {
      await _pushScreen(
        tester,
        const FoodBatchesScreen(itemId: 'item-1'),
        overrides: foodEditOverrides(),
      );
      await _settle(tester);

      await tester.tap(find.byTooltip('Actions').first);
      await _settle(tester);
      await tester.tap(find.text('Delete').last);
      await _settle(tester);
      expect(find.text('Delete batch?'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pump();
      await _settle(tester);

      expect(find.text('Batch deleted'), findsOneWidget);
    });
  });

  group('categories', () {
    testWidgets('deleting a category in use says how many items lose it', (
      tester,
    ) async {
      await _pushScreen(
        tester,
        const FoodCategoriesScreen(),
        overrides: foodEditOverrides(),
      );

      // Sorted by name: the in-use "Milchprodukte…" category is last.
      await tester.tap(find.byTooltip('Actions').last);
      await _settle(tester);
      await tester.tap(find.text('Delete category').last);
      await _settle(tester);

      expect(
        find.textContaining(
          '3 items use this category and will become uncategorized.',
        ),
        findsOneWidget,
      );
    });
  });

  group('category form', () {
    testWidgets('a duplicate name is rejected in the form', (tester) async {
      await _pushScreen(
        tester,
        const FoodCategoriesScreen(),
        overrides: foodEditOverrides(),
      );
      await _settle(tester);

      await tester.tap(find.byTooltip('Add category'));
      await _settle(tester);
      await tester.enterText(find.byType(TextFormField).first, 'grains');
      await tester.tap(find.text('Save'));
      await _settle(tester);

      expect(
        find.text('A category with this name already exists.'),
        findsOneWidget,
      );
    });
  });

  group('audit', () {
    testWidgets('item history only lists that item', (tester) async {
      await _pushScreen(
        tester,
        const FoodAuditScreen(itemId: 'item-2', showAppBar: true),
        overrides: foodEditOverrides(),
      );

      expect(find.text('Weizenmehl Type 405'), findsWidgets);
      expect(
        find.text('Bio-Vollmilchjoghurt mit Erdbeerstückchen'),
        findsNothing,
      );
    });

    testWidgets('global history lists every item', (tester) async {
      await _pushScreen(
        tester,
        const FoodAuditScreen(showAppBar: true),
        overrides: foodEditOverrides(),
      );

      expect(
        find.text('Bio-Vollmilchjoghurt mit Erdbeerstückchen'),
        findsWidgets,
      );
      expect(find.text('Weizenmehl Type 405'), findsWidgets);
    });
  });

  testWidgets('detail renders in dark mode without overflow', (tester) async {
    await _pushScreen(
      tester,
      const FoodItemDetailScreen(itemId: 'item-1', showAppBar: true),
      overrides: foodEditOverrides(),
      brightness: Brightness.dark,
      locale: const Locale('ar'),
      size: const Size(320, 700),
    );
    await expectCleanWhileScrolling(tester, reason: 'dark ar 320');
  });

  testWidgets('FoodItemBatchCreate keeps whole quantities as int', (
    tester,
  ) async {
    // Guard for the batch-create contract the form now relies on.
    const batch = FoodItemBatchCreate(
      quantity: 3,
      batchNumber: '',
      lotNumber: '',
      manufacturer: '',
      notes: '',
    );
    expect(batch.quantity, isA<int>());
  });
}
