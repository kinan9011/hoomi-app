import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/auth/is_owner_provider.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_budgets_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_create_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_detail_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_expenses_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_import_screen.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/pause_subscription_sheet.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_form_utils.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_tracker_sheets.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ─── Fakes ────────────────────────────────────────────────────────────────────

TrackedSubscriptionOut _sub({
  String id = 'sub-1',
  String name = 'Streaming Premium Family',
  bool paused = false,
  bool cancelled = false,
  String? url = 'https://example.com',
  String billingCycle = 'monthly',
  int? customDays,
}) {
  return TrackedSubscriptionOut(
    id: id,
    name: name,
    provider: 'Example Media Group',
    url: url,
    category: 'streaming',
    amount: 12.5,
    currency: 'EUR',
    billingCycle: billingCycle,
    customDays: customDays,
    nextBilling: DateTime(2026, 11, 1),
    startedAt: DateTime(2025, 1, 1),
    isPaused: paused,
    pausedUntil: paused ? DateTime(2026, 12, 1) : null,
    cancelledAt: cancelled ? DateTime(2026, 9, 1) : null,
    paymentMethod: 'Visa 4242',
    contractDuration: 'yearly',
    notes: 'Shared with the family',
    tags: const ['family', 'tv'],
    visibility: SubscriptionVisibility.hidden,
  );
}

class _FakeRepo extends Fake implements SubscriptionTrackerRepository {
  _FakeRepo({TrackedSubscriptionOut? detail}) : detail = detail ?? _sub();

  TrackedSubscriptionOut detail;
  bool notFound = false;
  Object? updateError;
  final updates = <TrackedSubscriptionUpdate>[];
  final creates = <TrackedSubscriptionCreate>[];
  final deleted = <String>[];
  final savedBudgets = <List<BudgetSetInput>>[];
  List<BudgetStatusOut> budgets = const [
    BudgetStatusOut(
      set: true,
      limit: 50,
      currency: 'EUR',
      spent: 61.5,
      excludedCurrencies: ['USD'],
    ),
  ];

  @override
  Future<TrackedSubscriptionOut> fetchSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async {
    if (notFound) throw const NotFoundException(message: 'gone');
    return detail;
  }

  @override
  Future<SubscriptionDetailInsights> fetchInsights(
    String id, {
    CancelToken? cancelToken,
  }) async {
    return SubscriptionDetailInsights(
      renewalForecast: SubscriptionRenewalForecast(
        nextBilling: DateTime(2026, 11, 1),
        daysUntil: 20,
        monthlyAmount: 12.5,
        annualizedAmount: 150,
      ),
      paymentHealth: 'healthy',
      priceHistory: [
        SubscriptionPriceEventOut(
          id: 'p1',
          amount: 9.99,
          currency: 'EUR',
          createdAt: DateTime(2025, 1, 1),
        ),
      ],
    );
  }

  @override
  Future<TrackedSubscriptionOut> updateSubscription(
    String id,
    TrackedSubscriptionUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updates.add(request);
    if (updateError != null) throw updateError!;
    detail = detail.copyWith(
      name: request.name ?? detail.name,
      amount: request.amount ?? detail.amount,
    );
    return detail;
  }

  @override
  Future<TrackedSubscriptionOut> createSubscription(
    TrackedSubscriptionCreate request, {
    CancelToken? cancelToken,
  }) async {
    creates.add(request);
    return _sub(id: 'new-1', name: request.name);
  }

  @override
  Future<void> deleteSubscription(String id, {CancelToken? cancelToken}) async {
    deleted.add(id);
  }

  @override
  Future<PaginatedSubscriptions> fetchSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async => PaginatedSubscriptions(data: [detail], total: 1);

  @override
  Future<List<TrackedSubscriptionOut>> fetchAllSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async => [detail];

