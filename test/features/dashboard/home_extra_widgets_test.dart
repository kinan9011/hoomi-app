// The extra Home widgets (`kHomeExtraWidgetIds`): registry shape, content and
// the inline actions (check off, mark used, open from a row).

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/calendar/data/calendar_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_expenses_provider.dart';
import 'package:hoomi_app/features/dashboard/home/home_widget_registry.dart';
import 'package:hoomi_app/features/dashboard/home/today_attention_provider.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/features/shopping/data/shopping_detail_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_dashboard_screen.dart'
    show subscriptionTrackerRootListProvider;
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../core/widgets/glass/glass_test_app.dart';
import '../recipes/meal_plan_fakes.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

const _targets = ['/subscription-tracker/:id', '/pantry/food/:id'];

/// Pumps the extra widget [id]'s body in a block-sized box (small 140 × 134,
/// wide 320 × 200) as the router's `/` page.
Future<void> _pump(
  WidgetTester tester,
  String id,
  HomeBlockSize size,
  List<Override> overrides, {
  double textScale = 1,
}) async {
  final spec = homeWidgetRegistry(_l10n)[id]!;
  final wide = size == HomeBlockSize.wide;
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: Center(
            child: SizedBox(
              width: wide ? 320 : 140,
              height: wide ? 200 : 134,
              child: Builder(builder: (context) => spec.body(context, size)),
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

FoodItemOut _food(String id, String name, DateTime expiry) => FoodItemOut(
  id: id,
  name: name,
  description: '',
  unit: PantryUnit.piece,
  expiryDate: expiry,
  lowStockThreshold: 0,
  barcode: '',
  notes: '',
  icon: '',
  imageURL: '',
);

class _FakeFoodRepository extends FoodRepository {
  _FakeFoodRepository(this.consumed, {this.conflict = false}) : super(Dio());

  final List<String> consumed;
  final bool conflict;

  @override
  Future<FoodItemOut> markConsumed(
    String id, {
    CancelToken? cancelToken,
  }) async {
    consumed.add(id);
    if (conflict) throw const ConflictException(message: 'nothing left');
    return _food(id, 'x', DateTime.now());
  }
}

class _FakeDetail extends ShoppingDetailController {
  _FakeDetail(this.checked, List<ShoppingItemOut> items)
    : super(
        listId: 'l1',
        repository: ShoppingRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = state.copyWith(status: ShoppingDetailStatus.loaded, items: items);
  }

  final List<String> checked;

  @override
  Future<bool> toggleItemChecked(
    String itemId,
    ShoppingItemStatus newStatus, {
    int? actualQuantity,
    int? actualPrice,
  }) async {
    checked.add(itemId);
    return true;
  }
}

class _MockCalendarRepository extends Mock implements CalendarRepository {}

class _FakeCalendar extends CalendarController {
  _FakeCalendar(this.loaded)
    : super(repository: _MockCalendarRepository(), cancelToken: CancelToken());

  final List<DateTime> loaded;

  void fail() => state = state.copyWith(
    status: CalendarLoadStatus.failure,
    error: Exception('offline'),
  );

  @override
  Future<void> loadMonth(
    DateTime month, {
    required Set<String> usableModules,
    bool force = false,
  }) async {
    loaded.add(month);
  }
}

void main() {
  test('every extra widget has a spec owned by its id prefix', () {
    final registry = homeWidgetRegistry(_l10n);
    expect(kHomeExtraWidgetIds, hasLength(12));
    for (final id in kHomeExtraWidgetIds) {
      final spec = registry[id];
      expect(spec, isNotNull, reason: id);
      expect(spec!.allowIcon, isFalse, reason: id);
      expect(spec.isLegacy, isFalse, reason: id);
      expect(spec.title(_l10n), isNotEmpty, reason: id);
      expect(spec.description?.call(_l10n), isNotEmpty, reason: id);
      expect(spec.sizes, isNotEmpty, reason: id);
      expect(spec.rows, inInclusiveRange(2, 4), reason: id);
      expect(kHomeRegisteredWidgetIds, contains(id));
      if (id == kQuickActionsWidgetId) {
        expect(spec.module, isNull);
        expect(spec.route, isNull);
      } else {
        // Owner-prefixed, so `visibleHome` hides it with its module.
        expect(
          spec.module,
          HoomiModule.fromId(id.split('.').first),
          reason: id,
        );
      }
    }
  });

  testWidgets('quick actions show only the usable modules', (tester) async {
    await _pump(tester, kQuickActionsWidgetId, HomeBlockSize.wide, [
      shellModulesProvider.overrideWithValue({'inventory', 'food'}),
    ]);
    expect(find.text(_l10n.homeQuickAddItem), findsOneWidget);
    expect(find.text(_l10n.homeQuickAddFood), findsOneWidget);
    expect(find.text(_l10n.homeQuickAddSubscription), findsNothing);
    expect(find.text(_l10n.homeExtraAddExpense), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('use soon: the check marks the food used', (tester) async {
    final consumed = <String>[];
    await _pump(tester, 'food.expiring', HomeBlockSize.wide, [
      attentionFoodProvider.overrideWith(
        (ref) async => (
          total: 2,
          items: [
            _food('f1', 'Milk', DateTime.now().add(const Duration(days: 1))),
            _food('f2', 'Spinach', DateTime.now().add(const Duration(days: 2))),
          ],
        ),
      ),
      foodRepositoryProvider.overrideWithValue(_FakeFoodRepository(consumed)),
    ]);
    expect(find.text('Milk'), findsOneWidget);
    expect(find.text('Spinach'), findsOneWidget);
    await tester.tap(find.byTooltip(_l10n.homeExtraMarkUsed('Spinach')));
    await tester.pump();
    expect(consumed, ['f2']);
    expect(find.text(_l10n.foodMarkConsumedSuccess), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('use soon: nothing left to consume says so', (tester) async {
    await _pump(tester, 'food.expiring', HomeBlockSize.wide, [
      attentionFoodProvider.overrideWith(
        (ref) async => (
          total: 1,
          items: [
            _food('f1', 'Milk', DateTime.now().add(const Duration(days: 1))),
          ],
        ),
      ),
      foodRepositoryProvider.overrideWithValue(
        _FakeFoodRepository([], conflict: true),
      ),
    ]);
    await tester.tap(find.byTooltip(_l10n.homeExtraMarkUsed('Milk')));
    await tester.pump();
    expect(find.text(_l10n.foodMarkConsumedNothingLeft), findsOneWidget);
    expect(find.text(_l10n.homeExtraActionFailed), findsNothing);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('use soon fits a small block at 2x text', (tester) async {
    await _pump(tester, 'food.expiring', HomeBlockSize.small, [
      attentionFoodProvider.overrideWith(
        (ref) async => (
          total: 1,
          items: [
            _food('f1', 'Milk', DateTime.now().add(const Duration(days: 1))),
          ],
        ),
      ),
    ], textScale: 2);
    expect(find.byTooltip(_l10n.homeExtraMarkUsed('Milk')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('wallets list balances, skip hidden ones, offer add expense', (
    tester,
  ) async {
    await _pump(tester, 'expenses.wallets', HomeBlockSize.wide, [
      expensesDashboardRawProvider.overrideWith(
        (ref) async => const ExpensesDashboardData(
          accounts: [
            AccountOut(
              id: 'a1',
              name: 'Cash',
              balance: '12500',
              currency: 'eur',
            ),
            AccountOut(id: 'a2', name: 'Secret', balance: '1', hidden: true),
          ],
          budgets: [],
          budgetProgress: {},
          recentTransactions: [],
          netThisMonth: null,
          primaryCurrency: 'EUR',
        ),
      ),
    ]);
    expect(find.text('Cash'), findsOneWidget);
    expect(find.textContaining('125'), findsOneWidget);
    expect(find.text('Secret'), findsNothing);
    expect(find.text(_l10n.homeExtraAddExpense), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('upcoming renewals skip paused ones and open the detail', (
    tester,
  ) async {
    final soon = DateTime.now().add(const Duration(days: 1));
    TrackedSubscriptionOut sub(String id, String name, {bool paused = false}) =>
        TrackedSubscriptionOut(
          id: id,
          name: name,
          category: 'Streaming',
          amount: 12.99,
          currency: 'EUR',
          nextBilling: soon,
          startedAt: DateTime(2025),
          isPaused: paused,
        );
    await _pump(tester, 'subscriptionTracker.upcoming', HomeBlockSize.wide, [
      subscriptionTrackerRootListProvider.overrideWith(
        (ref) async => [sub('s1', 'Netflix'), sub('s2', 'Gym', paused: true)],
      ),
    ]);
    expect(find.text('Gym'), findsNothing);
    await tester.tap(find.text('Netflix'));
    await tester.pumpAndSettle();
    expect(find.text('at:/subscription-tracker/s1'), findsOneWidget);
  });

  testWidgets('shopping checklist checks an item off', (tester) async {
    final checked = <String>[];
    await _pump(tester, 'shopping.checklist', HomeBlockSize.wide, [
      shoppingListsControllerProvider.overrideWith(
        (ref) => FakeShoppingListsController([
          shoppingList(id: 'l1', name: 'Weekly shop'),
        ]),
      ),
      shoppingDetailControllerProvider.overrideWith(
        (ref, id) => _FakeDetail(checked, const [
          ShoppingItemOut(
            id: 'm1',
            name: 'Milk',
            quantity: 1,
            unit: 'l',
            checked: false,
          ),
          ShoppingItemOut(
            id: 'b1',
            name: 'Bread',
            quantity: 1,
            unit: 'pcs',
            checked: true,
          ),
        ]),
      ),
    ]);
    expect(find.text('Milk'), findsOneWidget);
    expect(find.text('Bread'), findsNothing);
    await tester.tap(find.byTooltip(_l10n.homeExtraCheckOff('Milk')));
    await tester.pump();
    expect(checked, ['m1']);
    expect(tester.takeException(), isNull);
  });

  testWidgets('month asks for the current month and shows its name', (
    tester,
  ) async {
    final loaded = <DateTime>[];
    await _pump(tester, 'calendar.month', HomeBlockSize.small, [
      calendarControllerProvider.overrideWith((ref) => _FakeCalendar(loaded)),
      usableModulesProvider.overrideWithValue({'calendar'}),
    ]);
    final now = DateTime.now();
    expect(loaded, [DateTime(now.year, now.month)]);
    expect(find.text('${now.day}'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('month failure offers a retry that reloads it', (tester) async {
    final loaded = <DateTime>[];
    final calendar = _FakeCalendar(loaded);
    await _pump(tester, 'calendar.month', HomeBlockSize.small, [
      calendarControllerProvider.overrideWith((ref) => calendar),
      usableModulesProvider.overrideWithValue({'calendar'}),
    ]);
    loaded.clear();
    calendar.fail();
    await tester.pump();
    final retry = find.text(_l10n.commonRetry);
    expect(retry, findsOneWidget);
    await tester.tap(retry);
    await tester.pump();
    final now = DateTime.now();
    expect(loaded, [DateTime(now.year, now.month)]);
  });
}
