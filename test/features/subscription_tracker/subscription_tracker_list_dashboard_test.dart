import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/filter_controls.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_list_controller.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_stats_provider.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_dashboard_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_list_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/monthly_expense_chart.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_card.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_grid_card.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_list_enums.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_table_view.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_tracker_stats_grid.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_tracker_widget.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

// ─── Fakes ────────────────────────────────────────────────────────────────────

class _FakeRepository extends Fake implements SubscriptionTrackerRepository {
  _FakeRepository(this.items);

  final List<TrackedSubscriptionOut> items;
  final List<SubscriptionListQuery> queries = [];

  @override
  Future<PaginatedSubscriptions> fetchSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async {
    queries.add(query);
    // Emulates the server's `search` (name/provider, case-insensitive).
    final term = query.search?.trim().toLowerCase() ?? '';
    final data = items
        .where(
          (s) =>
              term.isEmpty ||
              s.name.toLowerCase().contains(term) ||
              s.provider.toLowerCase().contains(term),
        )
        .where((s) => query.category == null || s.category == query.category)
        .where(
          (s) =>
              query.active == null || (s.cancelledAt == null) == query.active,
        )
        .toList();
    return PaginatedSubscriptions(data: data, total: data.length);
  }

  @override
  Future<List<String>> fetchCategories({CancelToken? cancelToken}) async =>
      items.map((s) => s.category).toSet().toList();
}

TrackedSubscriptionOut _sub({
  required String id,
  required String name,
  String category = 'streaming',
  double amount = 12.5,
  String currency = 'EUR',
  String cycle = 'monthly',
  DateTime? next,
  bool paused = false,
  DateTime? cancelledAt,
  String provider = '',
}) {
  return TrackedSubscriptionOut(
    id: id,
    name: name,
    provider: provider,
    category: category,
    amount: amount,
    currency: currency,
    billingCycle: cycle,
    nextBilling: next ?? DateTime(2026, 11, 3),
    startedAt: DateTime(2025, 1, 1),
    isPaused: paused,
    cancelledAt: cancelledAt,
  );
}

final _longName =
    'Versicherungsgesellschaftsmitgliedschaft Familienpaket Premium Plus';

List<TrackedSubscriptionOut> _fixtures() => [
  _sub(
    id: 'a',
    name: _longName,
    category: 'insurance',
    amount: 123456.78,
    cycle: 'quarterly',
    provider: 'Allgemeine Versicherungsgesellschaft',
    next: DateTime(2026, 12, 24),
  ),
  _sub(id: 'b', name: 'Netflix', amount: 15.99, next: DateTime(2026, 10, 20)),
  _sub(
    id: 'c',
    name: 'Adobe',
    category: 'software',
    amount: 59.99,
    currency: 'USD',
    paused: true,
    next: DateTime(2026, 10, 15),
  ),
];

// ─── Harness ──────────────────────────────────────────────────────────────────

class _Config {
  const _Config(this.locale, this.textScale, this.brightness);
  final Locale locale;
  final double textScale;
  final Brightness brightness;
  @override
  String toString() =>
      '${locale.languageCode}@${textScale}x/${brightness.name}';
}

const _narrowConfigs = [
  _Config(Locale('ar'), 2, Brightness.dark),
  _Config(Locale('de'), 2, Brightness.light),
  _Config(Locale('en'), 1, Brightness.light),
];

Future<List<String>> _pumpRouted(
  WidgetTester tester, {
  required Widget Function() builder,
  List<Override> overrides = const [],
  _Config config = const _Config(Locale('en'), 1, Brightness.light),
  Size size = const Size(320, 640),
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final visited = <String>[];
  final router = GoRouter(
    initialLocation: '/root',
    routes: [
      GoRoute(path: '/root', builder: (context, state) => builder()),
      GoRoute(
        path: '/:rest(.*)',
        builder: (context, state) {
          visited.add(state.uri.path);
          return const Scaffold(body: SizedBox.shrink());
        },
      ),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        serverPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
        ...overrides,
      ],
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: config.brightness,
        ),
        locale: config.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(config.textScale)),
          child: child!,
        ),
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return visited;
}

