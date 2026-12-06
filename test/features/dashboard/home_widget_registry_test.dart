import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_expenses_provider.dart';
import 'package:hoomi_app/features/dashboard/home/home_widget_registry.dart';
import 'package:hoomi_app/features/dashboard/home/today_attention_provider.dart';
import 'package:hoomi_app/features/dashboard/home/widget_bodies.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/payments/ui/widgets/subscription_guard.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

/// Free tier, never touches the network.
class _FreeSubscriptionStatusNotifier extends SubscriptionStatusNotifier {
  _FreeSubscriptionStatusNotifier() : super(PaymentRepository(Dio())) {
    state = AsyncData(SubscriptionStatus.free());
  }

  @override
  Future<void> load() async {}
}

/// Status never resolves: the guard's (overlay) loading state.
class _LoadingSubscriptionStatusNotifier extends SubscriptionStatusNotifier {
  _LoadingSubscriptionStatusNotifier() : super(PaymentRepository(Dio()));

  @override
  Future<void> load() async {}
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

/// Widget-block sizes inside the frame (`hoomi-home.jsx:104`): a 2×2 or 4×2
/// grid cell minus the 15 px padding and the 42 px header.
const _smallBody = Size(140, 134);
const _wideBody = Size(320, 134);

Future<void> _pumpBody(
  WidgetTester tester,
  String id,
  HomeBlockSize size,
  List<Override> overrides, {
  double textScale = 1,
}) async {
  final spec = homeWidgetRegistry(_l10n)[id]!;
  final box = size == HomeBlockSize.small ? _smallBody : _wideBody;
  await tester.pumpWidget(
    ProviderScope(
      // A fresh container per pump: overrides differ between pumps.
      key: UniqueKey(),
      overrides: overrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: Scaffold(
          body: Center(
            child: SizedBox.fromSize(
              size: box,
              child: Builder(builder: (context) => spec.body(context, size)),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

Override _foodOverride(int total, List<FoodItemOut> items) =>
    attentionFoodProvider.overrideWith(
      (ref) async => (total: total, items: items),
    );

String _ms(DateTime d) => '${d.toUtc().millisecondsSinceEpoch}';

/// A budget and its progress for the period around now.
(BudgetOut, BudgetProgressOut) _budget(
  String id, {
  String? categoryId,
  RepeatCycle cycle = RepeatCycle.monthly,
  double limit = 0,
  double spent = 0,
  bool current = true,
}) {
  final now = DateTime.now();
  final start = current
      ? now.subtract(const Duration(days: 10))
      : now.subtract(const Duration(days: 60));
  final end = current
      ? now.add(const Duration(days: 10))
      : now.subtract(const Duration(days: 30));
  return (
    BudgetOut(
      id: id,
      groupId: 'g',
      name: id,
      categoryId: categoryId,
      amount: limit,
      currency: 'EUR',
      periodStart: _ms(start),
      periodEnd: _ms(end),
      repeatCycle: cycle,
      rollover: false,
    ),
    BudgetProgressOut(
      spent: '${(spent * 100).round()}',
      limit: '${(limit * 100).round()}',
      percent: limit == 0 ? 0 : spent / limit * 100,
      remaining: '${((limit - spent) * 100).round()}',
      currency: 'EUR',
      periodStart: _ms(start),
      periodEnd: _ms(end),
    ),
  );
}

ExpensesDashboardData _expensesData(
  List<(BudgetOut, BudgetProgressOut)> budgets, {
  double? spent = 1284,
  List<TransactionOut> recent = const [],
}) => ExpensesDashboardData(
  accounts: const [],
  budgets: [for (final b in budgets) b.$1],
  budgetProgress: {for (final b in budgets) b.$1.id: b.$2},
  recentTransactions: recent,
  netThisMonth: spent == null ? null : -spent,
  primaryCurrency: 'EUR',
  spentThisMonth: spent,
);

void main() {
  test('registry has a spec for every non-scanner module and today', () {
    final registry = homeWidgetRegistry(_l10n);
    expect(registry, contains(kTodayBlockId));
    for (final m in HoomiModule.values) {
      if (m == HoomiModule.scanner) {
        expect(registry, isNot(contains(m.id)));
        continue;
      }
      final spec = registry[m.id];
      expect(spec, isNotNull, reason: m.id);
      expect(spec!.module, m);
      expect(spec.route, m.rootRoute);
      expect(spec.sizes, {HomeBlockSize.small, HomeBlockSize.wide});
      expect(spec.allowIcon, isTrue);
      expect(spec.title(_l10n), isNotEmpty);
    }
    expect(kHomeRegisteredWidgetIds, registry.keys.toSet());
  });

  test('today disallows icon', () {
    final today = homeWidgetRegistry(_l10n)[kTodayBlockId]!;
    expect(today.allowIcon, isFalse);
    expect(today.module, isNull);
    expect(today.route, isNull);
    expect(today.sizes, {HomeBlockSize.small, HomeBlockSize.wide});
    expect(today.hue, kTodayBlockHue);
  });

  test('legacy ids are wide-only', () {
    final registry = homeWidgetRegistry(_l10n);
    expect(kHomeLegacyWidgetIds, hasLength(13));
    for (final id in kHomeLegacyWidgetIds) {
      final spec = registry[id];
      expect(spec, isNotNull, reason: id);
      expect(spec!.sizes, {HomeBlockSize.wide}, reason: id);
      expect(spec.allowIcon, isFalse, reason: id);
      expect(spec.isLegacy, isTrue);
      expect(spec.rows, inInclusiveRange(2, 3));
      expect(spec.title(_l10n), isNotEmpty);
      // Owner-prefixed, so `visibleHome` hides it with its module.
      final owner = HoomiModule.fromId(id.split('.').first);
      expect(owner, isNotNull, reason: id);
      expect(spec.module, owner, reason: id);
    }
    expect(registry[kTodayBlockId]!.isLegacy, isFalse);
  });

  testWidgets('food small body shows count from provider', (tester) async {
    final now = DateTime.now();
    // The count is the server total, not the names fetched.
    await _pumpBody(tester, HoomiModule.food.id, HomeBlockSize.small, [
      _foodOverride(7, [
        _food('1', 'Milk', now.subtract(const Duration(days: 1))),
        _food('2', 'Spinach', now.add(const Duration(days: 2))),
      ]),
    ]);
    expect(find.text('7 foods'), findsOneWidget);
    expect(find.text('need to be used soon'), findsOneWidget);
    // Small shows a single pill: the soonest (expired) one.
    expect(find.textContaining('Milk'), findsOneWidget);
    expect(find.textContaining('Spinach'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('food wide body shows up to 4 pills', (tester) async {
    final now = DateTime.now();
    await _pumpBody(tester, HoomiModule.food.id, HomeBlockSize.wide, [
      _foodOverride(9, [
        for (var i = 0; i < 6; i++)
          _food('$i', 'Food$i', now.add(Duration(days: i))),
      ]),
    ]);
    expect(find.textContaining('Food3'), findsOneWidget);
    expect(find.textContaining('Food4'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('expenses body respects privacy mode', (tester) async {
    // A hidden-amount transaction is in the data; the Home body shows only
    // the month aggregate (aggregates are never masked, like the old
    // expenses section) and never a single transaction's amount.
    final data = _expensesData(
      [_budget('all', limit: 1800, spent: 1284)],
      recent: const [
        TransactionOut(
          id: 'tx',
          type: TransactionType.expense,
          accountId: 'a',
          amount: '4242',
          hideAmount: true,
        ),
      ],
    );
    for (final size in HomeBlockSize.values) {
      await _pumpBody(tester, HoomiModule.expenses.id, size, [
        expensesDashboardRawProvider.overrideWith((ref) async => data),
      ]);
      expect(find.textContaining('1,284'), findsOneWidget);
      expect(find.textContaining('42.42'), findsNothing);
      expect(find.textContaining('516'), findsOneWidget); // left
      expect(
        find.text(
          size == HomeBlockSize.wide
              ? 'spent of €1,800.00 this month'
              : 'spent this month',
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('loading and error stay inside the block', (tester) async {
    await _pumpBody(tester, HoomiModule.food.id, HomeBlockSize.small, [
      attentionFoodProvider.overrideWith(
        (ref) => Future.error(StateError('boom')),
      ),
    ]);
    await tester.pump();
    expect(find.text(_l10n.homeWidgetLoadError), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('today wide shows the first 2 rows, small the count', (
    tester,
  ) async {
    AttentionItem item(String id) => AttentionItem(
      id: id,
      module: HoomiModule.food,
      title: 'Title $id',
      subtitle: 'Sub $id',
      actionLabel: 'Open',
      kind: AttentionKind.navigate,
      due: DateTime(2026, 10, 20),
      overdue: false,
    );
    final override = todayAttentionProvider.overrideWith(
      (ref) async => [item('a'), item('b'), item('c')],
    );
    await _pumpBody(tester, kTodayBlockId, HomeBlockSize.wide, [override]);
    expect(find.text('Title a'), findsOneWidget);
    expect(find.text('Title b'), findsOneWidget);
    expect(find.text('Title c'), findsNothing);
    expect(tester.takeException(), isNull);

    await _pumpBody(tester, kTodayBlockId, HomeBlockSize.small, [override]);
    expect(find.text('3 things'), findsOneWidget);
    expect(find.text('Title a'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('homeMonthBudget', () {
    test('the overall monthly budget wins over category budgets', () {
      final plan = homeMonthBudget(
        _expensesData([
          _budget('food', categoryId: 'c1', limit: 400, spent: 100),
          _budget('all', limit: 1800, spent: 1284),
          _budget('fun', categoryId: 'c2', limit: 200, spent: 50),
        ]),
        DateTime.now(),
      );
      expect(plan, (limit: 1800.0, spent: 1284.0));
    });

    test('without one, monthly category budgets are summed', () {
      final plan = homeMonthBudget(
        _expensesData([
          _budget('food', categoryId: 'c1', limit: 400, spent: 100),
          _budget('fun', categoryId: 'c2', limit: 200, spent: 50),
          // Not monthly / not this period: ignored.
          _budget('year', cycle: RepeatCycle.yearly, limit: 9000),
          _budget('old', limit: 5000, current: false),
        ]),
        DateTime.now(),
      );
      expect(plan, (limit: 600.0, spent: 150.0));
    });

    test('no monthly budget → null', () {
      expect(homeMonthBudget(_expensesData([]), DateTime.now()), isNull);
    });
  });

  testWidgets('bodies fit their small block at 2× text', (tester) async {
    final now = DateTime.now();
    final cases = <(String, List<Override>)>[
      (
        HoomiModule.food.id,
        [
          _foodOverride(12, [_food('1', 'A very long food name indeed', now)]),
        ],
      ),
      (
        HoomiModule.expenses.id,
        [
          expensesDashboardRawProvider.overrideWith(
            (ref) async =>
                _expensesData([_budget('all', limit: 1800, spent: 1284)]),
          ),
        ],
      ),
      (
        HoomiModule.food.id,
        [
          attentionFoodProvider.overrideWith(
            (ref) => Future.error(StateError('boom')),
          ),
        ],
      ),
    ];
    for (final (id, overrides) in cases) {
      await _pumpBody(tester, id, HomeBlockSize.small, overrides, textScale: 2);
      await tester.pump();
      expect(tester.takeException(), isNull, reason: id);
    }
  });

  testWidgets('modules without a figure show Open + description', (
    tester,
  ) async {
    await _pumpBody(tester, HoomiModule.tags.id, HomeBlockSize.small, []);
    expect(find.text(_l10n.homeWidgetOpen), findsOneWidget);
    expect(find.text(HoomiModule.tags.description(_l10n)), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('reports.overview is hidden with Reports', () {
    final layout = defaultShellLayout().copyWith(
      home: [HomeBlock.widget('reports.overview', HomeBlockSize.wide)],
    );
    List<String> ids(Set<String> usable) => [
      for (final b in visibleHome(layout, usable, kHomeRegisteredWidgetIds))
        b.id,
    ];
    expect(ids(const {'inventory'}), isEmpty);
    expect(ids(const {'inventory', 'reports'}), ['reports.overview']);
  });

  testWidgets('premium module body sits behind a lock without the tier', (
    tester,
  ) async {
    // `isPremium` includes `Env.paymentsEnabled`; while that is const false
    // no module is premium and every body renders ungated.
    if (!Env.paymentsEnabled) {
      for (final m in HoomiModule.values) {
        expect(m.isPremium, isFalse, reason: m.id);
      }
    }
    // The gate itself, forced on, over a free subscription.
    Future<void> pump({required bool premium, bool loading = false}) =>
        tester.pumpWidget(
          ProviderScope(
            key: UniqueKey(),
            overrides: [
              subscriptionStatusNotifierProvider.overrideWith(
                (ref) => loading
                    ? _LoadingSubscriptionStatusNotifier()
                    : _FreeSubscriptionStatusNotifier(),
              ),
            ],
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: Center(
                  child: SizedBox.fromSize(
                    size: _smallBody,
                    child: Builder(
                      builder: (context) => homePremiumGate(
                        context,
                        HoomiModule.expenses,
                        const Text('body'),
                        premium: premium,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );

    await pump(premium: true);
    expect(find.byType(SubscriptionGuard), findsOneWidget);
    // `hasAccess` is always true while payments are off, so the locked
    // state is only reachable with them on.
    if (Env.paymentsEnabled) {
      expect(find.byIcon(Icons.lock), findsOneWidget);
    } else {
      expect(find.text('body'), findsOneWidget);
    }
    // Compact either way: the overlay form keeps the block's size, never
    // the full upgrade card.
    expect(find.text(_l10n.payGuardUpgrade), findsNothing);
    expect(tester.getSize(find.byType(SubscriptionGuard)), _smallBody);
    expect(tester.takeException(), isNull);

    // While the status loads, the body stays in place under the overlay
    // (not the full-size LoadingView).
    await pump(premium: true, loading: true);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('body'), findsOneWidget);
    expect(tester.getSize(find.byType(SubscriptionGuard)), _smallBody);
    expect(tester.takeException(), isNull);

    await pump(premium: false);
    expect(find.byType(SubscriptionGuard), findsNothing);
    expect(find.text('body'), findsOneWidget);
  });
}
