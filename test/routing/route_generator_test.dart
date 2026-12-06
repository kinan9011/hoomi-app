import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart';
import 'package:hoomi_app/core/routing/shell_factory.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_all_screen.dart';
import 'package:hoomi_app/features/food/ui/food_dashboard_screen.dart';
import 'package:hoomi_app/features/food/ui/food_item_detail_screen.dart';
import 'package:hoomi_app/features/settings/ui/modules_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_detail_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_form_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_look_detail_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_look_form_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/wardrobe_home_screen.dart';
import 'package:mocktail/mocktail.dart';

import 'helpers.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(<String, String>{});
  });

  test('generator emits RouteRef + builder for declared route', () {
    expect(Routes.pantryFoodDetail.path, '/pantry/food/:id');
    expect(Routes.pantryFoodDetail_(id: 'abc'), '/pantry/food/abc');
  });

  test('expensesTransactionMapPicker route generated', () {
    expect(
      Routes.expensesTransactionMapPicker.path,
      '/expenses/transactions/map-picker',
    );
    expect(
      Routes.expensesTransactionMapPicker_,
      '/expenses/transactions/map-picker',
    );
    expect(screenFactories['expensesTransactionMapPicker'], isNotNull);
  });

  test('routeManifest is non-empty after first scaffold', () {
    expect(routeManifest, isNotEmpty);
    expect(routeManifest.any((r) => r.id == 'pantryRoot'), isTrue);
  });

  test('manifest is consumable by shell factory', () {
    expect(
      routeManifest.where((r) => r.id == 'pantryRoot').first.path,
      equals('/pantry'),
    );
  });

  testWidgets('screenFactories pantryRoot builds FoodDashboardScreen', (
    tester,
  ) async {
    final ctx = await _pumpContext(tester);
    final factory = screenFactories['pantryRoot'];
    expect(factory, isNotNull);
    final widget = factory!(ctx, MockGoRouterState());
    expect(widget, isA<FoodDashboardScreen>());
  });

  testWidgets('screenFactories pantryFoodDetail passes parsed id', (
    tester,
  ) async {
    final ctx = await _pumpContext(tester);
    final factory = screenFactories['pantryFoodDetail'];
    expect(factory, isNotNull);
    final state = MockGoRouterState();
    when(() => state.pathParameters).thenReturn({'id': 'abc-123'});
    final widget = factory!(ctx, state);
    expect(widget, isA<FoodItemDetailScreen>());
    expect((widget as FoodItemDetailScreen).itemId, 'abc-123');
  });

  testWidgets('settings modules route is generated and registered', (
    tester,
  ) async {
    expect(Routes.settingsModules_, '/settings/modules');
    final route = routeManifest.singleWhere((r) => r.id == 'settingsModules');
    // ModulesScreen draws its own AppBar, so the shell adds none.
    expect(route.showBackButton, isFalse);
    expect(route.showDrawer, isFalse);

    final ctx = await _pumpContext(tester);
    expect(
      screenFactories['settingsModules']!(ctx, MockGoRouterState()),
      isA<ModulesScreen>(),
    );
  });

  testWidgets(
    'expensesTransactionsList renders ExpensesTransactionsAllScreen',
    (tester) async {
      final ctx = await _pumpContext(tester);
      final factory = screenFactories['expensesTransactionsList'];
      expect(factory, isNotNull);
      expect(
        factory!(ctx, MockGoRouterState()),
        isA<ExpensesTransactionsAllScreen>(),
      );
    },
  );

  testWidgets('expensesWalletTransactions routes wallet id into the screen', (
    tester,
  ) async {
    final ctx = await _pumpContext(tester);
    final factory = screenFactories['expensesWalletTransactions'];
    expect(factory, isNotNull);
    final state = MockGoRouterState();
    when(() => state.pathParameters).thenReturn({'id': 'wallet-7'});
    final widget = factory!(ctx, state);
    expect(widget, isA<ExpensesTransactionsAllScreen>());
    expect(
      (widget as ExpensesTransactionsAllScreen).initialAccountId,
      'wallet-7',
    );
  });

  test('wardrobeRoot generator emits the expected path', () {
    expect(Routes.wardrobeRoot.path, '/wardrobe');
    expect(Routes.wardrobeRoot_, '/wardrobe');
  });

  test('wardrobe param routes generate typed builders', () {
    expect(Routes.wardrobeItemDetail.path, '/wardrobe/items/:id');
    expect(Routes.wardrobeItemDetail_(id: 'abc'), '/wardrobe/items/abc');
    expect(Routes.wardrobeItemEdit.path, '/wardrobe/items/:id/edit');
    expect(Routes.wardrobeItemEdit_(id: 'abc'), '/wardrobe/items/abc/edit');
    expect(Routes.wardrobeLookDetail.path, '/wardrobe/looks/:id');
    expect(Routes.wardrobeLookDetail_(id: 'def'), '/wardrobe/looks/def');
    expect(Routes.wardrobeLookEdit.path, '/wardrobe/looks/:id/edit');
    expect(Routes.wardrobeLookEdit_(id: 'def'), '/wardrobe/looks/def/edit');
  });

  test('every declared wardrobe route id is registered in screenFactories', () {
    for (final id in const [
      'wardrobeRoot',
      'wardrobeItemNew',
      'wardrobeItemDetail',
      'wardrobeItemEdit',
      'wardrobeToday',
      'wardrobeLooks',
      'wardrobeLookDetail',
      'wardrobeLookEdit',
      'wardrobeCalendar',
      'wardrobeLending',
      'wardrobeReports',
    ]) {
      expect(routeManifest.any((r) => r.id == id), isTrue, reason: id);
      expect(screenFactories[id], isNotNull, reason: id);
    }
  });

  test('wardrobeRoot is module-gated on "wardrobe", not always-allowed', () {
    final route = routeManifest.singleWhere((r) => r.id == 'wardrobeRoot');
    expect(route.module, 'wardrobe');
    expect(route.primary, isTrue);
    expect(route.showInDrawer, isTrue);
    // WardrobeHomeScreen draws its own AppBar (menu via shellLeading).
    expect(route.showDrawer, isFalse);
    expect(route.showBackButton, isFalse);
  });

  testWidgets('screenFactories wardrobeRoot builds WardrobeHomeScreen', (
    tester,
  ) async {
    final ctx = await _pumpContext(tester);
    final factory = screenFactories['wardrobeRoot'];
    expect(factory, isNotNull);
    expect(factory!(ctx, MockGoRouterState()), isA<WardrobeHomeScreen>());
  });

  testWidgets(
    'screenFactories wardrobeItemNew builds a create-mode form screen '
    '(no itemId)',
    (tester) async {
      final ctx = await _pumpContext(tester);
      final widget = screenFactories['wardrobeItemNew']!(
        ctx,
        MockGoRouterState(),
      );
      expect(widget, isA<WardrobeItemFormScreen>());
      expect((widget as WardrobeItemFormScreen).itemId, isNull);
    },
  );

  testWidgets('screenFactories wardrobeItemDetail passes parsed id', (
    tester,
  ) async {
    final ctx = await _pumpContext(tester);
    final state = MockGoRouterState();
    when(() => state.pathParameters).thenReturn({'id': 'item-1'});
    final widget = screenFactories['wardrobeItemDetail']!(ctx, state);
    expect(widget, isA<WardrobeItemDetailScreen>());
    expect((widget as WardrobeItemDetailScreen).itemId, 'item-1');
  });

  testWidgets(
    'screenFactories wardrobeItemEdit builds an edit-mode form screen '
    'with the parsed itemId',
    (tester) async {
      final ctx = await _pumpContext(tester);
      final state = MockGoRouterState();
      when(() => state.pathParameters).thenReturn({'id': 'item-2'});
      final widget = screenFactories['wardrobeItemEdit']!(ctx, state);
      expect(widget, isA<WardrobeItemFormScreen>());
      expect((widget as WardrobeItemFormScreen).itemId, 'item-2');
    },
  );

  testWidgets('screenFactories wardrobeLookDetail passes parsed id', (
    tester,
  ) async {
    final ctx = await _pumpContext(tester);
    final state = MockGoRouterState();
    when(() => state.pathParameters).thenReturn({'id': 'look-1'});
    final widget = screenFactories['wardrobeLookDetail']!(ctx, state);
    expect(widget, isA<WardrobeLookDetailScreen>());
    expect((widget as WardrobeLookDetailScreen).lookId, 'look-1');
  });

  testWidgets('screenFactories wardrobeLookEdit passes parsed id', (
    tester,
  ) async {
    final ctx = await _pumpContext(tester);
    final state = MockGoRouterState();
    when(() => state.pathParameters).thenReturn({'id': 'look-2'});
    final widget = screenFactories['wardrobeLookEdit']!(ctx, state);
    expect(widget, isA<WardrobeLookFormScreen>());
    expect((widget as WardrobeLookFormScreen).lookId, 'look-2');
  });

  test(
    'buildShell produces one branch per primary route, in manifest order',
    () {
      final shell = buildShell(() => false, routeManifest);
      final primaryIds = routeManifest
          .where((r) => r.primary)
          .map((r) => r.id)
          .toList();
      expect(shell.branches.length, primaryIds.length);
      expect(
        primaryIds.take(4).toList(),
        equals(['dashboard', 'items', 'locations', 'more']),
      );
    },
  );
}

Future<BuildContext> _pumpContext(WidgetTester tester) async {
  late BuildContext ctx;
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (c) {
            ctx = c;
            return const SizedBox.shrink();
          },
        ),
      ),
    ),
  );
  return ctx;
}