/// Fails when a text is squeezed so narrow that words break letter by letter.
///
/// The paragraph must be at least [minWidth] wide, or as wide as its whole
/// single-line content when that is shorter (e.g. a two-digit number).
void _expectReadable(
  WidgetTester tester,
  Finder finder, {
  double minWidth = 96,
}) {
  expect(finder, findsWidgets);
  for (final element in finder.evaluate()) {
    final paragraph = element.renderObject;
    if (paragraph is! RenderParagraph) continue;
    final natural = paragraph.getMaxIntrinsicWidth(double.infinity);
    expect(
      paragraph.size.width,
      greaterThanOrEqualTo(math.min(minWidth, natural) - 0.5),
      reason:
          '"${paragraph.text.toPlainText()}" squeezed to '
          '${paragraph.size.width.toStringAsFixed(1)}px',
    );
  }
}

List<Override> _listOverrides(_FakeRepository repo) => [
  subscriptionTrackerRepositoryProvider.overrideWithValue(repo),
  subscriptionTrackerListControllerProvider.overrideWith(
    (ref) => SubscriptionTrackerListController(
      repository: repo,
      cancelToken: CancelToken(),
    )..load(),
  ),
];

SubscriptionTrackerStats _stats({bool multiCurrency = false}) {
  // Backend shape: no monthlyTotal / yearlyTotal, per-currency totals only.
  return SubscriptionTrackerStats.fromJson({
    'lastMonthTotal': 30,
    'activeCount': 3,
    'cancelledCount': 1,
    'byCategory': [
      {'category': 'insurance', 'monthlyTotal': 41152.26, 'count': 1},
      {'category': 'streaming', 'monthlyTotal': 15.99, 'count': 1},
    ],
    'byCurrency': [
      {'currency': 'EUR', 'monthlyTotal': 41168.25, 'count': 2},
      if (multiCurrency) {'currency': 'USD', 'monthlyTotal': 59.99, 'count': 1},
    ],
  });
}

List<Override> _dashboardOverrides({
  required Future<SubscriptionTrackerStats> Function() stats,
  required Future<List<TrackedSubscriptionOut>> Function() upcoming,
}) => [
  subscriptionTrackerStatsProvider.overrideWith((ref) => stats()),
  subscriptionTrackerUpcomingProvider.overrideWith((ref) => upcoming()),
  subscriptionTrackerRootListProvider.overrideWith((ref) async => _fixtures()),
  ..._listOverrides(_FakeRepository(_fixtures())),
];

AppLocalizations _l10n(WidgetTester tester, Type screen) =>
    AppLocalizations.of(tester.element(find.byType(screen)))!;

// ─── Tests ────────────────────────────────────────────────────────────────────