  @override
  Future<List<ManagedCategory>> fetchManagedCategories({
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<SubscriptionTrackerStats> fetchStats({
    CancelToken? cancelToken,
  }) async => const SubscriptionTrackerStats(
    byCurrency: [
      CurrencyTotal(currency: 'EUR', monthlyTotal: 41168.25, count: 2),
      CurrencyTotal(currency: 'USD', monthlyTotal: 59.99, count: 1),
    ],
  );

  @override
  Future<List<TrackedSubscriptionOut>> fetchUpcoming({
    int days = 7,
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<List<MonthlySpend>> fetchMonthlyHistory({
    int months = 12,
    SubscriptionListQuery filter = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async => const [
    MonthlySpend(month: '2026-08', total: 40),
    MonthlySpend(month: '2026-09', total: 52.5),
  ];

  @override
  Future<BudgetsStatusOut> fetchBudgets({CancelToken? cancelToken}) async =>
      BudgetsStatusOut(budgets: budgets);

  @override
  Future<BudgetsStatusOut> saveBudgets(
    List<BudgetSetInput> budgets, {
    CancelToken? cancelToken,
  }) async {
    savedBudgets.add(budgets);
    this.budgets = [
      for (final b in budgets)
        BudgetStatusOut(set: true, limit: b.monthlyLimit, currency: b.currency),
    ];
    return BudgetsStatusOut(budgets: this.budgets);
  }

  @override
  Future<List<SubscriptionDocumentOut>> fetchDocuments(
    String subscriptionId, {
    CancelToken? cancelToken,
  }) async => [
    SubscriptionDocumentOut(
      id: 'd1',
      title: 'Annual contract with a rather long descriptive title',
      documentType: 'contract',
      url: 'https://example.com/contract.pdf',
      documentDate: DateTime(2026, 1, 5),
    ),
  ];
}

class _FakeSettingsRepo extends Fake implements SettingsRepository {}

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

const _narrow = [
  _Config(Locale('ar'), 2, Brightness.dark),
  _Config(Locale('de'), 2, Brightness.light),
];

Future<List<String>> _pump(
  WidgetTester tester, {
  required String initial,
  required _FakeRepo repo,
  bool owner = true,
  _Config config = const _Config(Locale('en'), 1, Brightness.light),
  Size size = const Size(320, 640),
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  final visited = <String>[];
  final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        builder: (_, _) => const Scaffold(body: Text('home')),
      ),
      GoRoute(
        path: '/subscription-tracker/create',
        builder: (_, _) => const SubscriptionTrackerCreateScreen(),
      ),
      GoRoute(
        path: '/subscription-tracker/budgets',
        builder: (_, _) => const SubscriptionTrackerBudgetsScreen(),
      ),
      GoRoute(
        path: '/subscription-tracker/expenses',
        builder: (_, _) => const SubscriptionTrackerExpensesScreen(),
      ),
      GoRoute(
        path: '/subscription-tracker/import',
        builder: (_, _) => const SubscriptionTrackerImportScreen(),
      ),
      GoRoute(
        path: '/subscription-tracker/all',
        builder: (_, s) {
          visited.add(s.uri.path);
          return const Scaffold(body: Text('list'));
        },
      ),
      GoRoute(
        path: '/subscription-tracker/:id',
        builder: (_, s) {
          visited.add(s.uri.path);
          return SubscriptionTrackerDetailScreen(
            subscriptionId: s.pathParameters['id']!,
          );
        },
      ),
      GoRoute(
        path: '/subscription-tracker/:id/edit',
        builder: (_, s) => SubscriptionTrackerCreateScreen(
          subscriptionId: s.pathParameters['id']!,
        ),
      ),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        subscriptionTrackerRepositoryProvider.overrideWithValue(repo),
        isOwnerProvider.overrideWith((ref) async => owner),
        usableModulesProvider.overrideWithValue(const <String>{}),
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
  router.push(initial);
  await tester.pumpAndSettle();
  return visited;
}

AppLocalizations _l10n(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(Scaffold).last))!;

/// Fails when a text is squeezed so narrow that words break letter by letter:
/// the paragraph must be at least [minWidth] wide, or as wide as its whole
/// content when that is shorter.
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

// ─── Tests ────────────────────────────────────────────────────────────────────

void main() {
  group('form utils', () {
    test('parses localized amounts', () {
      expect(parseLocalizedAmount('12,5', locale: 'de'), 12.5);
      expect(parseLocalizedAmount('1.234,56', locale: 'de'), 1234.56);
      expect(parseLocalizedAmount('1.234', locale: 'de'), 1234);
      expect(parseLocalizedAmount('1,234.56', locale: 'en'), 1234.56);
      expect(parseLocalizedAmount('9.99', locale: 'en'), 9.99);
      expect(parseLocalizedAmount('12,5', locale: 'en'), 12.5);
      expect(parseLocalizedAmount('١٢٫٥', locale: 'ar'), 12.5);
      expect(parseLocalizedAmount(' 7 ', locale: 'en'), 7);
      expect(parseLocalizedAmount('abc', locale: 'en'), isNull);
      expect(parseLocalizedAmount('', locale: 'en'), isNull);
      expect(parseLocalizedAmount('1-2', locale: 'en'), isNull);
    });

    test('formats editable amounts with the locale separator', () {
      expect(formatEditableAmount(12.5, 'de'), '12,5');
      expect(formatEditableAmount(12.5, 'en'), '12.5');
      expect(formatEditableAmount(10, 'en'), '10');
    });

    test('normalizes website URLs', () {
      expect(normalizeWebsiteUrl('netflix.com'), 'https://netflix.com');
      expect(normalizeWebsiteUrl('http://a.b'), 'http://a.b');
      expect(normalizeWebsiteUrl('  '), '');
    });

    test('parses import dates and cycles', () {
      expect(parseImportDate('2026-11-01'), DateTime.utc(2026, 11, 1));
      expect(parseImportDate('01.11.2026'), DateTime.utc(2026, 11, 1));
      expect(parseImportDate('31.02.2026'), isNull);
      expect(parseImportDate('soon'), isNull);
      expect(normalizeImportCycle('Annual'), 'yearly');
      expect(normalizeImportCycle('monatlich'), 'monthly');
      expect(normalizeImportCycle('fortnightly'), isNull);
      expect(
        nextRenewalFrom(
          DateTime.utc(2026, 1, 15),
          'monthly',
          today: DateTime(2026, 3, 20),
        ),
        DateTime.utc(2026, 4, 15),
      );
    });
  });

  group('edit form', () {
    testWidgets('prefills every field in German and sends a partial update', (
      tester,
    ) async {
      final repo = _FakeRepo();
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1/edit',
        repo: repo,
        config: const _Config(Locale('de'), 1, Brightness.light),
        size: const Size(800, 1400),
      );
      expect(tester.takeException(), isNull);

      // Essentials and the auto-expanded "More details" are prefilled.
      expect(find.text('Streaming Premium Family'), findsOneWidget);
      expect(find.text('12,5'), findsOneWidget);
      expect(find.text('Example Media Group'), findsOneWidget);
      expect(find.text('https://example.com'), findsOneWidget);
      expect(find.text('Visa 4242'), findsOneWidget);
      expect(find.text('Shared with the family'), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('stForm.amount')),
        '15,75',
      );
      await tester.enterText(find.byKey(const ValueKey('stForm.url')), '');
      await tester.tap(find.text(_l10n(tester).subTrackerSaveSubscription));
      await tester.pumpAndSettle();

      expect(repo.updates, hasLength(1));
      final req = repo.updates.single;
      expect(req.amount, 15.75);
      expect(req.currency, 'EUR');
      expect(req.clearUrl, isTrue);
      expect(req.url, isNull);
      // Tags round-trip; the icon was never set so none is sent or cleared.
      expect(req.tags, ['family', 'tv']);
      expect(req.icon, isNull);
      expect(req.clearIcon, isNull);
      // Fields the form does not show are never sent (PATCH semantics).
      expect(req.visibility, isNull);
      // Unchanged dates are not re-sent.
      expect(req.nextBilling, isNull);
      expect(req.startedAt, isNull);
      expect(tester.takeException(), isNull);
      // Saved: the form closed.
      expect(find.byKey(const ValueKey('stForm.amount')), findsNothing);
    });

    testWidgets('edits icon and tags, clears the icon', (tester) async {
      final repo = _FakeRepo(
        detail: _sub().copyWith(icon: 'https://example.com/logo.png'),
      );
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1/edit',
        repo: repo,
        size: const Size(800, 1600),
      );
      expect(find.text('https://example.com/logo.png'), findsOneWidget);
      expect(find.widgetWithText(InputChip, 'family'), findsOneWidget);

      await tester.enterText(find.byKey(const ValueKey('stForm.icon')), '');
      await tester.tap(find.byTooltip(_l10n(tester).stFormRemoveTag('tv')));

      await tester.enterText(
        find.byKey(const ValueKey('stForm.tags')),
        'Music, FAMILY,',
      );
      await tester.pump();
      await tester.tap(find.text(_l10n(tester).subTrackerSaveSubscription));
      await tester.pumpAndSettle();

      final req = repo.updates.single;
      expect(req.icon, isNull);
      expect(req.clearIcon, isTrue);
      // "FAMILY" is a case-insensitive duplicate; "tv" was removed.
      expect(req.tags, ['family', 'Music']);
    });

    testWidgets('rejects an invalid icon URL', (tester) async {
      final repo = _FakeRepo();
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1/edit',
        repo: repo,
        size: const Size(800, 1600),
      );
      await tester.enterText(
        find.byKey(const ValueKey('stForm.icon')),
        'ftp://example.com/x.png',
      );
      await tester.tap(find.text(_l10n(tester).subTrackerSaveSubscription));
      await tester.pumpAndSettle();
      expect(repo.updates, isEmpty);
      expect(find.text(_l10n(tester).subTrackerUrlInvalid), findsOneWidget);
    });

    testWidgets('prefills when opened from the already loaded detail', (
      tester,
    ) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1',
        repo: _FakeRepo(),
        size: const Size(800, 1400),
      );
      await tester.tap(find.byTooltip(_l10n(tester).subTrackerEditTooltip));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Streaming Premium Family'), findsOneWidget);
      expect(find.text('12.5'), findsOneWidget);
    });

    testWidgets('rejects a non-positive amount and keeps the form open', (
      tester,
    ) async {
      final repo = _FakeRepo();
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1/edit',
        repo: repo,
        size: const Size(800, 1400),
      );
      await tester.enterText(find.byKey(const ValueKey('stForm.amount')), '0');
      await tester.enterText(find.byKey(const ValueKey('stForm.name')), ' ');
      await tester.tap(find.text(_l10n(tester).subTrackerSaveSubscription));
      await tester.pumpAndSettle();

      expect(repo.updates, isEmpty);
      expect(find.text(_l10n(tester).stFormAmountInvalid), findsOneWidget);
      expect(find.text(_l10n(tester).subTrackerErrorRequired), findsOneWidget);
    });

