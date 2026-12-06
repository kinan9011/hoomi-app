import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_list_detail_screen.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_lists_screen.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_trip_screen.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_list_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

ShoppingListOut _list(
  String id,
  String name, {
  ShoppingListStatus status = ShoppingListStatus.active,
  int itemCount = 4,
  int checkedCount = 1,
  int budget = 0,
}) => ShoppingListOut(
  id: id,
  name: name,
  status: status,
  itemCount: itemCount,
  checkedCount: checkedCount,
  budget: budget,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

const _store = StoreOut(
  id: 'store-1',
  name: 'Market',
  aisles: [StoreAisle(id: 'aisle-1', name: 'Produce', position: 1)],
);

FoodItemOut _food(String id, String name, {DateTime? expiry}) => FoodItemOut(
  id: id,
  name: name,
  description: '',
  unit: PantryUnit.piece,
  expiryDate: expiry,
  lowStockThreshold: 1,
  barcode: '',
  notes: '',
  icon: '',
  imageURL: '',
);

ShoppingItemOut _item(
  String id,
  String name, {
  bool checked = false,
  String category = 'food',
}) => ShoppingItemOut(
  id: id,
  name: name,
  quantity: 1,
  unit: PantryUnit.piece.toJson(),
  checked: checked,
  category: category,
);

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
    registerFallbackValue(
      const ShoppingItemCreate(name: '', quantity: 1, unit: ''),
    );
    registerFallbackValue(const ShoppingItemUpdate());
    registerFallbackValue(const CompleteListRequest());
  });

  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    when(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const [_store]);
    when(
      () => repo.fetchStore('store-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _store);
  });

  // ─── Home ──────────────────────────────────────────────────────────────────

  Future<GoRouterProbe> pumpHome(
    WidgetTester tester, {
    List<ShoppingListOut> lists = const [],
    double width = 390,
    Set<String> usable = const {},
    List<FrequencyItem> frequent = const [],
    List<FoodItemOut> runningOut = const [],
  }) async {
    final controller = ShoppingListsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: lists,
    );
    final router = await pumpScreenAt(
      tester,
      screenBuilder: () => const ShoppingListsScreen(showAppBar: false),
      overrides: [
        shoppingListsControllerProvider.overrideWith((ref) => controller),
        usableModulesProvider.overrideWithValue(usable),
        frequencyProvider.overrideWith(
          (ref, limit) async => FrequencyResult(items: frequent),
        ),
        shoppingRunningOutProvider.overrideWith((ref) async => runningOut),
      ],
      width: width,
    );
    return GoRouterProbe(router);
  }

  group('keep-list: shopping home', () {
    testWidgets('Stores, Templates and Analytics stay reachable', (
      tester,
    ) async {
      for (final (label, path) in [
        ('Stores', '/shopping/stores'),
        ('List Templates', '/shopping/templates'),
        ('Shopping Analytics', '/shopping/analytics'),
      ]) {
        final probe = await pumpHome(
          tester,
          lists: [_list('l1', 'Costco Run')],
        );
        await openDestination(tester, label);
        expect(probe.path, path, reason: label);
      }
    });

    testWidgets('search filters lists', (tester) async {
      await pumpHome(
        tester,
        lists: [_list('l1', 'Costco Run'), _list('l2', 'Hardware')],
      );
      await tester.enterText(find.byType(TextField), 'cost');
      await tester.pumpAndSettle();
      expect(find.text('Costco Run'), findsOneWidget);
      expect(find.text('Hardware'), findsNothing);
    });

    testWidgets('Completed and Archived tabs show those lists', (tester) async {
      await pumpHome(
        tester,
        lists: [
          _list('l1', 'Active one'),
          _list('l2', 'Done one', status: ShoppingListStatus.completed),
          _list('l3', 'Old one', status: ShoppingListStatus.archived),
        ],
      );
      expect(find.text('Active one'), findsOneWidget);
      await tester.tap(find.text('Completed'));
      await tester.pumpAndSettle();
      expect(find.text('Done one'), findsOneWidget);
      await tester.ensureVisible(find.text('Archived'));
      await tester.tap(find.text('Archived'));
      await tester.pumpAndSettle();
      expect(find.text('Old one'), findsOneWidget);
    });

    testWidgets('card menu offers Archive and Delete list', (tester) async {
      await pumpHome(tester, lists: [_list('l1', 'Costco Run')]);
      await tester.tap(find.byTooltip('More actions').last);
      await tester.pumpAndSettle();
      expect(find.text('Archive'), findsOneWidget);
      expect(find.text('Delete list'), findsOneWidget);
    });

    testWidgets('tapping a card opens the list', (tester) async {
      final probe = await pumpHome(tester, lists: [_list('l1', 'Costco Run')]);
      await tester.tap(find.text('Costco Run'));
      await tester.pumpAndSettle();
      expect(probe.path, '/shopping/l1');
    });

    testWidgets('New List opens the create sheet', (tester) async {
      await pumpHome(tester, lists: [_list('l1', 'Costco Run')]);
      await tester.tap(find.text('New List'));
      await tester.pumpAndSettle();
      expect(find.text('New shopping list'), findsOneWidget);
    });

    testWidgets('empty Active tab offers Create list', (tester) async {
      await pumpHome(tester);
      expect(find.text('Create list'), findsOneWidget);
    });
  });

  // ─── List detail ───────────────────────────────────────────────────────────

  void stubDetail(List<ShoppingItemOut> items, {ShoppingListOut? list}) {
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async =>
          list ??
          _list(
            'list-1',
            'Weekend groceries',
            itemCount: items.length,
            checkedCount: items.where((i) => i.checked).length,
          ),
    );
    when(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => List.of(items));
  }

  Future<void> pumpDetail(
    WidgetTester tester, {
    InMemoryServerStore? prefs,
  }) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          shoppingRepositoryProvider.overrideWithValue(repo),
          shoppingSSEProvider(
            'list-1',
          ).overrideWith((ref) => const Stream.empty()),
          appPreferencesStoreProvider.overrideWithValue(
            prefs ?? InMemoryServerStore(),
          ),
          usableModulesProvider.overrideWithValue(const <String>{}),
          seasonalProvider(
            DateTime.now().month,
          ).overrideWith((ref) async => const SeasonalResult()),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ShoppingListDetailScreen(
            listId: 'list-1',
            showAppBar: true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('keep-list: list detail', () {
    testWidgets('list actions menu keeps every action', (tester) async {
      stubDetail([_item('a', 'Apples')]);
      await pumpDetail(tester);
      await tester.tap(find.byTooltip('More actions'));
      await tester.pumpAndSettle();
      for (final label in [
        'Complete list',
        'Edit list',
        'Save as template',
        'Share…',
        'Archive',
        'Delete list',
      ]) {
        expect(find.text(label), findsOneWidget, reason: label);
      }
    });

    testWidgets('Start trip is offered on an active list with items', (
      tester,
    ) async {
      stubDetail([_item('a', 'Apples')]);
      await pumpDetail(tester);
      expect(find.byTooltip('Start trip'), findsOneWidget);
    });

    testWidgets('Shop at store buttons stay', (tester) async {
      stubDetail([_item('a', 'Apples')]);
      await pumpDetail(tester);
      expect(find.text('Shop at Market'), findsOneWidget);
    });

    testWidgets('item menu keeps Edit, Record price, Move, Photo, Delete', (
      tester,
    ) async {
      stubDetail([_item('a', 'Apples')]);
      await pumpDetail(tester);
      await tester.tap(find.byTooltip('More actions for Apples'));
      await tester.pumpAndSettle();
      for (final label in [
        'Edit',
        'Record price paid',
        'Move',
        'Photo',
        'Delete',
      ]) {
        expect(find.text(label), findsOneWidget, reason: label);
      }
    });

    testWidgets('filter strip keeps category, store and sort', (tester) async {
      stubDetail([_item('a', 'Apples')]);
      await pumpDetail(tester);
      expect(find.text('All categories'), findsOneWidget);
      expect(find.text('All stores'), findsOneWidget);
      expect(find.byTooltip('Sort'), findsOneWidget);
    });

    testWidgets('Add Item opens the item sheet', (tester) async {
      stubDetail([_item('a', 'Apples')]);
      await pumpDetail(tester);
      await tester.tap(find.text('Add Item').first);
      await tester.pumpAndSettle();
      expect(find.text('Item name'), findsOneWidget);
    });

    testWidgets('budget bar shows when a budget is set', (tester) async {
      stubDetail(
        [_item('a', 'Apples')],
        list: _list('list-1', 'Weekend groceries', itemCount: 1, budget: 5000),
      );
      await pumpDetail(tester);
      expect(find.text('Budget'), findsOneWidget);
    });
  });

  // ─── Trip ──────────────────────────────────────────────────────────────────

  Future<void> pumpTrip(WidgetTester tester) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const ShoppingTripScreen(
        listId: 'list-1',
        storeId: 'store-1',
        showAppBar: true,
      ),
      overrides: [
        shoppingRepositoryProvider.overrideWithValue(repo),
        shoppingSSEProvider(
          'list-1',
        ).overrideWith((ref) => const Stream.empty()),
      ],
    );
  }

  group('keep-list: trip', () {
    testWidgets('store switcher, Done, Scan barcode and progress stay', (
      tester,
    ) async {
      stubDetail([_item('i1', 'Apples', checked: true), _item('i2', 'Soap')]);
      await pumpTrip(tester);
      expect(find.text('1 / 2 checked'), findsOneWidget);
      expect(find.text('Done'), findsOneWidget);
      expect(find.text('Scan barcode'), findsOneWidget);
      await tester.tap(find.text('Market'));
      await tester.pumpAndSettle();
      expect(find.text('Choose a store'), findsOneWidget);
    });

    testWidgets('tapping a row checks the item', (tester) async {
      stubDetail([_item('i1', 'Apples')]);
      when(
        () => repo.toggleItem(
          'list-1',
          'i1',
          checked: any(named: 'checked'),
          actualQuantity: any(named: 'actualQuantity'),
          actualPrice: any(named: 'actualPrice'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        stubDetail([_item('i1', 'Apples', checked: true)]);
        return _item('i1', 'Apples', checked: true);
      });
      await pumpTrip(tester);
      await tester.tap(find.text('Apples'));
      await tester.pumpAndSettle();
      expect(find.text('1 / 1 checked'), findsOneWidget);
    });
  });

  // ─── Wave 08 redesign ──────────────────────────────────────────────────────

  group('redesign', () {
    testWidgets('list card shows progress', (tester) async {
      await pumpHome(
        tester,
        lists: [_list('l1', 'Costco Run', itemCount: 4, checkedCount: 1)],
      );
      expect(find.text('3 to buy'), findsOneWidget);
      expect(find.text('1 of 4 in the cart'), findsOneWidget);
      final bar = tester.widget<HBar>(
        find.descendant(
          of: find.byType(ShoppingListCard),
          matching: find.byType(HBar),
        ),
      );
      expect(bar.value, 0.25);
    });

    testWidgets('a finished list card says All done', (tester) async {
      await pumpHome(
        tester,
        lists: [_list('l1', 'Costco Run', itemCount: 2, checkedCount: 2)],
      );
      expect(find.text('All done'), findsOneWidget);
      expect(find.text('2 of 2 in the cart'), findsOneWidget);
    });

    testWidgets('You often buy chips come from purchase frequency', (
      tester,
    ) async {
      await pumpHome(
        tester,
        lists: [_list('l1', 'Costco Run')],
        frequent: const [FrequencyItem(name: 'Milk', purchaseCount: 9)],
      );
      expect(find.text('You often buy'), findsOneWidget);
      await tester.tap(find.text('Milk'));
      await tester.pumpAndSettle();
      // The shared sheet picks the list: no silent write.
      expect(find.text('Add to a shopping list'), findsOneWidget);
    });

    testWidgets('no frequency data hides You often buy', (tester) async {
      await pumpHome(tester, lists: [_list('l1', 'Costco Run')]);
      expect(find.text('You often buy'), findsNothing);
    });

    testWidgets('Running out section hidden when food module off', (
      tester,
    ) async {
      await pumpHome(
        tester,
        lists: [_list('l1', 'Costco Run')],
        runningOut: [_food('f1', 'Yoghurt')],
      );
      expect(find.text('Running out at home'), findsNothing);
      expect(find.text('Yoghurt'), findsNothing);
    });

    testWidgets('Running out lists pantry food when food is on', (
      tester,
    ) async {
      final yesterday = DateTime.now().subtract(const Duration(days: 1));
      await pumpHome(
        tester,
        lists: [_list('l1', 'Costco Run')],
        usable: {'food'},
        runningOut: [
          _food('f1', 'Yoghurt', expiry: yesterday),
          _food('f2', 'Rice'),
        ],
      );
      await tester.ensureVisible(find.text('Rice'));
      await tester.pumpAndSettle();
      expect(find.text('Running out at home'), findsOneWidget);
      expect(find.text('Expired'), findsOneWidget);
      expect(find.text('Low stock'), findsOneWidget);
      await tester.tap(find.widgetWithText(HButton, 'Add').last);
      await tester.pumpAndSettle();
      expect(find.text('Add to a shopping list'), findsOneWidget);
    });

    testWidgets('adding item via field appends to todo', (tester) async {
      stubDetail([_item('a', 'Apples'), _item('c', 'Cheese', checked: true)]);
      when(
        () => repo.addItem(
          'list-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        stubDetail([
          _item('a', 'Apples'),
          _item('c', 'Cheese', checked: true),
          _item('b', 'Bread'),
        ]);
        return _item('b', 'Bread');
      });
      await pumpDetail(tester);

      await tester.enterText(find.byType(TextField), 'Bread');
      await tester.tap(find.widgetWithText(HButton, 'Add'));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => repo.addItem(
                  'list-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as ShoppingItemCreate;
      expect(sent.name, 'Bread');
      expect(find.text('Bread'), findsOneWidget);
      // Still to buy: above the "In the cart" section.
      expect(
        tester.getTopLeft(find.text('Bread')).dy,
        lessThan(tester.getTopLeft(find.text('In the cart (1)')).dy),
      );
    });

    testWidgets('checking moves item to In the cart', (tester) async {
      stubDetail([_item('a', 'Apples'), _item('c', 'Cheese', checked: true)]);
      when(
        () => repo.toggleItem(
          'list-1',
          'a',
          checked: any(named: 'checked'),
          actualQuantity: any(named: 'actualQuantity'),
          actualPrice: any(named: 'actualPrice'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        stubDetail([
          _item('a', 'Apples', checked: true),
          _item('c', 'Cheese', checked: true),
        ]);
        return _item('a', 'Apples', checked: true);
      });
      await pumpDetail(tester);
      expect(find.text('In the cart (1)'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('Apples')).dy,
        lessThan(tester.getTopLeft(find.text('In the cart (1)')).dy),
      );

      await tester.tap(find.text('Apples'));
      await tester.pumpAndSettle();

      expect(find.text('In the cart (2)'), findsOneWidget);
      expect(find.text('Everything is in the cart'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('Apples')).dy,
        greaterThan(tester.getTopLeft(find.text('In the cart (2)')).dy),
      );

      // Hide collapses the cart, Show brings it back.
      await tester.tap(find.text('Hide'));
      await tester.pumpAndSettle();
      expect(find.text('Apples'), findsNothing);
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Apples'), findsOneWidget);
    });

    testWidgets('Finish shopping trip calls trip completion', (tester) async {
      final list = _list(
        'list-1',
        'Weekend groceries',
        itemCount: 1,
        checkedCount: 1,
      );
      stubDetail([_item('a', 'Apples', checked: true)], list: list);
      when(
        () => repo.fetchUnlinkedItems(
          'list-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      when(
        () => repo.completeList(
          'list-1',
          request: any(named: 'request'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => list.copyWith(status: ShoppingListStatus.completed),
      );
      await pumpDetail(tester);

      await tester.ensureVisible(find.text('Finish shopping trip'));
      await tester.tap(find.text('Finish shopping trip'));
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      verify(
        () => repo.completeList(
          'list-1',
          request: any(named: 'request'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(find.text('List complete'), findsOneWidget);
    });

    testWidgets('search clear button resets the list search', (tester) async {
      await pumpHome(
        tester,
        lists: [_list('l1', 'Costco Run'), _list('l2', 'Hardware')],
      );
      await tester.enterText(find.byType(TextField), 'cost');
      await tester.pumpAndSettle();
      expect(find.text('Hardware'), findsNothing);
      // HField's own trailing × (shown while the query is non-empty).
      await tester.tap(find.byTooltip('Clear'));
      await tester.pumpAndSettle();
      expect(find.text('Hardware'), findsOneWidget);
      expect(find.text('Costco Run'), findsOneWidget);
    });

    testWidgets('a filter hiding the open items shows filtered-empty, not '
        'the celebration', (tester) async {
      stubDetail([
        _item('a', 'Apples'),
        _item('s', 'Soap', checked: true, category: 'supplies'),
      ]);
      await pumpDetail(tester);
      await tester.tap(find.byTooltip('All categories'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Supplies').last);
      await tester.pumpAndSettle();

      expect(find.text('Everything is in the cart'), findsNothing);
      expect(find.text('No items match these filters'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('In the cart (1)'),
        200,
        scrollable: find
            .byWidgetPredicate(
              (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
            )
            .first,
      );
      expect(find.text('In the cart (1)'), findsOneWidget);
    });

    testWidgets('groups keep a stable order: Food before Supplies', (
      tester,
    ) async {
      // By name the supplies item sorts first; the sections must not follow.
      stubDetail([
        _item('s', 'Aaa soap', category: 'supplies'),
        _item('z', 'Zucchini'),
      ]);
      await pumpDetail(tester);
      final food = find.widgetWithText(SecTitle, 'Food');
      final supplies = find.widgetWithText(SecTitle, 'Supplies');
      expect(
        tester.getTopLeft(food).dy,
        lessThan(tester.getTopLeft(supplies).dy),
      );
    });

    testWidgets('Custom Order drag auto-scrolls a long list and saves', (
      tester,
    ) async {
      final items = [
        for (var i = 0; i < 30; i++)
          _item('i$i', 'Item ${i.toString().padLeft(2, '0')}'),
      ];
      stubDetail(items);
      final prefs = InMemoryServerStore();
      await prefs.setString('shopping_list_sort_list-1', 'custom');
      await pumpDetail(tester, prefs: prefs);

      final page = find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
      );
      final position = tester.state<ScrollableState>(page.first).position;
      expect(position.pixels, 0);

      final handle = find.byIcon(Icons.drag_indicator).first;
      final gesture = await tester.startGesture(tester.getCenter(handle));
      await tester.pump(const Duration(milliseconds: 100));
      // Hold the row at the bottom edge: the page scrolls under it.
      await gesture.moveTo(const Offset(380, 895));
      for (var i = 0; i < 120; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(position.pixels, greaterThan(0));
      await gesture.up();
      await tester.pumpAndSettle();

      final saved = List<String>.from(
        jsonDecode(
              (await prefs.getString('shopping_list_custom_order_list-1'))!,
            )
            as List,
      );
      // Dropped below the first screen, far past its old first slot.
      expect(saved.indexOf('i0'), greaterThan(10));
      expect(saved.toSet(), {for (final item in items) item.id});
    });

    testWidgets('detail and trip survive the width/RTL/text-scale matrix', (
      tester,
    ) async {
      stubDetail([
        _item('a', 'Apples with a rather long name for small phones'),
        _item('b', 'Bread', checked: true),
      ]);
      final overrides = [
        shoppingRepositoryProvider.overrideWithValue(repo),
        shoppingSSEProvider(
          'list-1',
        ).overrideWith((ref) => const Stream.empty()),
        appPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
        usableModulesProvider.overrideWithValue(const <String>{}),
        seasonalProvider(
          DateTime.now().month,
        ).overrideWith((ref) async => const SeasonalResult()),
      ];
      await pumpScreenMatrix(
        tester,
        screenBuilder: () =>
            const ShoppingListDetailScreen(listId: 'list-1', showAppBar: true),
        overrides: overrides,
      );
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const ShoppingTripScreen(
          listId: 'list-1',
          storeId: 'store-1',
          showAppBar: true,
        ),
        overrides: overrides,
      );
    });

    testWidgets(
      'Finish shopping trip is hidden until something is in the cart',
      (tester) async {
        stubDetail([_item('a', 'Apples')]);
        await pumpDetail(tester);
        expect(find.text('Finish shopping trip'), findsNothing);
      },
    );
  });
}

/// Reads the current path of the router [pumpScreenAt] built.
class GoRouterProbe {
  GoRouterProbe(this.router);

  final GoRouter router;

  String get path =>
      router.routerDelegate.currentConfiguration.last.matchedLocation;
}

/// Opens a home destination (Stores / Templates / Analytics).
Future<void> openDestination(WidgetTester tester, String label) async {
  await tester.tap(find.byTooltip(label));
  await tester.pumpAndSettle();
}