void main() {
  group('narrow-width regressions (320dp)', () {
    for (final config in _narrowConfigs) {
      testWidgets('SubscriptionCard stays readable at $config', (tester) async {
        await _pumpRouted(
          tester,
          config: config,
          builder: () => Scaffold(
            body: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                for (final s in _fixtures())
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SubscriptionCard(
                      subscription: s,
                      density: HoomiDensity.comfortable,
                      onTap: () {},
                    ),
                  ),
              ],
            ),
          ),
        );

        expect(tester.takeException(), isNull);
        _expectReadable(tester, find.textContaining('Netflix'));
        _expectReadable(tester, find.textContaining('Versicherungs'));
      });

      testWidgets('list screen toolbar stays readable at $config', (
        tester,
      ) async {
        final repo = _FakeRepository(_fixtures());
        await _pumpRouted(
          tester,
          config: config,
          overrides: _listOverrides(repo),
          builder: () => const SubscriptionTrackerListScreen(),
        );

        expect(tester.takeException(), isNull);
        final context = tester.element(
          find.byType(SubscriptionTrackerListScreen),
        );
        final l10n = AppLocalizations.of(context)!;
        _expectReadable(tester, find.text(l10n.subTrackerFilterTooltip));
        _expectReadable(
          tester,
          find.text(
            subscriptionSortLabel(l10n, SubscriptionSortKey.nextBilling),
          ),
        );
      });

      testWidgets('dashboard stays readable at $config', (tester) async {
        await _pumpRouted(
          tester,
          config: config,
          overrides: _dashboardOverrides(
            stats: () async => _stats(multiCurrency: true),
            upcoming: () async => _fixtures(),
          ),
          builder: () => const SubscriptionTrackerDashboardScreen(),
        );

        expect(tester.takeException(), isNull);
        final l10n = _l10n(tester, SubscriptionTrackerDashboardScreen);
        // Sections below the fold are built lazily: scroll to each first.
        Future<void> reveal(Finder finder) async {
          await tester.scrollUntilVisible(
            finder,
            200,
            scrollable: find.byType(Scrollable).first,
          );
          await tester.pumpAndSettle();
        }

        _expectReadable(
          tester,
          find.text(l10n.subsHeroLead, skipOffstage: false),
        );
        // Key totals are on the first screen, not pushed below the header.
        expect(find.text(l10n.subsHeroLead), findsOneWidget);
        // The module links are icon buttons now (design top-bar links).
        expect(find.byTooltip(l10n.subTrackerBudgetsTitle), findsOneWidget);
        await reveal(find.text(l10n.stListRenewingSoon));
        _expectReadable(
          tester,
          find.text(l10n.stListRenewingSoon, skipOffstage: false),
        );
        await reveal(find.text(l10n.subscriptionsAll));
        _expectReadable(
          tester,
          find.text(l10n.subscriptionsAll, skipOffstage: false),
        );
        _expectReadable(
          tester,
          find.text(l10n.subscriptionsViewAll, skipOffstage: false),
        );
      });

      testWidgets('table view keeps column minimum widths at $config', (
        tester,
      ) async {
        await _pumpRouted(
          tester,
          config: config,
          builder: () => Scaffold(
            body: SubscriptionTableView(
              subscriptions: _fixtures(),
              visibleColumns: SubscriptionTableColumn.values.toSet(),
              onTap: (_) {},
            ),
          ),
        );

        expect(tester.takeException(), isNull);
        final l10n = _l10n(tester, SubscriptionTableView);
        for (final column in SubscriptionTableColumn.values) {
          _expectReadable(
            tester,
            find.text(subscriptionColumnLabel(l10n, column)),
            minWidth: SubscriptionTableView.minColumnWidth(column) - 1,
          );
        }
        _expectReadable(tester, find.textContaining('Versicherungs'));
        // Wider than the phone: scrolls horizontally instead of squeezing.
        final scrollable = tester.state<ScrollableState>(
          find.descendant(
            of: find.byType(SubscriptionTableView),
            matching: find.byType(Scrollable),
          ),
        );
        expect(scrollable.position.maxScrollExtent, greaterThan(0));
      });

      testWidgets('grid, stats tiles and home widget fit at $config', (
        tester,
      ) async {
        await _pumpRouted(
          tester,
          config: config,
          overrides: [
            subscriptionTrackerStatsProvider.overrideWith(
              (ref) async => _stats(multiCurrency: true),
            ),
            subscriptionTrackerUpcomingProvider.overrideWith(
              (ref) async => _fixtures(),
            ),
          ],
          builder: () => Scaffold(
            body: Builder(
              builder: (context) => ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  const SubscriptionTrackerWidget(),
                  const SizedBox(height: 16),
                  SubscriptionTrackerStatsGrid(
                    stats: _stats(multiCurrency: true),
                    density: HoomiDensity.comfortable,
                    upcomingCount: 2,
                  ),
                  const SizedBox(height: 16),
                  for (final s in _fixtures())
                    SizedBox(
                      height: SubscriptionGridCard.extentFor(context),
                      child: SubscriptionGridCard(
                        subscription: s,
                        onTap: () {},
                      ),
                    ),
                  const SizedBox(height: 16),
                  MonthlyExpenseChart(
                    density: HoomiDensity.comfortable,
                    currency: 'EUR',
                    expenses: [
                      for (var m = 1; m <= 12; m++)
                        MonthlySpend(
                          month: '2026-${m.toString().padLeft(2, '0')}',
                          total: 10.0 * m,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );

        expect(tester.takeException(), isNull);
        final context = tester.element(find.byType(ListView));
        final l10n = AppLocalizations.of(context)!;
        _expectReadable(tester, find.text(l10n.subTrackerWidgetTitle));

        // At 2x text the home card is taller than the 640dp viewport, so
        // bring the stats grid on screen before checking its labels.
        await tester.ensureVisible(
          find.byType(SubscriptionTrackerStatsGrid, skipOffstage: false),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        _expectReadable(tester, find.text(l10n.subTrackerYearlyTotal));
      });
    }
  });

  group('list screen behaviour', () {
    Future<(List<String>, _FakeRepository)> pumpList(
      WidgetTester tester, {
      List<TrackedSubscriptionOut>? items,
      ServerPreferencesStore? prefs,
    }) async {
      final repo = _FakeRepository(items ?? _fixtures());
      final visited = await _pumpRouted(
        tester,
        size: const Size(400, 900),
        overrides: [
          ..._listOverrides(repo),
          if (prefs != null)
            serverPreferencesStoreProvider.overrideWithValue(prefs),
        ],
        builder: () => const SubscriptionTrackerListScreen(),
      );
      return (visited, repo);
    }

    List<String> visibleNames(WidgetTester tester) => tester
        .widgetList<SubscriptionCard>(find.byType(SubscriptionCard))
        .map((c) => c.subscription.name)
        .toList();

    testWidgets('search narrows results and clear-filters restores them', (
      tester,
    ) async {
      final (_, repo) = await pumpList(tester);
      expect(visibleNames(tester), ['Adobe', 'Netflix', _longName]);

      await tester.enterText(find.byType(TextField), 'net');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      expect(visibleNames(tester), ['Netflix']);
      expect(repo.queries.last.search, 'net');
      final l10n = _l10n(tester, SubscriptionTrackerListScreen);
      expect(find.text(l10n.stListResultCount(1)), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      // No-results state, distinct from the no-data state.
      expect(find.text(l10n.subTrackerNoMatchesTitle), findsOneWidget);
      expect(find.text(l10n.subscriptionsEmptyTitle), findsNothing);

      await tester.tap(find.text(l10n.subTrackerClearFilters).first);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      expect(visibleNames(tester), hasLength(3));
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty,
      );
    });

    testWidgets('filter sheet applies a server filter and shows the count', (
      tester,
    ) async {
      final (_, repo) = await pumpList(tester);
      final l10n = _l10n(tester, SubscriptionTrackerListScreen);

      await tester.tap(find.text(l10n.subTrackerFilterTooltip));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.subTrackerCategorySoftware).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.subTrackerApplyFilters));
      await tester.pumpAndSettle();

      expect(repo.queries.last.category, 'software');
      expect(visibleNames(tester), ['Adobe']);
      // Badge on the filter button shows one active filter.
      expect(
        find.descendant(
          of: find.byType(HoomiFilterButton),
          matching: find.text('1'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('sort choice is applied and restored on the next visit', (
      tester,
    ) async {
      final prefs = InMemoryServerStore();
      await pumpList(tester, prefs: prefs);
      final l10n = _l10n(tester, SubscriptionTrackerListScreen);

      await tester.tap(
        find.text(subscriptionSortLabel(l10n, SubscriptionSortKey.nextBilling)),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.subTrackerSortName).last);
      await tester.pumpAndSettle();
      expect(visibleNames(tester), ['Adobe', 'Netflix', _longName]);

      // Tapping the active key flips the direction.
      await tester.tap(find.text(l10n.subTrackerSortName));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.subTrackerSortName).last);
      await tester.pumpAndSettle();
      expect(visibleNames(tester), [_longName, 'Netflix', 'Adobe']);

      // A fresh screen restores the persisted sort.
      await tester.pumpWidget(const SizedBox.shrink());
      await pumpList(tester, prefs: prefs);
      expect(visibleNames(tester), [_longName, 'Netflix', 'Adobe']);
    });

    testWidgets('empty account shows add + import, tap opens detail', (
      tester,
    ) async {
      await pumpList(tester, items: const []);
      final l10n = _l10n(tester, SubscriptionTrackerListScreen);
      expect(find.text(l10n.subscriptionsEmptyTitle), findsOneWidget);
      expect(find.text(l10n.subTrackerImportTitle), findsOneWidget);
      // No toolbar on an empty account: nothing to search or filter.
      expect(find.byType(TextField), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      final (visited, _) = await pumpList(tester);
      await tester.tap(find.text('Netflix'));
      await tester.pumpAndSettle();
      expect(visited.last, '/subscription-tracker/b');
    });

    testWidgets('grid and table views render and navigate', (tester) async {
      final (visited, _) = await pumpList(tester);
      final l10n = _l10n(tester, SubscriptionTrackerListScreen);

      await tester.tap(find.byTooltip(l10n.subTrackerViewGrid));
      await tester.pumpAndSettle();
      expect(find.byType(SubscriptionGridCard), findsNWidgets(3));
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip(l10n.subTrackerViewTable));
      await tester.pumpAndSettle();
      expect(find.byType(SubscriptionTableView), findsOneWidget);
      expect(find.text(l10n.subTrackerColumns), findsOneWidget);
      await tester.tap(find.text('Adobe'));
      await tester.pumpAndSettle();
      expect(visited.last, '/subscription-tracker/c');
    });
  });

  group('dashboard states', () {
    testWidgets('first run explains the module and offers add + import', (
      tester,
    ) async {
      final visited = await _pumpRouted(
        tester,
        overrides: _dashboardOverrides(
          stats: () async => SubscriptionTrackerStats.fromJson(const {}),
          upcoming: () async => const [],
        ),
        builder: () => const SubscriptionTrackerDashboardScreen(),
      );
      final l10n = _l10n(tester, SubscriptionTrackerDashboardScreen);
      expect(find.text(l10n.stListDashboardEmptyBody), findsOneWidget);
      expect(find.text(l10n.subscriptionsAdd), findsOneWidget);
      await tester.ensureVisible(find.text(l10n.subTrackerImportTitle));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.subTrackerImportTitle));
      await tester.pumpAndSettle();
      expect(visited.last, '/subscription-tracker/import');
    });

    testWidgets('failure shows a retry that reloads', (tester) async {
      var calls = 0;
      await _pumpRouted(
        tester,
        overrides: _dashboardOverrides(
          stats: () async {
            calls++;
            if (calls == 1) throw Exception('offline');
            return _stats();
          },
          upcoming: () async {
            if (calls <= 1) throw Exception('offline');
            return const [];
          },
        ),
        builder: () => const SubscriptionTrackerDashboardScreen(),
      );
      final l10n = _l10n(tester, SubscriptionTrackerDashboardScreen);
      expect(find.text(l10n.subscriptionsErrorRefresh), findsOneWidget);

      await tester.tap(find.text(l10n.subscriptionsRefresh));
      await tester.pumpAndSettle();
      expect(find.text(l10n.subsHeroLead), findsOneWidget);
    });

    testWidgets('stats use the primary currency and every module link works', (
      tester,
    ) async {
      final visited = await _pumpRouted(
        tester,
        size: const Size(400, 1400),
        overrides: _dashboardOverrides(
          stats: () async => _stats(),
          upcoming: () async => _fixtures().take(1).toList(),
        ),
        builder: () => const SubscriptionTrackerDashboardScreen(),
      );
      final l10n = _l10n(tester, SubscriptionTrackerDashboardScreen);
      // 41,168.25 EUR monthly, ×12 yearly — never the old hard-coded 0.00.
      expect(find.textContaining('41,168.25'), findsOneWidget);
      expect(find.textContaining('494,019'), findsOneWidget);

      final links = {
        l10n.subscriptionsAll: '/subscription-tracker/all',
        l10n.subscriptionsExpenses: '/subscription-tracker/expenses',
        l10n.subTrackerBudgetsTitle: '/subscription-tracker/budgets',
        l10n.subTrackerImportTitle: '/subscription-tracker/import',
      };
      for (final entry in links.entries) {
        await tester.tap(find.byTooltip(entry.key));
        await tester.pumpAndSettle();
        expect(visited.last, entry.value, reason: entry.key);
        GoRouter.of(tester.element(find.byType(Scaffold).last)).pop();
        await tester.pumpAndSettle();
      }
    });
  });

  group('helpers', () {
    test('sortSubscriptions orders by key and direction', () {
      final items = _fixtures();
      List<String> names(SubscriptionSortKey key, bool asc) =>
          sortSubscriptions(
            items,
            key,
            ascending: asc,
          ).map((s) => s.id).toList();
      expect(names(SubscriptionSortKey.amount, true), ['b', 'c', 'a']);
      expect(names(SubscriptionSortKey.amount, false), ['a', 'c', 'b']);
      expect(names(SubscriptionSortKey.nextBilling, true), ['c', 'b', 'a']);
      expect(names(SubscriptionSortKey.status, true).last, 'c');
    });

    test('sort preference round-trips and tolerates junk', () {
      final decoded = decodeSubscriptionSort(
        encodeSubscriptionSort(SubscriptionSortKey.amount, false),
      );
      expect(decoded?.key, SubscriptionSortKey.amount);
      expect(decoded?.asc, isFalse);
      expect(decodeSubscriptionSort('nope:asc'), isNull);
      expect(decodeSubscriptionSort(null), isNull);
    });

    testWidgets('money and dates follow the locale', (tester) async {
      late String de;
      late String date;
      await _pumpRouted(
        tester,
        config: const _Config(Locale('de'), 1, Brightness.light),
        builder: () => Builder(
          builder: (context) {
            de = formatSubscriptionMoney(context, 1234.5, 'eur');
            date = formatSubscriptionDate(context, DateTime(2026, 10, 3));
            return const SizedBox.shrink();
          },
        ),
      );
      expect(de, '1.234,50\u00a0€');
      expect(date, contains('Okt'));
    });
  });
}
