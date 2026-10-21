// Wave 08 / Task 8.2 (slice 8.2a): glass food detail + create form.
// The "keep-list" groups pin one expectation per action the old screens had
// (DESIGN_HANDOFF.md:1332-1358 food detail, :1386-1402 create/edit); they
// were written before the rewrite and must keep passing.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_form_sheet.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/food/data/food_detail_controller.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/food_item_create_screen.dart';
import 'package:hoomi_app/features/food/ui/food_item_detail_screen.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import 'food_edit_fixtures.dart';
import '../../helpers/glass_scroll.dart';

String _location(GoRouter router) =>
    router.routerDelegate.currentConfiguration.last.matchedLocation;

/// Never called: the notifications feed only loads when signed in.
class _NoNotifications extends Fake implements NotificationsRepository {}

/// Never called while payments are off.
class _NoPayments extends Fake implements PaymentRepository {}

/// Pushes [screen] over a home route (so pops have somewhere to go), with
/// the ≥ 900 px top bar kept off the network.
Future<GoRouter> _push(
  WidgetTester tester,
  Widget screen, {
  required List<Override> overrides,
  double width = 390,
  double height = 844,
}) async {
  tester.view.physicalSize = Size(width, height);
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
      overrides: [
        notificationsRepositoryProvider.overrideWithValue(_NoNotifications()),
        subscriptionStatusNotifierProvider.overrideWith(
          (ref) => SubscriptionStatusNotifier(_NoPayments())..load(),
        ),
        ...overrides,
      ],
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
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

Future<GoRouter> _pumpDetail(
  WidgetTester tester, {
  FoodItemOut? item,
  StubFoodDetailController? controller,
  Set<String> usable = const {'shopping'},
  List<Override> extra = const [],
  double width = 390,
}) {
  final detail = item ?? foodFixtureItem;
  return _push(
    tester,
    FoodItemDetailScreen(itemId: detail.id, showAppBar: true),
    overrides: [
      ...foodEditOverrides(
        item: detail,
        detailController: controller,
        usableModules: usable,
      ),
      ...extra,
    ],
    width: width,
  );
}

Future<GoRouter> _pumpCreate(
  WidgetTester tester, {
  String? itemId,
  double width = 390,
  double height = 844,
}) => _push(
  tester,
  FoodItemCreateScreen(itemId: itemId),
  overrides: foodEditOverrides(),
  width: width,
  height: height,
);

Finder _semantics(String label) => find.byWidgetPredicate(
  (w) => w is Semantics && w.properties.label == label,
  skipOffstage: false,
);

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilCentered(
    finder,
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}

/// Consumes like the server: the stock goes down, so "used up" can show.
class _ConsumingDetail extends StubFoodDetailController {
  _ConsumingDetail(FoodItemOut item)
    : super(
        FoodDetailState.initial(
          item.id,
        ).copyWith(status: FoodDetailStatus.loaded, detail: item),
      );

  @override
  Future<bool> consumeItem(ConsumeRequest request) async {
    consumed = request;
    final item = state.detail!;
    state = state.copyWith(
      detail: item.copyWith(quantity: item.quantity - request.quantity),
      consumeStatus: FoodMutationStatus.success,
    );
    return true;
  }
}

class _FakeRecipes extends RecipesRepository {
  _FakeRecipes(this.recipes) : super(Dio());

  final List<RecipeOut> recipes;
  RecipeQuery? query;

  @override
  Future<List<RecipeOutSummary>> fetchRecipes(
    RecipeQuery query, {
    CancelToken? cancelToken,
  }) async {
    this.query = query;
    return [for (final r in recipes) RecipeOutSummary(id: r.id, name: r.name)];
  }

  @override
  Future<RecipeOut> fetchRecipe(String id, {CancelToken? cancelToken}) async =>
      recipes.firstWhere((r) => r.id == id);
}

/// Fails the detail of [failing]; the others still load.
class _FlakyRecipes extends _FakeRecipes {
  _FlakyRecipes(super.recipes, this.failing);

  final String failing;

  @override
  Future<RecipeOut> fetchRecipe(String id, {CancelToken? cancelToken}) async {
    if (id == failing) throw Exception('offline');
    return super.fetchRecipe(id);
  }
}

RecipeOut _recipe(String id, String name, {String? foodId, int missing = 0}) =>
    RecipeOut(
      id: id,
      name: name,
      description: '',
      servings: 2,
      prepTime: 10,
      cookTime: 15,
      instructions: '',
      imagePath: '',
      sourceType: 'manual',
      ingredientCount: 1,
      ingredients: [
        RecipeIngredientOut(
          id: 'ing-$id',
          name: 'Yoghurt',
          quantity: 1,
          unit: 'piece',
          optional: false,
          foodItem: foodId == null
              ? null
              : FoodItemSummary(
                  id: foodId,
                  name: 'Yoghurt',
                  quantity: 1,
                  unit: 'piece',
                ),
          availabilityStatus: 'available',
          availableQuantity: 1,
          requiredQuantity: 1,
          linkType: foodId == null ? 'none' : 'food',
        ),
      ],
      readiness: RecipeReadiness(
        status: RecipeReadinessStatus.ready,
        coveragePercent: 100,
        missingCount: missing,
        requiredCount: 1,
        availableCount: 1,
        unlinkedCount: 0,
      ),
      totalStepTime: 0,
      isFavorite: false,
    );

class _Lists extends ShoppingListsController {
  _Lists() : super(repository: _Shopping(), cancelToken: CancelToken()) {
    state = const ShoppingListsState(
      query: ShoppingListQuery(),
      items: [
        ShoppingListOut(
          id: 'list-1',
          name: 'Weekly shop',
          status: ShoppingListStatus.active,
        ),
      ],
      status: ShoppingListsStatus.loaded,
      isRefreshing: false,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _AddedItem extends Fake implements ShoppingItemOut {}

class _Shopping extends ShoppingRepository {
  _Shopping() : super(Dio());

  final added = <(String, ShoppingItemCreate)>[];

  @override
  Future<ShoppingItemOut> addItem(
    String listId,
    ShoppingItemCreate request, {
    CancelToken? cancelToken,
  }) async {
    added.add((listId, request));
    return _AddedItem();
  }
}

void main() {
  group('keep-list: food detail', () {
    testWidgets('Edit opens the edit form', (tester) async {
      final router = await _pumpDetail(tester);
      await tester.tap(find.byTooltip('Edit item'));
      await tester.pumpAndSettle();
      expect(_location(router), '/pantry/food/item-1/edit');
    });

    testWidgets('View history opens the item audit log', (tester) async {
      final router = await _pumpDetail(tester);
      await tester.tap(find.byTooltip('More'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('View history'));
      await tester.pumpAndSettle();
      expect(_location(router), '/pantry/food/item-1/audit');
    });

    testWidgets('Delete item asks first, then deletes', (tester) async {
      final controller = StubFoodDetailController(
        FoodDetailState.initial(
          'item-1',
        ).copyWith(status: FoodDetailStatus.loaded, detail: foodFixtureItem),
      );
      await _pumpDetail(tester, controller: controller);
      await tester.tap(find.byTooltip('More'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete item'));
      await tester.pumpAndSettle();
      expect(find.text('Delete food item'), findsOneWidget);
      expect(controller.deleted, isFalse);
      await tester.tap(find.text('Delete').last);
      await tester.pump(const Duration(milliseconds: 600));
      expect(controller.deleted, isTrue);
    });

    testWidgets('Consume stepper consumes the typed quantity', (tester) async {
      final controller = StubFoodDetailController(
        FoodDetailState.initial(
          'item-1',
        ).copyWith(status: FoodDetailStatus.loaded, detail: foodFixtureItem),
      );
      await _pumpDetail(tester, controller: controller);
      final consume = find.text('Consume');
      await _scrollTo(tester, consume);
      await tester.tap(consume);
      await tester.pump();
      expect(controller.consumed?.quantity, 1);
    });

    testWidgets('Add stock opens the batch form', (tester) async {
      await _pumpDetail(tester);
      final add = find.text('Add stock');
      await _scrollTo(tester, add);
      await tester.tap(add);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(PantryBatchFormSheet), findsOneWidget);
    });

    testWidgets('Add batch opens the batch form', (tester) async {
      await _pumpDetail(tester);
      final add = find.text('Add batch');
      await _scrollTo(tester, add);
      await tester.tap(add);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(PantryBatchFormSheet), findsOneWidget);
    });

    testWidgets('Manage batches opens the batches screen', (tester) async {
      final router = await _pumpDetail(tester);
      final manage = find.text('Manage batches');
      await _scrollTo(tester, manage);
      await tester.tap(manage);
      await tester.pumpAndSettle();
      expect(_location(router), '/pantry/food/item-1/batches');
    });

    testWidgets('batch rows keep Edit and Delete', (tester) async {
      await _pumpDetail(tester);
      await _scrollTo(tester, find.text('Edit').first);
      await tester.tap(find.text('Edit').first);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(PantryBatchFormSheet), findsOneWidget);
    });

    testWidgets('batch Delete asks first', (tester) async {
      await _pumpDetail(tester);
      await _scrollTo(tester, find.text('Delete').first);
      await tester.tap(find.text('Delete').first);
      await tester.pumpAndSettle();
      expect(find.text('Delete batch?'), findsOneWidget);
    });

    testWidgets('safety warnings keep Re-check', (tester) async {
      await _pumpDetail(tester);
      await _scrollTo(tester, find.byTooltip('Re-check warnings'));
      expect(
        find.text('Rückruf: Listerien in Joghurtprodukten'),
        findsOneWidget,
      );
    });

    testWidgets('low stock with shopping offers Add to list', (tester) async {
      await _pumpDetail(tester);
      final add = find.text('Add to list');
      await _scrollTo(tester, add);
      expect(add, findsOneWidget);
    });

    testWidgets('pull to refresh stays', (tester) async {
      await _pumpDetail(tester);
      expect(find.byType(RefreshIndicator), findsOneWidget);
    });
  });

  group('keep-list: food create / edit', () {
    testWidgets('create keeps every field and action', (tester) async {
      await _pumpCreate(tester);
      expect(_semantics('Select food icon'), findsOneWidget);
      expect(find.byTooltip('Scan barcode'), findsOneWidget);
      for (final label in [
        'Name',
        'Brand',
        'Package size',
        'Description',
        'Unit',
        'Low stock threshold',
        'Notes',
        'First Batch (optional)',
      ]) {
        expect(find.text(label, skipOffstage: false), findsWidgets);
      }
      expect(_semantics('Select category'), findsOneWidget);
      expect(_semantics('Select location'), findsOneWidget);
      expect(find.text('Cancel', skipOffstage: false), findsOneWidget);
      expect(find.text('Add Food Item', skipOffstage: false), findsWidgets);
    });

    testWidgets('edit saves with Save Changes and has no first batch', (
      tester,
    ) async {
      await _pumpCreate(tester, itemId: 'item-1');
      expect(find.text('Save Changes', skipOffstage: false), findsOneWidget);
      expect(find.text('First Batch (optional)'), findsNothing);
    });
  });

  group('food detail redesign', () {
    testWidgets('expired food shows danger banner with Throw away', (
      tester,
    ) async {
      final item = foodFixtureItem.copyWith(
        expiryDate: DateTime.now().subtract(const Duration(days: 2)),
      );
      final controller = _ConsumingDetail(item);
      await _pumpDetail(tester, item: item, controller: controller);

      expect(find.text('This has expired'), findsOneWidget);
      expect(find.text('Check it before eating'), findsOneWidget);
      final banner = find.ancestor(
        of: find.text('This has expired'),
        matching: find.byType(HBanner),
      );
      final throwAway = find.descendant(
        of: banner,
        matching: find.widgetWithText(HButton, 'Throw away'),
      );
      expect(throwAway, findsOneWidget);
      expect(
        tester.widget<HBanner>(banner).tone,
        HTone.danger,
        reason: 'expired = danger tone',
      );

      await tester.tap(throwAway);
      await tester.pumpAndSettle();
      expect(find.text("Throw away what's left?"), findsOneWidget);
      expect(controller.consumed, isNull, reason: 'asks first');
      await tester.tap(find.widgetWithText(HButton, 'Throw away').last);
      await tester.pumpAndSettle();

      expect(controller.consumed?.quantity, item.quantity);
      expect(find.text('${item.name} thrown away'), findsOneWidget);
      expect(
        find.widgetWithText(SnackBarAction, 'Add to shopping'),
        findsOneWidget,
      );
    });

    testWidgets('food expiring in 2 days shows a warn banner without '
        'Throw away', (tester) async {
      final item = foodFixtureItem.copyWith(
        expiryDate: DateTime.now().add(const Duration(days: 2)),
      );
      await _pumpDetail(tester, item: item);
      final banner = find.ancestor(
        of: find.text('Use it in 2 days'),
        matching: find.byType(HBanner),
      );
      expect(banner, findsOneWidget);
      expect(tester.widget<HBanner>(banner).tone, HTone.warn);
      expect(tester.widget<HBanner>(banner).actionLabel, isNull);
    });

    testWidgets('fresh food shows no expiry banner', (tester) async {
      await _pumpDetail(
        tester,
        item: foodFixtureItem.copyWith(
          expiryDate: DateTime.now().add(const Duration(days: 20)),
        ),
      );
      expect(find.byType(HBanner), findsNothing);
      // Best before uses the design wording.
      await _scrollTo(tester, find.text('Best before'));
      expect(find.text('In 3 weeks'), findsOneWidget);
    });

    testWidgets('Buy more adds to shopping and toasts', (tester) async {
      final shopping = _Shopping();
      await _pumpDetail(
        tester,
        extra: [
          shoppingRepositoryProvider.overrideWithValue(shopping),
          shoppingListsControllerProvider.overrideWith((ref) => _Lists()),
        ],
      );

      await tester.tap(find.text('Buy more'));
      await tester.pumpAndSettle();
      final sheet = find.byType(AddToShoppingListSheet);
      expect(sheet, findsOneWidget);
      await tester.tap(
        find.descendant(of: sheet, matching: find.text('Add to list')),
      );
      await tester.pumpAndSettle();

      expect(shopping.added, hasLength(1));
      expect(shopping.added.single.$1, 'list-1');
      expect(shopping.added.single.$2.foodItemId, 'item-1');
      expect(find.text('Added to shopping list'), findsOneWidget);
    });

    testWidgets('Buy more is hidden without the shopping module', (
      tester,
    ) async {
      await _pumpDetail(tester, usable: const {});
      expect(find.text('Buy more'), findsNothing);
      expect(find.text('Used it'), findsOneWidget);
      expect(find.text('Move'), findsOneWidget);
    });

    testWidgets('Used it consumes one; used up offers Add to shopping', (
      tester,
    ) async {
      final item = foodFixtureItem.copyWith(quantity: 1);
      final controller = _ConsumingDetail(item);
      await _pumpDetail(
        tester,
        item: item,
        controller: controller,
        extra: [
          shoppingRepositoryProvider.overrideWithValue(_Shopping()),
          shoppingListsControllerProvider.overrideWith((ref) => _Lists()),
        ],
      );

      await tester.tap(find.text('Used it'));
      await tester.pumpAndSettle();

      expect(controller.consumed?.quantity, 1);
      expect(find.text('${item.name} used up'), findsOneWidget);
      await tester.tap(find.widgetWithText(SnackBarAction, 'Add to shopping'));
      await tester.pumpAndSettle();
      expect(find.byType(AddToShoppingListSheet), findsOneWidget);
    });

    testWidgets('Move picks a location and saves the full item', (
      tester,
    ) async {
      final controller = _ConsumingDetail(foodFixtureItem);
      await _pumpDetail(tester, controller: controller);

      await tester.tap(find.text('Move'));
      await tester.pumpAndSettle();
      // The only other choice in the fake repository: no location.
      await tester.tap(find.text('No location').last);
      await tester.pumpAndSettle();

      final update = controller.updated!;
      expect(update.locationId, isNull);
      expect(update.name, foodFixtureItem.name);
      expect(update.categoryId, 'cat-1');
      expect(update.lowStockThreshold, foodFixtureItem.lowStockThreshold);
      expect(update.brand, isNull, reason: 'facts are kept by the server');
    });

    testWidgets('packs list shows batches', (tester) async {
      await _pumpDetail(tester);
      await _scrollTo(tester, find.text('Packs'));
      final packs = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == 'FoodBatchRow',
        skipOffstage: false,
      );
      expect(packs, findsNWidgets(foodFixtureBatches.length));
      expect(
        find.text('CHARGE-2027-SEHR-LANGE-NUMMER', skipOffstage: false),
        findsOneWidget,
      );
      expect(find.text('Manage batches'), findsOneWidget);
    });

    testWidgets('packs show an Add batch card when there are none', (
      tester,
    ) async {
      await _pumpDetail(
        tester,
        item: foodFixtureItem.copyWith(batches: const [], quantity: 0),
      );
      await _scrollTo(tester, find.text('No batches recorded yet.'));
      expect(find.text('Manage batches'), findsNothing);
      expect(find.widgetWithText(HButton, 'Add batch'), findsOneWidget);
      // Nothing left: no Used it / Throw away.
      expect(find.text('Used it'), findsNothing);
      expect(find.text('Throw away'), findsNothing);
    });

    testWidgets('Cook it hidden when no recipe uses the food', (tester) async {
      final recipes = _FakeRecipes([_recipe('r-1', 'Fruit salad')]);
      await _pumpDetail(
        tester,
        usable: const {'shopping', 'recipes'},
        extra: [recipesRepositoryProvider.overrideWithValue(recipes)],
      );
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -6000));
      await tester.pumpAndSettle();

      expect(recipes.query?.q, foodFixtureItem.name);
      expect(find.text('Cook it'), findsNothing);
      expect(find.text('Fruit salad'), findsNothing);
    });

    testWidgets('Cook it lists recipes that use the food', (tester) async {
      final recipes = _FakeRecipes([
        _recipe('r-1', 'Fruit salad'),
        _recipe('r-2', 'Yoghurt bowl', foodId: 'item-1', missing: 2),
      ]);
      final router = await _pumpDetail(
        tester,
        usable: const {'shopping', 'recipes'},
        extra: [recipesRepositoryProvider.overrideWithValue(recipes)],
      );
      await _scrollTo(tester, find.text('Yoghurt bowl'));

      expect(find.text('Cook it'), findsOneWidget);
      expect(find.text('Fruit salad'), findsNothing);
      expect(find.text('25 min · 2 missing'), findsOneWidget);
      await tester.tap(find.text('Yoghurt bowl'));
      await tester.pumpAndSettle();
      expect(_location(router), '/recipes/r-2');
    });

    testWidgets('one failing recipe does not hide the other matches', (
      tester,
    ) async {
      final recipes = _FlakyRecipes([
        _recipe('r-1', 'Fruit salad', foodId: 'item-1'),
        _recipe('r-2', 'Yoghurt bowl', foodId: 'item-1'),
      ], 'r-1');
      await _pumpDetail(
        tester,
        usable: const {'shopping', 'recipes'},
        extra: [recipesRepositoryProvider.overrideWithValue(recipes)],
      );
      await _scrollTo(tester, find.text('Yoghurt bowl'));
      expect(find.text('Cook it'), findsOneWidget);
      expect(find.text('Fruit salad'), findsNothing);
    });

    testWidgets('Cook it is not fetched when recipes are off', (tester) async {
      final recipes = _FakeRecipes([
        _recipe('r-2', 'Yoghurt bowl', foodId: 'item-1'),
      ]);
      await _pumpDetail(
        tester,
        extra: [recipesRepositoryProvider.overrideWithValue(recipes)],
      );
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -6000));
      await tester.pumpAndSettle();
      expect(recipes.query, isNull);
      expect(find.text('Cook it'), findsNothing);
    });

    testWidgets('hero shows name, place and amount; details facts', (
      tester,
    ) async {
      await _pumpDetail(tester);
      expect(find.byType(HeroTitle), findsOneWidget);
      expect(find.byType(HActions), findsWidgets);
      expect(
        find.textContaining('Kühlschrank in der Hauptküche · 4'),
        findsOneWidget,
      );
      await _scrollTo(tester, find.text('Running low at'));
      for (final label in ['Best before', 'Kept in', 'Bought', 'Category']) {
        expect(find.text(label), findsOneWidget);
      }
    });

    testWidgets('detail fits 320 to 1440 without overflow', (tester) async {
      for (final width in [320.0, 600.0, 1024.0, 1440.0]) {
        await _pumpDetail(tester, width: width);
        await expectCleanWhileScrolling(tester, reason: 'detail $width');
      }
    });
  });

  group('food form redesign', () {
    testWidgets('desktop form bar keeps 44 px Close and Save', (tester) async {
      await _pumpCreate(tester, width: 1024, height: 800);
      final close = tester.getSize(find.byTooltip('Close'));
      expect(close.width, greaterThanOrEqualTo(44));
      expect(close.height, greaterThanOrEqualTo(44));
      final save = tester.getSize(find.widgetWithText(HButton, 'Save'));
      expect(save.width, greaterThanOrEqualTo(44));
      expect(save.height, greaterThanOrEqualTo(44));
      expect(tester.takeException(), isNull);
    });

    testWidgets('phone form bar keeps 44 px Close and Save', (tester) async {
      await _pumpCreate(tester);
      expect(
        tester.getSize(find.byTooltip('Close')).height,
        greaterThanOrEqualTo(44),
      );
      expect(
        tester.getSize(find.byTooltip('Save')).height,
        greaterThanOrEqualTo(44),
      );
    });
  });
}
