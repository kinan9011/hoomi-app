import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/auth/is_owner_provider.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_list_controller.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_stats_provider.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_budgets_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_create_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_dashboard_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_detail_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_expenses_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_import_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_list_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/pause_subscription_sheet.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_row.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ─── Fixtures ─────────────────────────────────────────────────────────────────

final _today = DateUtils.dateOnly(DateTime.now());

TrackedSubscriptionOut _sub(
  String id,
  String name, {
  double amount = 5,
  String cycle = 'monthly',
  int inDays = 20,
  String currency = 'EUR',
  String? paymentMethod,
  String? url,
}) {
  return TrackedSubscriptionOut(
    id: id,
    name: name,
    category: 'streaming',
    amount: amount,
    currency: currency,
    billingCycle: cycle,
    // Calendar days, not 24 h steps (DST-safe).
    nextBilling: DateTime(_today.year, _today.month, _today.day + inDays),
    startedAt: DateTime(2024, 3, 1),
    paymentMethod: paymentMethod,
    url: url,
  );
}

/// Server-shaped stats for [subs]: the backend normalises every cycle to a
/// month per currency (`normalizeToMonthly`, mirrored by
/// [subscriptionMonthlyAmount]).
SubscriptionTrackerStats _statsFor(List<TrackedSubscriptionOut> subs) {
  final monthly = <String, double>{};
  for (final s in subs) {
    monthly[s.currency] =
        (monthly[s.currency] ?? 0) +
        subscriptionMonthlyAmount(s.amount, s.billingCycle);
  }
  return SubscriptionTrackerStats.fromJson({
    'activeCount': subs.length,
    'cancelledCount': 0,
    'byCategory': const [],
    'byCurrency': [
      for (final e in monthly.entries)
        {'currency': e.key, 'monthlyTotal': e.value, 'count': 1},
    ],
  });
}

class _FakeRepo extends Fake implements SubscriptionTrackerRepository {
  _FakeRepo({List<TrackedSubscriptionOut>? items, this.detail})
    : items = items ?? const [];

  final List<TrackedSubscriptionOut> items;
  TrackedSubscriptionOut? detail;
  final cancelled = <String>[];

  @override
  Future<PaginatedSubscriptions> fetchSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async => PaginatedSubscriptions(data: items, total: items.length);

  @override
  Future<List<TrackedSubscriptionOut>> fetchAllSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async => items;

  @override
  Future<List<String>> fetchCategories({CancelToken? cancelToken}) async =>
      const ['streaming'];

