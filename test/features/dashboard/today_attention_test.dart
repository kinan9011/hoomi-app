import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_expenses_provider.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/home/today_attention_provider.dart';
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// `GET /food/items`: [expired] for `expired=true`, else [soon].
class _PagedFoodRepository extends Fake implements FoodRepository {
  _PagedFoodRepository(this.expired, this.soon);

  final FoodItemPaginatedResult expired;
  final FoodItemPaginatedResult soon;

  @override
  Future<FoodItemPaginatedResult> fetchFoodItems(
    FoodItemQuery query, {
    CancelToken? cancelToken,
  }) async => query.expired == true ? expired : soon;
}

/// Dashboard controller whose maintenance alerts come from [alerts]; never
/// touches the network.
class _FakeDashboardController extends DashboardController {
  _FakeDashboardController(this.alerts)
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

  List<MaintenanceAlert> alerts;
  int reloads = 0;

  @override
  Future<void> reloadMaintenanceAlerts() async {
    reloads++;
    state = state.copyWith(
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(
        alerts,
      ),
    );
  }
}

class _FakeMaintenanceRepository extends MaintenanceRepository {
  _FakeMaintenanceRepository(this.onPatch, {this.error, this.gate})
    : super(Dio());

  final void Function() onPatch;

  /// Thrown by [patchEntry] when set.
  final Object? error;

  /// Holds [patchEntry] open until completed, when set.
  final Completer<void>? gate;
  final patches = <(String, Map<String, Object?>)>[];

  @override
  Future<void> patchEntry(
    String entryId,
    Map<String, Object?> fields, {
    CancelToken? cancelToken,
  }) async {
    patches.add((entryId, fields));
    await gate?.future;
    if (error != null) throw error!;
    onPatch();
  }
}

final _day1 = DateTime(2026, 10, 20, 9);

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

MaintenanceAlert _alert(String id, DateTime date) => MaintenanceAlert(
  id: id,
  itemId: 'item-$id',
  itemName: 'Item $id',
  name: 'Task $id',
  scheduledDate: date,
);

TrackedSubscriptionOut _sub(String id, DateTime next) => TrackedSubscriptionOut(
  id: id,
  name: 'Sub $id',
  category: 'streaming',
  amount: 12.99,
  currency: 'EUR',
  nextBilling: next,
  startedAt: DateTime(2025),
);

BudgetOut _budget(String id, String name) => BudgetOut(
  id: id,
  groupId: 'g',
  name: name,
  amount: 100,
  currency: 'EUR',
  periodStart: '2026-10-01',
  periodEnd: '2026-10-31',
  repeatCycle: RepeatCycle.monthly,
  rollover: false,
);

BudgetProgressOut _progress(double percent) => BudgetProgressOut(
  spent: '0',
  limit: '0',
  percent: percent,
  remaining: '0',
  currency: 'EUR',
  periodStart: '2026-10-01',
  periodEnd: '2026-10-31',
);

ExpensesDashboardData _expenses({
  List<BudgetOut> budgets = const [],
  Map<String, BudgetProgressOut> progress = const {},
}) => ExpensesDashboardData(
  accounts: const [],
  budgets: budgets,
  budgetProgress: progress,
  recentTransactions: const [],
  netThisMonth: null,
  primaryCurrency: 'EUR',
);

final _allModules = {for (final m in HoomiModule.values) m.id};

