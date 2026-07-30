import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart';
import 'package:hoomi_app/core/routing/shell_factory.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_all_screen.dart';
import 'package:hoomi_app/features/food/ui/food_dashboard_screen.dart';
import 'package:hoomi_app/features/food/ui/food_item_detail_screen.dart';
import 'package:hoomi_app/features/settings/ui/modules_screen.dart';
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
    expect(
      screenFactories['expensesTransactionMapPicker'],
      isNotNull,
    );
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
    expect(route.showBackButton, isTrue);
    expect(route.showDrawer, isFalse);

    final ctx = await _pumpContext(tester);
    expect(
      screenFactories['settingsModules']!(ctx, MockGoRouterState()),
      isA<ModulesScreen>(),
    );
  });

  testWidgets(
      'expensesTransactionsList renders ExpensesTransactionsAllScreen', (
    tester,
  ) async {
    final ctx = await _pumpContext(tester);
    final factory = screenFactories['expensesTransactionsList'];
    expect(factory, isNotNull);
    expect(
      factory!(ctx, MockGoRouterState()),
      isA<ExpensesTransactionsAllScreen>(),
    );
  });

  testWidgets(
      'expensesWalletTransactions routes wallet id into the screen', (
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