  @override
  Future<List<ManagedCategory>> fetchManagedCategories({
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<TrackedSubscriptionOut> fetchSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async => detail!;

  @override
  Future<SubscriptionDetailInsights> fetchInsights(
    String id, {
    CancelToken? cancelToken,
  }) async => const SubscriptionDetailInsights(
    renewalForecast: SubscriptionRenewalForecast(
      monthlyAmount: 10,
      annualizedAmount: 120,
    ),
    paymentHealth: 'healthy',
  );

  @override
  Future<TrackedSubscriptionOut> cancelSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async {
    cancelled.add(id);
    return detail = detail!.copyWith(cancelledAt: DateTime(2026, 10, 1));
  }

  @override
  Future<List<MonthlySpend>> fetchMonthlyHistory({
    int months = 12,
    SubscriptionListQuery filter = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async => const [MonthlySpend(month: '2026-09', total: 52.5)];

  @override
  Future<SubscriptionTrackerStats> fetchStats({
    CancelToken? cancelToken,
  }) async => _statsFor(items);

  @override
  Future<BudgetsStatusOut> fetchBudgets({CancelToken? cancelToken}) async =>
      const BudgetsStatusOut(
        budgets: [
          BudgetStatusOut(set: true, limit: 50, currency: 'EUR', spent: 20),
        ],
      );
}

class _FakeSettingsRepo extends Fake implements SettingsRepository {}

// ─── Harness ──────────────────────────────────────────────────────────────────

Future<List<String>> _pump(
  WidgetTester tester, {
  required String initial,
  required _FakeRepo repo,
  List<TrackedSubscriptionOut>? upcoming,
  bool owner = true,
  Set<String> usable = const {},
  Locale locale = const Locale('en'),
  double textScale = 1,
  Size size = const Size(400, 900),
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  final visited = <String>[];
  Widget record(GoRouterState s) {
    visited.add(s.uri.path);
    return Scaffold(body: Text('page ${s.uri.path}'));
  }

  final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        builder: (_, _) => const Scaffold(body: Text('home')),
      ),
      GoRoute(
        path: '/subscription-tracker',
        builder: (_, _) => const SubscriptionTrackerDashboardScreen(),
      ),
      GoRoute(
        path: '/subscription-tracker/all',
        builder: (_, s) => initial == s.uri.path
            ? const SubscriptionTrackerListScreen()
            : record(s),
      ),
      GoRoute(
        path: '/subscription-tracker/create',
        builder: (_, s) => initial == s.uri.path
            ? const SubscriptionTrackerCreateScreen()
            : record(s),
      ),
      GoRoute(
        path: '/subscription-tracker/budgets',
        builder: (_, s) => initial == s.uri.path
            ? const SubscriptionTrackerBudgetsScreen()
            : record(s),
      ),
      GoRoute(
        path: '/subscription-tracker/expenses',
        builder: (_, s) => initial == s.uri.path
            ? const SubscriptionTrackerExpensesScreen()
            : record(s),
      ),
      GoRoute(
        path: '/subscription-tracker/import',
        builder: (_, s) => initial == s.uri.path
            ? const SubscriptionTrackerImportScreen()
            : record(s),
      ),
      GoRoute(
        path: '/subscription-tracker/:id',
        builder: (_, s) => initial == s.uri.path
            ? SubscriptionTrackerDetailScreen(
                subscriptionId: s.pathParameters['id']!,
              )
            : record(s),
      ),
      GoRoute(path: '/:rest(.*)', builder: (_, s) => record(s)),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        serverPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
        subscriptionTrackerRepositoryProvider.overrideWithValue(repo),
        subscriptionTrackerListControllerProvider.overrideWith(
          (ref) => SubscriptionTrackerListController(
            repository: repo,
            cancelToken: CancelToken(),
          )..load(),
        ),
        if (upcoming != null)
          subscriptionTrackerUpcomingProvider.overrideWith(
            (ref) async => upcoming,
          ),
        isOwnerProvider.overrideWith((ref) async => owner),
        usableModulesProvider.overrideWithValue(usable),
        currenciesControllerProvider.overrideWith(
          (ref) => CurrenciesController(
            repository: _FakeSettingsRepo(),
            prefs: prefs,
          ),
        ),
      ],
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  router.push(initial);
  await tester.pumpAndSettle();
  return visited;
}

AppLocalizations _l10n(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(Scaffold).last))!;

List<String> _rowNames(WidgetTester tester, {required bool soon}) => tester
    .widgetList<SubscriptionRow>(find.byType(SubscriptionRow))
    .where((r) => r.soon == soon)
    .map((r) => r.subscription.name)
    .toList();

/// Taps an icon button by tooltip, or a labelled control (e.g. the HFab
/// pill) by its text.
Future<void> _tapLabel(WidgetTester tester, String label) async {
  final tip = find.byTooltip(label);
  await tester.tap(tip.evaluate().isNotEmpty ? tip.first : find.text(label));
  await tester.pumpAndSettle();
}

Future<void> _back(WidgetTester tester) async {
  GoRouter.of(tester.element(find.byType(Scaffold).last)).pop();
  await tester.pumpAndSettle();
}

// ─── Tests ────────────────────────────────────────────────────────────────────

void main() {
  group('subscriptions root', () {
    testWidgets('monthly total normalises yearly prices', (tester) async {
      final repo = _FakeRepo(
        items: [
          _sub('m', 'Music', amount: 5),
          _sub('i', 'Home insurance', amount: 120, cycle: 'yearly'),
        ],
      );
      await _pump(
        tester,
        initial: '/subscription-tracker',
        repo: repo,
        upcoming: const [],
      );
      final l10n = _l10n(tester);

      // 5 + 120 / 12 = 15 a month, never the raw 125.
      expect(find.textContaining('€15.00'), findsOneWidget);
      expect(find.textContaining('€125'), findsNothing);
      expect(find.text(l10n.subsHeroYearly('€180.00')), findsOneWidget);
      expect(find.text(l10n.subsHeroLead), findsOneWidget);
      expect(find.text(l10n.subsRegularPayments(2)), findsOneWidget);
      // Rows keep the price per cycle.
      expect(find.text('€120.00'), findsOneWidget);
      expect(find.text(l10n.subsPerYear), findsOneWidget);
      expect(find.text(l10n.subsPerMonth), findsWidgets);
    });

    testWidgets('renewing soon section lists ≤ 7 days', (tester) async {
      final phone = _sub('p', 'Phone plan', inDays: 3);
      final cloud = _sub('c', 'Cloud storage', inDays: 10);
      final music = _sub('m', 'Music', inDays: 20);
      await _pump(
        tester,
        initial: '/subscription-tracker',
        repo: _FakeRepo(items: [phone, cloud, music]),
        // A later payment from the server is still not "soon".
        upcoming: [phone, cloud],
      );
      final l10n = _l10n(tester);

      expect(find.text(l10n.stListRenewingSoon), findsOneWidget);
      expect(_rowNames(tester, soon: true), ['Phone plan']);
      expect(_rowNames(tester, soon: false), ['Cloud storage', 'Music']);
      // Warn pill with the date on the soon row only.
      final soonRow = find.byWidgetPredicate(
        (w) => w is SubscriptionRow && w.soon,
      );
      expect(
        find.descendant(of: soonRow, matching: find.byType(HPill)),
        findsOneWidget,
      );
    });

    testWidgets('calendar link opens subscription calendar', (tester) async {
      final visited = await _pump(
        tester,
        initial: '/subscription-tracker',
        repo: _FakeRepo(items: [_sub('m', 'Music')]),
        upcoming: const [],
        usable: {HoomiModule.calendar.id},
      );
      await tester.tap(find.byTooltip(_l10n(tester).subTrackerCalendarTitle));
      await tester.pumpAndSettle();
      // The module calendar route only redirects back here; renewals live in
      // the core calendar.
      expect(visited.last, '/calendar');
    });

    testWidgets('calendar link is hidden when Calendar is not usable', (
      tester,
    ) async {
      await _pump(
        tester,
        initial: '/subscription-tracker',
        repo: _FakeRepo(items: [_sub('m', 'Music')]),
        upcoming: const [],
        usable: {HoomiModule.expenses.id},
      );
      final l10n = _l10n(tester);
      expect(find.byTooltip(l10n.subTrackerCalendarTitle), findsNothing);
      // The other links stay.
      expect(find.byTooltip(l10n.subscriptionsAll), findsOneWidget);
    });

    testWidgets('renewing soon boundary: 7 days is soon, 8 is not', (
      tester,
    ) async {
      final now = DateTime.now();
      // Calendar days (not Duration adds), so a DST switch can't shift them.
      DateTime day(int n) => DateTime(now.year, now.month, now.day + n);
      final seven = _sub('s', 'Seven days').copyWith(nextBilling: day(7));
      final eight = _sub('e', 'Eight days').copyWith(nextBilling: day(8));
      await _pump(
        tester,
        initial: '/subscription-tracker',
        repo: _FakeRepo(items: [seven, eight]),
        upcoming: [seven, eight],
      );
      expect(_rowNames(tester, soon: true), ['Seven days']);
      expect(_rowNames(tester, soon: false), ['Eight days']);
    });

    testWidgets('keep-list: every root action still opens its screen', (
      tester,
    ) async {
      final visited = await _pump(
        tester,
        initial: '/subscription-tracker',
        repo: _FakeRepo(items: [_sub('p', 'Phone plan', inDays: 2)]),
        upcoming: [_sub('p', 'Phone plan', inDays: 2)],
      );
      final l10n = _l10n(tester);
      final links = {
        l10n.subscriptionsAll: '/subscription-tracker/all',
        l10n.subTrackerBudgetsTitle: '/subscription-tracker/budgets',
        l10n.subTrackerImportTitle: '/subscription-tracker/import',
        l10n.subscriptionsExpenses: '/subscription-tracker/expenses',
        l10n.subscriptionsAdd: '/subscription-tracker/create',
      };
      for (final entry in links.entries) {
        await _tapLabel(tester, entry.key);
        expect(visited.last, entry.value, reason: entry.key);
        await _back(tester);
      }
      await tester.tap(find.text('Phone plan'));
      await tester.pumpAndSettle();
      expect(visited.last, '/subscription-tracker/p');
      await _back(tester);
      // Pull to refresh is still there.
      expect(find.byType(RefreshIndicator), findsOneWidget);
    });

    testWidgets('keep-list: View all opens the full list', (tester) async {
      final visited = await _pump(
        tester,
        initial: '/subscription-tracker',
        repo: _FakeRepo(items: [_sub('m', 'Music')]),
        upcoming: const [],
      );
      final l10n = _l10n(tester);
      expect(find.text(l10n.subscriptionsNoUpcomingTitle), findsOneWidget);
      await tester.tap(find.text(l10n.subscriptionsViewAll));
      await tester.pumpAndSettle();
      expect(visited.last, '/subscription-tracker/all');
    });

    testWidgets('root fits 320 px at 2x text in German', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker',
        repo: _FakeRepo(
          items: [
            _sub('p', 'Versicherungsgesellschaft Premium', inDays: 1),
            _sub('m', 'Music', amount: 123456.78, cycle: 'quarterly'),
          ],
        ),
        upcoming: [_sub('p', 'Versicherungsgesellschaft Premium', inDays: 1)],
        locale: const Locale('de'),
        textScale: 2,
        size: const Size(320, 640),
      );
      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(
        find.text('Music'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });

  group('subscription detail', () {
    TrackedSubscriptionOut detail() => _sub(
      's1',
      'Video streaming',
      amount: 12.99,
      inDays: 1,
      paymentMethod: 'Joint account',
      url: 'https://example.com',
    );

    testWidgets('hero, next payment banner and facts follow the design', (
      tester,
    ) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/s1',
        repo: _FakeRepo(detail: detail()),
      );
      final l10n = _l10n(tester);
      expect(find.text('€12.99'), findsOneWidget);
      expect(find.text(l10n.subsEveryMonth), findsOneWidget);
      expect(find.byType(HBanner), findsOneWidget);
      expect(
        find.text(l10n.subsPaidFromBanner('Joint account')),
        findsOneWidget,
      );
      expect(find.text(l10n.subsFactYearly), findsOneWidget);
      expect(find.text('€120.00'), findsOneWidget);
      expect(find.text(l10n.subsFactPaidFrom), findsOneWidget);
      expect(find.text(l10n.subsFactStarted), findsOneWidget);
    });

    // D8: the design's "Remind me N days before" toggle needs a per-
    // subscription reminder setting; none exists (no reminder field on
    // TrackedSubscriptionOut / TrackedSubscriptionUpdate, `bulkReminder`
    // only logs a one-off "Reminder sent" activity). Omitted, see report.
    testWidgets('reminder toggle persists', (tester) async {}, skip: true);

    testWidgets('reminder toggle is omitted (D8: no reminder setting)', (
      tester,
    ) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/s1',
        repo: _FakeRepo(detail: detail()),
      );
      expect(find.byType(HToggle), findsNothing);
    });

    testWidgets('keep-list: owner actions on the detail', (tester) async {
      final repo = _FakeRepo(detail: detail());
      final visited = await _pump(
        tester,
        initial: '/subscription-tracker/s1',
        repo: repo,
        usable: {'expenses'},
      );
      final l10n = _l10n(tester);

      await tester.tap(find.byTooltip(l10n.subTrackerEditTooltip));
      await tester.pumpAndSettle();
      expect(visited.last, '/subscription-tracker/s1/edit');
      await _back(tester);

      await tester.tap(find.byTooltip(l10n.stFormMoreActions));
      await tester.pumpAndSettle();
      for (final label in [
        l10n.stFormOpenWebsite,
        l10n.subTrackerDocumentsHeader,
        l10n.subTrackerLogExpenseTooltip,
        l10n.subTrackerDelete,
      ]) {
        expect(find.text(label), findsWidgets, reason: label);
      }
      await tester.tap(find.text(l10n.subTrackerLogExpenseTooltip));
      await tester.pumpAndSettle();
      expect(visited.last, contains('/expenses'));
      await _back(tester);

      await tester.tap(find.text(l10n.subTrackerPause));
      await tester.pumpAndSettle();
      expect(find.byType(PauseSubscriptionSheet), findsOneWidget);
      await tester.tap(find.text(l10n.subTrackerDismiss));
      await tester.pumpAndSettle();

      // "I cancelled this" asks first, then marks it cancelled.
      await tester.tap(find.text(l10n.subsCancelledThis));
      await tester.pumpAndSettle();
      expect(repo.cancelled, isEmpty);
      await tester.tap(find.text(l10n.subTrackerCancelConfirmCta));
      await tester.pumpAndSettle();
      expect(repo.cancelled, ['s1']);
      expect(find.text(l10n.subTrackerReactivateButton), findsOneWidget);
    });

    testWidgets('detail fits 320 px at 2x text in Arabic', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/s1',
        repo: _FakeRepo(detail: detail()),
        locale: const Locale('ar'),
        textScale: 2,
        size: const Size(320, 640),
      );
      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(
        find.text(_l10n(tester).subsFactStarted),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });

  group('module screens keep their actions', () {
    testWidgets('all subscriptions: import, expenses and add', (tester) async {
      final visited = await _pump(
        tester,
        initial: '/subscription-tracker/all',
        repo: _FakeRepo(items: [_sub('m', 'Music')]),
      );
      final l10n = _l10n(tester);
      for (final entry in {
        l10n.subTrackerImportTitle: '/subscription-tracker/import',
        l10n.subTrackerExpensesTooltip: '/subscription-tracker/expenses',
        l10n.subTrackerAddSubscription: '/subscription-tracker/create',
      }.entries) {
        await _tapLabel(tester, entry.key);
        expect(visited.last, entry.value, reason: entry.key);
        await _back(tester);
      }
      expect(find.text(l10n.subTrackerFilterTooltip), findsOneWidget);
      expect(find.byTooltip(l10n.subTrackerViewGrid), findsOneWidget);
    });

    testWidgets('create: close, cancel and save stay', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/create',
        repo: _FakeRepo(),
      );
      final l10n = _l10n(tester);
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      expect(find.text(l10n.subTrackerSaveSubscription), findsOneWidget);
      expect(find.text(l10n.subTrackerDismiss), findsOneWidget);
    });

    testWidgets('budgets: clear all and add stay for owners', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/budgets',
        repo: _FakeRepo(),
      );
      final l10n = _l10n(tester);
      expect(find.byTooltip(l10n.stFormBudgetClearAll), findsOneWidget);
      expect(find.text(l10n.subTrackerBudgetAdd), findsOneWidget);
      await tester.tap(find.text('EUR').first);
      await tester.pumpAndSettle();
      expect(find.text(l10n.stFormBudgetDelete), findsOneWidget);
    });

    testWidgets('expenses: filter and export stay', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/expenses',
        repo: _FakeRepo(items: [_sub('m', 'Music')]),
      );
      final l10n = _l10n(tester);
      expect(find.byTooltip(l10n.subTrackerFilterTooltip), findsOneWidget);
      await tester.tap(find.byTooltip(l10n.subTrackerExportTooltip));
      await tester.pumpAndSettle();
      expect(find.text(l10n.subTrackerExportCsv), findsOneWidget);
      expect(find.text(l10n.subTrackerExportJson), findsOneWidget);
    });

    testWidgets('import: pick a CSV file stays', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/import',
        repo: _FakeRepo(),
      );
      final l10n = _l10n(tester);
      expect(find.text(l10n.subTrackerImportPickFile), findsWidgets);
    });
  });

  group('subscriptionDaysUntil', () {
    test('counts calendar days across the spring DST switch', () {
      // Europe: clocks go forward on 2026-03-29, so local midnights 7 days
      // apart are only 7 * 24 - 1 hours apart where DST applies.
      expect(
        subscriptionDaysUntil(
          DateTime(2026, 4, 1),
          now: DateTime(2026, 3, 25, 0, 30),
        ),
        7,
      );
      expect(
        subscriptionDaysUntil(
          DateTime(2026, 4, 2),
          now: DateTime(2026, 3, 25, 23, 59),
        ),
        8,
      );
    });

    test('counts calendar days across the autumn DST switch', () {
      expect(
        subscriptionDaysUntil(
          DateTime(2026, 10, 30),
          now: DateTime(2026, 10, 23, 23, 30),
        ),
        7,
      );
    });

    test('a UTC-midnight date counts by its calendar day', () {
      expect(
        subscriptionDaysUntil(
          DateTime.utc(2026, 4, 1),
          now: DateTime(2026, 3, 25, 23, 30),
        ),
        7,
      );
      expect(
        subscriptionDaysUntil(
          DateTime.utc(2026, 3, 24),
          now: DateTime(2026, 3, 25, 8),
        ),
        -1,
      );
    });
  });
}