void main() {
  late SharedPreferences prefs;
  // Which sources were built: an unusable module's must never be.
  late Set<String> touched;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    touched = {};
  });

  ProviderContainer makeContainer({
    required Set<String> modules,
    DateTime? now,
    List<FoodItemOut> food = const [],
    int? foodTotal,
    Object? foodError,
    _FakeDashboardController? dashboard,
    MaintenanceRepository? maintenanceRepo,
    List<TrackedSubscriptionOut> subs = const [],
    List<LendingSummary> lending = const [],
    ExpensesDashboardData? expenses,
  }) {
    final container = ProviderContainer(
      overrides: [
        shellModulesProvider.overrideWithValue(modules),
        attentionClockProvider.overrideWithValue(() => now ?? _day1),
        sharedPreferencesProvider.overrideWithValue(prefs),
        attentionFoodProvider.overrideWith((ref) async {
          touched.add('food');
          if (foodError != null) throw foodError;
          return (total: foodTotal ?? food.length, items: food);
        }),
        dashboardControllerProvider.overrideWith((ref) {
          touched.add('maintenance');
          return dashboard ?? _FakeDashboardController(const []);
        }),
        if (maintenanceRepo != null)
          maintenanceRepositoryProvider.overrideWithValue(maintenanceRepo),
        attentionSubscriptionsProvider.overrideWith((ref) async {
          touched.add('subscriptions');
          return subs;
        }),
        attentionLendingProvider.overrideWith((ref) async {
          touched.add('lending');
          return lending;
        }),
        expensesDashboardRawProvider.overrideWith((ref) async {
          touched.add('expenses');
          return expenses ?? _expenses();
        }),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  Widget actButton(ProviderContainer container, AttentionItem item) =>
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Consumer(
            builder: (context, ref, _) => TextButton(
              onPressed: () => actOnAttention(ref, context, item),
              child: const Text('act'),
            ),
          ),
        ),
      );

  test("disabled module's items are excluded", () async {
    final container = makeContainer(
      modules: {HoomiModule.food.id},
      food: [_food('f1', 'Milk', DateTime(2026, 10, 21))],
      dashboard: _FakeDashboardController([
        _alert('m1', DateTime(2026, 10, 22)),
      ]),
      subs: [_sub('s1', DateTime(2026, 10, 21))],
      expenses: _expenses(
        budgets: [_budget('b1', 'Eating out')],
        progress: {'b1': _progress(120)},
      ),
    );

    final items = await container.read(todayAttentionProvider.future);

    expect(items.map((a) => a.module), [HoomiModule.food]);
    expect(items.single.title, '1 food expires soon');
    expect(items.single.subtitle, 'Milk');
    // Unusable modules' sources were never even read.
    expect(touched, {'food'});
  });

  test('dismissed item hidden today and back tomorrow', () async {
    final sub = _sub('s1', DateTime(2026, 10, 21));
    final day1 = makeContainer(
      modules: {HoomiModule.subscriptionTracker.id},
      subs: [sub],
    );
    final before = await day1.read(todayAttentionProvider.future);
    expect(before, hasLength(1));
    expect(before.single.kind, AttentionKind.acknowledge);
    expect(before.single.title, 'Sub s1 renews tomorrow');

    await day1
        .read(attentionDismissedProvider.notifier)
        .dismiss(before.single.id);
    expect(await day1.read(todayAttentionProvider.future), isEmpty);

    // Next day, same storage: the item is back and yesterday's entry pruned.
    final day2 = makeContainer(
      modules: {HoomiModule.subscriptionTracker.id},
      now: DateTime(2026, 10, 21, 8),
      subs: [sub],
    );
    final after = await day2.read(todayAttentionProvider.future);
    expect(after.map((a) => a.id), [before.single.id]);
    expect(after.single.title, 'Sub s1 renews today');
    expect(day2.read(attentionDismissedProvider), isEmpty);
    expect(prefs.getStringList(attentionDismissedPrefsKey), isEmpty);
  });

  testWidgets('complete maintenance calls repository and removes item', (
    tester,
  ) async {
    final dashboard = _FakeDashboardController([
      _alert('m1', DateTime(2026, 10, 25)),
    ]);
    final repo = _FakeMaintenanceRepository(() => dashboard.alerts = const []);
    final container = makeContainer(
      modules: {HoomiModule.maintenance.id},
      dashboard: dashboard,
      maintenanceRepo: repo,
    );

    final items = await container.read(todayAttentionProvider.future);
    final item = items.single;
    expect(item.kind, AttentionKind.completeMaintenance);
    expect(item.title, 'Task m1');
    expect(item.subtitle, 'Due in 5 days');
    expect(item.actionLabel, 'Done');

    await tester.pumpWidget(actButton(container, item));
    await tester.tap(find.text('act'));
    await tester.pump();

    expect(repo.patches.single.$1, 'm1');
    expect(repo.patches.single.$2, {'completedDate': '2026-10-20'});
    expect(dashboard.reloads, 1);
    expect(find.text('Marked as done'), findsOneWidget);
    expect(await container.read(todayAttentionProvider.future), isEmpty);

    // Let the toast time out.
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('failed completion toasts, keeps the item and skips reload', (
    tester,
  ) async {
    final dashboard = _FakeDashboardController([
      _alert('m1', DateTime(2026, 10, 25)),
    ]);
    final repo = _FakeMaintenanceRepository(
      () => dashboard.alerts = const [],
      error: Exception('offline'),
    );
    final container = makeContainer(
      modules: {HoomiModule.maintenance.id},
      dashboard: dashboard,
      maintenanceRepo: repo,
    );
    final item = (await container.read(todayAttentionProvider.future)).single;

    await tester.pumpWidget(actButton(container, item));
    await tester.tap(find.text('act'));
    await tester.pump();

    expect(repo.patches, hasLength(1));
    expect(dashboard.reloads, 0);
    expect(find.text("Couldn't mark it as done"), findsOneWidget);
    expect(find.text('Marked as done'), findsNothing);
    final after = await container.read(todayAttentionProvider.future);
    expect(after.map((a) => a.id), [item.id]);

    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('a second tap while completing sends no second PATCH', (
    tester,
  ) async {
    final dashboard = _FakeDashboardController([
      _alert('m1', DateTime(2026, 10, 25)),
    ]);
    final gate = Completer<void>();
    final repo = _FakeMaintenanceRepository(
      () => dashboard.alerts = const [],
      gate: gate,
    );
    final container = makeContainer(
      modules: {HoomiModule.maintenance.id},
      dashboard: dashboard,
      maintenanceRepo: repo,
    );
    final item = (await container.read(todayAttentionProvider.future)).single;

    await tester.pumpWidget(actButton(container, item));
    await tester.tap(find.text('act'));
    await tester.pump();
    await tester.tap(find.text('act'));
    await tester.pump();
    gate.complete();
    await tester.pump();

    expect(repo.patches, hasLength(1));
    expect(dashboard.reloads, 1);
    expect(find.text('Marked as done'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
  });

  test('food counts every match from the server total', () async {
    final container = makeContainer(
      modules: {HoomiModule.food.id},
      food: [
        _food('f1', 'Milk', DateTime(2026, 10, 17)),
        _food('f2', 'Bread', DateTime(2026, 10, 19)),
        _food('f3', 'Eggs', DateTime(2026, 10, 21)),
      ],
      foodTotal: 7,
    );
    final item = (await container.read(todayAttentionProvider.future)).single;
    expect(item.title, '7 foods expire soon');
    expect(item.subtitle, 'Milk, Bread, Eggs');
    expect(item.due, DateTime(2026, 10, 17));
    expect(item.overdue, isTrue);
  });

  test('food all past expiry says expired', () async {
    final container = makeContainer(
      modules: {HoomiModule.food.id},
      food: [
        _food('f1', 'Milk', DateTime(2026, 10, 17)),
        _food('f2', 'Bread', DateTime(2026, 10, 19)),
      ],
    );
    final item = (await container.read(todayAttentionProvider.future)).single;
    expect(item.title, '2 foods have expired');
  });

  test('empty sources → empty list', () async {
    final container = makeContainer(modules: _allModules);
    expect(await container.read(todayAttentionProvider.future), isEmpty);
    expect(touched, {
      'food',
      'maintenance',
      'subscriptions',
      'lending',
      'expenses',
    });
  });

  test('a failing source is treated as empty', () async {
    final container = makeContainer(
      modules: _allModules,
      foodError: Exception('boom'),
      subs: [_sub('s1', DateTime(2026, 10, 22))],
    );
    final items = await container.read(todayAttentionProvider.future);
    expect(items.map((a) => a.module), [HoomiModule.subscriptionTracker]);
  });

  test('applies each rule window, overdue first then by due date', () async {
    final container = makeContainer(
      modules: _allModules,
      food: [_food('f1', 'Milk', DateTime(2026, 10, 22))],
      dashboard: _FakeDashboardController([
        _alert('late', DateTime(2026, 10, 18)),
        _alert('soon', DateTime(2026, 10, 25)),
        _alert('far', DateTime(2026, 10, 30)), // > 7 days
      ]),
      subs: [
        _sub('s1', DateTime(2026, 10, 21)),
        _sub('s2', DateTime(2026, 10, 24)), // > 2 days
      ],
      lending: [
        LendingSummary(
          id: 'l1',
          itemId: 'drill',
          borrowerName: 'Sam',
          lentDate: DateTime(2026, 10, 8),
        ),
        LendingSummary(
          id: 'l2',
          itemId: 'saw',
          borrowerName: 'Kim',
          lentDate: DateTime(2026, 10, 15), // ≤ 7 days
        ),
      ],
      expenses: _expenses(
        budgets: [_budget('b1', 'Eating out'), _budget('b2', 'Groceries')],
        progress: {'b1': _progress(106), 'b2': _progress(72)},
      ),
    );

    final items = await container.read(todayAttentionProvider.future);

    expect(items.map((a) => a.id), [
      'lending:l1',
      'maintenance:late',
      'budget:b1',
      'subscription:s1:2026-10-21',
      'food',
      'maintenance:soon',
    ]);
    expect(items.map((a) => a.overdue), [
      true,
      true,
      false,
      false,
      false,
      false,
    ]);
    final lent = items.first;
    expect(lent.title, 'An item is still with Sam');
    expect(lent.subtitle, 'Lent 12 days ago');
    expect(lent.kind, AttentionKind.navigate);
    expect(lent.route, '/items/drill');
    expect(items[1].subtitle, 'Overdue by 2 days');
    expect(items[2].title, 'Eating out is over budget');
    expect(items[4].title, '1 food expires soon');
  });

  test('food in both the expired and the soon list counts once (W5)', () async {
    final milk = _food('milk', 'Milk', DateTime(2026, 10, 17));
    final container = ProviderContainer(
      overrides: [
        foodRepositoryProvider.overrideWithValue(
          _PagedFoodRepository(
            FoodItemPaginatedResult(
              items: [milk, _food('bread', 'Bread', DateTime(2026, 10, 18))],
              total: 2,
            ),
            FoodItemPaginatedResult(
              items: [milk, _food('eggs', 'Eggs', DateTime(2026, 10, 22))],
              total: 2,
            ),
          ),
        ),
        wsEventStreamProvider.overrideWith((ref) => const Stream.empty()),
      ],
    );
    addTearDown(container.dispose);
    final sub = container.listen(attentionFoodProvider, (_, _) {});
    addTearDown(sub.close);
    final food = await container.read(attentionFoodProvider.future);
    expect(food.total, 3);
    expect(food.items.map((f) => f.id), ['milk', 'bread', 'eggs']);
  });
}