    testWidgets('custom cycle requires an interval in days', (tester) async {
      final repo = _FakeRepo();
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1/edit',
        repo: repo,
        size: const Size(800, 1400),
      );
      final l10n = _l10n(tester);
      await tester.tap(find.byKey(const ValueKey('stForm.cycle')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.subTrackerCycleCustom).last);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('stForm.customDays')), findsOneWidget);

      await tester.tap(find.text(l10n.subTrackerSaveSubscription));
      await tester.pumpAndSettle();
      expect(repo.updates, isEmpty);
      expect(find.text(l10n.stFormCustomDaysInvalid), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('stForm.customDays')),
        '45',
      );
      await tester.tap(find.text(l10n.subTrackerSaveSubscription));
      await tester.pumpAndSettle();
      expect(repo.updates.single.billingCycle, 'custom');
      expect(repo.updates.single.customDays, 45);
    });

    testWidgets('server error keeps the form open and shows a message', (
      tester,
    ) async {
      final repo = _FakeRepo()
        ..updateError = const ForbiddenException(message: 'no');
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1/edit',
        repo: repo,
        size: const Size(800, 1400),
      );
      await tester.enterText(find.byKey(const ValueKey('stForm.name')), 'X');
      await tester.tap(find.text(_l10n(tester).subTrackerSaveSubscription));
      await tester.pumpAndSettle();
      expect(find.text(_l10n(tester).stFormNoPermission), findsOneWidget);
      expect(find.byKey(const ValueKey('stForm.name')), findsOneWidget);
    });

    testWidgets('unsaved changes ask before leaving', (tester) async {
      final repo = _FakeRepo();
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1/edit',
        repo: repo,
        size: const Size(800, 1400),
      );
      final l10n = _l10n(tester);
      await tester.enterText(
        find.byKey(const ValueKey('stForm.name')),
        'Renamed',
      );
      await tester.pump();
      await tester.tap(find.byIcon(Icons.close_rounded).first);
      await tester.pumpAndSettle();
      expect(find.text(l10n.stFormDiscardTitle), findsOneWidget);

      await tester.tap(find.text(l10n.stFormKeepEditing));
      await tester.pumpAndSettle();
      expect(find.text('Renamed'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close_rounded).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.stFormDiscard));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('stForm.name')), findsNothing);
      expect(repo.updates, isEmpty);
    });

    testWidgets('a pristine form closes without asking', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1/edit',
        repo: _FakeRepo(),
      );
      await tester.tap(find.byIcon(Icons.close_rounded).first);
      await tester.pumpAndSettle();
      expect(find.text(_l10n(tester).stFormDiscardTitle), findsNothing);
      expect(find.byKey(const ValueKey('stForm.name')), findsNothing);
    });
  });

  group('create form', () {
    testWidgets('starts short: optional details are collapsed', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/create',
        repo: _FakeRepo(),
      );
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('stForm.name')), findsOneWidget);
      expect(find.byKey(const ValueKey('stForm.url')), findsNothing);

      await tester.ensureVisible(
        find.byKey(const ValueKey('stForm.moreDetails')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('stForm.moreDetails')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('stForm.url')), findsOneWidget);
    });

    testWidgets('empty submit shows required errors and sends nothing', (
      tester,
    ) async {
      final repo = _FakeRepo();
      await _pump(
        tester,
        initial: '/subscription-tracker/create',
        repo: repo,
        size: const Size(800, 1400),
      );
      await tester.tap(find.text(_l10n(tester).subTrackerSaveSubscription));
      await tester.pumpAndSettle();
      expect(repo.creates, isEmpty);
      expect(
        find.text(_l10n(tester).subTrackerErrorRequired),
        findsAtLeastNWidgets(3),
      );
    });
  });

  group('detail', () {
    testWidgets('owner sees edit, overflow and lifecycle actions', (
      tester,
    ) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1',
        repo: _FakeRepo(),
        size: const Size(800, 1400),
      );
      final l10n = _l10n(tester);
      expect(find.byTooltip(l10n.subTrackerEditTooltip), findsOneWidget);
      expect(find.text(l10n.subTrackerPause), findsOneWidget);
      expect(find.text(l10n.subsCancelledThis), findsOneWidget);
      expect(find.text(l10n.stFormOpenWebsite), findsOneWidget);
    });

    testWidgets('paused subscriptions offer resume, cancelled reactivate', (
      tester,
    ) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1',
        repo: _FakeRepo(detail: _sub(paused: true)),
        size: const Size(800, 1400),
      );
      var l10n = _l10n(tester);
      expect(find.text(l10n.subTrackerResumeButton), findsOneWidget);
      expect(find.text(l10n.subTrackerPause), findsNothing);
      expect(find.textContaining('2026'), findsWidgets);

      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1',
        repo: _FakeRepo(detail: _sub(cancelled: true)),
        size: const Size(800, 1400),
      );
      l10n = _l10n(tester);
      expect(find.text(l10n.subTrackerReactivateButton), findsOneWidget);
      expect(find.text(l10n.subsCancelledThis), findsNothing);
    });

    testWidgets('non-owners get a read-only page', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1',
        repo: _FakeRepo(),
        owner: false,
        size: const Size(800, 1400),
      );
      final l10n = _l10n(tester);
      expect(find.byTooltip(l10n.subTrackerEditTooltip), findsNothing);
      expect(find.text(l10n.subTrackerPause), findsNothing);
    });

    testWidgets('delete asks for confirmation, then leaves the page', (
      tester,
    ) async {
      final repo = _FakeRepo();
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1',
        repo: repo,
        size: const Size(800, 1400),
      );
      final l10n = _l10n(tester);
      await tester.tap(find.byTooltip(l10n.stFormMoreActions));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.subTrackerDelete).last);
      await tester.pumpAndSettle();
      expect(repo.deleted, isEmpty, reason: 'nothing before confirming');

      await tester.tap(find.text(l10n.subTrackerDelete).last);
      await tester.pumpAndSettle();
      expect(repo.deleted, ['sub-1']);
      expect(find.text('home'), findsOneWidget);
      expect(find.text(l10n.subTrackerDeletedSuccess), findsOneWidget);
    });

    testWidgets('custom cycle shows its interval', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1',
        repo: _FakeRepo(detail: _sub(billingCycle: 'custom', customDays: 10)),
        size: const Size(800, 1400),
      );
      expect(find.text(_l10n(tester).stFormEveryDays(10)), findsOneWidget);
    });

    testWidgets('not-found keeps an app bar and a way back', (tester) async {
      await _pump(
        tester,
        initial: '/subscription-tracker/sub-1',
        repo: _FakeRepo()..notFound = true,
      );
      final l10n = _l10n(tester);
      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.text(l10n.stFormNotFoundTitle), findsOneWidget);
      await tester.tap(find.text(l10n.stFormBackToList));
      await tester.pumpAndSettle();
      expect(find.text('list'), findsOneWidget);
    });
  });

  group('budgets', () {
    testWidgets('remove one budget keeps the others', (tester) async {
      final repo = _FakeRepo()
        ..budgets = const [
          BudgetStatusOut(set: true, limit: 50, currency: 'EUR', spent: 10),
          BudgetStatusOut(set: true, limit: 80, currency: 'USD', spent: 20),
        ];
      await _pump(
        tester,
        initial: '/subscription-tracker/budgets',
        repo: repo,
        size: const Size(800, 1400),
      );
      final l10n = _l10n(tester);
      await tester.tap(find.text('EUR').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.stFormBudgetDelete));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.stFormBudgetDelete).last);
      await tester.pumpAndSettle();

      expect(repo.savedBudgets, hasLength(1));
      expect(repo.savedBudgets.single.map((b) => b.currency), ['USD']);
      expect(find.text(l10n.stFormBudgetRemoved), findsOneWidget);
    });
  });

  // ─── Narrow / large text / RTL regression ──────────────────────────────────

  for (final config in _narrow) {
    group('320dp $config', () {
      testWidgets('edit form', (tester) async {
        await _pump(
          tester,
          initial: '/subscription-tracker/sub-1/edit',
          repo: _FakeRepo(),
          config: config,
        );
        expect(tester.takeException(), isNull);
        final l10n = _l10n(tester);
        _expectReadable(tester, find.text(l10n.stFormEssentials));
        _expectReadable(tester, find.text(l10n.subTrackerSaveSubscription));
        _expectReadable(tester, find.text(l10n.subTrackerDismiss));
      });

      testWidgets('detail', (tester) async {
        await _pump(
          tester,
          initial: '/subscription-tracker/sub-1',
          repo: _FakeRepo(),
          config: config,
        );
        expect(tester.takeException(), isNull);
        final l10n = _l10n(tester);
        _expectReadable(tester, find.text('Streaming Premium Family').last);
        _expectReadable(tester, find.text(l10n.subTrackerStatusActive));
        _expectReadable(tester, find.text(l10n.subTrackerPause));
        _expectReadable(tester, find.text(l10n.subsCancelledThis));

        await tester.scrollUntilVisible(
          find.text(l10n.subsFactPaidFrom),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(tester.takeException(), isNull);
        _expectReadable(tester, find.text(l10n.subsFactPaidFrom));
        _expectReadable(tester, find.text('Visa 4242'));
      });

      testWidgets('pause and documents sheets', (tester) async {
        await _pump(
          tester,
          initial: '/subscription-tracker/sub-1',
          repo: _FakeRepo(),
          config: config,
        );
        final l10n = _l10n(tester);
        await tester.tap(find.text(l10n.subTrackerPause));
        await tester.pumpAndSettle();
        expect(find.byType(PauseSubscriptionSheet), findsOneWidget);
        expect(tester.takeException(), isNull);
        _expectReadable(tester, find.text(l10n.subTrackerPauseCta));
        _expectReadable(tester, find.text(l10n.subTrackerDismiss));
        // At 200% text the content scrolls, but the actions stay on screen.
        expect(
          find
              .descendant(
                of: find.byType(HButton),
                matching: find.text(l10n.subTrackerPauseCta),
              )
              .hitTestable(),
          findsOneWidget,
        );
        expect(find.text(l10n.subTrackerDismiss).hitTestable(), findsOneWidget);
        await tester.tap(find.text(l10n.subTrackerDismiss));
        await tester.pumpAndSettle();
        expect(find.byType(PauseSubscriptionSheet), findsNothing);

        await tester.tap(find.byTooltip(l10n.stFormMoreActions));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.subTrackerDocumentsHeader).last);
        await tester.pumpAndSettle();
        expect(find.byType(SubscriptionDocumentsSheet), findsOneWidget);
        expect(tester.takeException(), isNull);
        _expectReadable(tester, find.text(l10n.subTrackerAddDocument));
        _expectReadable(
          tester,
          find.textContaining('Annual contract'),
          minWidth: 80,
        );
      });

      testWidgets('budgets', (tester) async {
        await _pump(
          tester,
          initial: '/subscription-tracker/budgets',
          repo: _FakeRepo(),
          config: config,
        );
        expect(tester.takeException(), isNull);
        final l10n = _l10n(tester);
        _expectReadable(tester, find.text(l10n.subTrackerBudgetExceeded));
        _expectReadable(tester, find.textContaining('USD'));
      });

      testWidgets('expenses', (tester) async {
        await _pump(
          tester,
          initial: '/subscription-tracker/expenses',
          repo: _FakeRepo(),
          config: config,
        );
        expect(tester.takeException(), isNull);
        final l10n = _l10n(tester);
        _expectReadable(tester, find.text(l10n.subTrackerMonthlyTotal));
        _expectReadable(tester, find.text(l10n.subTrackerPeriod6m));
        await tester.scrollUntilVisible(
          find.text('Streaming Premium Family'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(tester.takeException(), isNull);
        _expectReadable(tester, find.text('Streaming Premium Family'));
      });

      testWidgets('import', (tester) async {
        await _pump(
          tester,
          initial: '/subscription-tracker/import',
          repo: _FakeRepo(),
          config: config,
        );
        expect(tester.takeException(), isNull);
        _expectReadable(
          tester,
          find.text(_l10n(tester).subTrackerImportPickFile).last,
        );
      });
    });
  }
}
