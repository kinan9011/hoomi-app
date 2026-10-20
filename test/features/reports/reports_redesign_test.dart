import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_controller.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart'
    show DashboardSection;
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/items/models/item_models.dart'
    hide ActiveLendingResponse;
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/room_identity.dart';
import 'package:hoomi_app/features/reports/data/cached_reports_repository.dart';
import 'package:hoomi_app/features/reports/data/report_file_sharer.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
import 'package:hoomi_app/features/reports/ui/controllers/bom_report_controller.dart';
import 'package:hoomi_app/features/reports/ui/controllers/insurance_report_controller.dart';
import 'package:hoomi_app/features/reports/ui/controllers/label_sheet_controller.dart';
import 'package:hoomi_app/features/reports/ui/reports_screen.dart';
import 'package:hoomi_app/features/reports/ui/widgets/reports_summary_cards.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockReportsRepository extends Mock implements ReportsRepository {}

class _MockLocationsRepository extends Mock implements LocationsRepository {}

class _MockTagsRepository extends Mock implements TagsRepository {}

class _MockExpensesRepository extends Mock implements ExpensesRepository {}

ItemSummary _item(String id, String name, num price, {DateTime? warranty}) =>
    ItemSummary(
      id: id,
      assetId: 'AST-$id',
      name: name,
      quantity: 1,
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
      purchasePrice: price,
      warrantyExpires: warranty,
    );

/// Loaded analytics, no network; records refreshes and period changes.
class _LoadedAnalyticsController extends AnalyticsController {
  _LoadedAnalyticsController()
    : super(
        repository: AnalyticsRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = AnalyticsState(
      tagStats: DashboardSection.loaded(const [
        TagStat(id: 'tag-1', name: 'Electronics', total: 1200),
      ]),
      locationStats: DashboardSection.loaded(const [
        LocationStat(id: 'loc-2', name: 'Office', total: 650),
        LocationStat(id: 'loc-1', name: 'Garage', total: 950),
        LocationStat(id: 'loc-3', name: 'Attic', total: 0),
      ]),
      mostExpensive: DashboardSection.loaded([_item('item-1', 'Laptop', 2200)]),
      warrantyExpiring: DashboardSection.loaded([
        _item(
          'item-3',
          'Fridge',
          900,
          warranty: DateTime.now().add(const Duration(days: 12)),
        ),
      ]),
      activeLending: DashboardSection.loaded(
        const ActiveLendingResponse(
          count: 1,
          items: [
            LendingSummary(
              id: 'lend-1',
              itemId: 'item-4',
              borrowerName: 'Alex',
              lentDate: null,
            ),
          ],
        ),
      ),
      maintenanceCosts: DashboardSection.loaded(const [
        MaintenanceCostByPeriod(period: '2026-06', total: 120),
      ]),
      valueOverTime: DashboardSection.loaded(
        ValueOverTime(
          priceAtStart: 5000,
          priceAtEnd: 6200,
          start: DateTime(2026, 1),
          end: DateTime(2026, 9),
          entries: [
            ValueOverTimeEntry(
              date: DateTime(2026, 1),
              value: 5000,
              name: 'Jan',
            ),
            ValueOverTimeEntry(
              date: DateTime(2026, 9),
              value: 6200,
              name: 'Sep',
            ),
          ],
        ),
      ),
    );
  }

  int refreshes = 0;
  final periods = <AnalyticsPeriod>[];

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async => refreshes++;

  @override
  Future<void> setPeriod(AnalyticsPeriod period) async {
    periods.add(period);
    state = state.copyWith(period: period);
  }
}

BudgetOut _budget(String id, String name, RepeatCycle cycle) => BudgetOut(
  id: id,
  groupId: 'g1',
  name: name,
  amount: 300,
  currency: 'EUR',
  periodStart: '0',
  periodEnd: '0',
  repeatCycle: cycle,
  rollover: false,
);

void main() {
  late _MockReportsRepository reports;
  late _MockLocationsRepository locations;
  late _MockTagsRepository tags;
  late _MockExpensesRepository expenses;
  late _LoadedAnalyticsController analytics;
  late List<String> shared;

  setUp(() {
    reports = _MockReportsRepository();
    locations = _MockLocationsRepository();
    tags = _MockTagsRepository();
    expenses = _MockExpensesRepository();
    analytics = _LoadedAnalyticsController();
    shared = [];

    when(
      () => locations.fetchLocations(
        filterChildren: any(named: 'filterChildren'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => <LocationSummary>[]);
    when(
      () => tags.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => <InventoryTag>[]);
    when(
      () => reports.getInsurancePdf(
        locationIds: any(named: 'locationIds'),
        tagIds: any(named: 'tagIds'),
        insuredOnly: any(named: 'insuredOnly'),
        lang: any(named: 'lang'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => Uint8List(0));
    when(
      () => reports.getBomCsv(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => Uint8List.fromList([1]));
    when(
      () => expenses.fetchBudgets(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        _budget('b1', 'Groceries', RepeatCycle.monthly),
        _budget('b2', 'Coffee', RepeatCycle.weekly),
      ],
    );
    when(
      () => expenses.fetchBudgetProgress(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const BudgetProgressOut(
        spent: '12000',
        limit: '30000',
        percent: 40,
        remaining: '18000',
        currency: 'EUR',
        periodStart: '0',
        periodEnd: '0',
      ),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    Size size = const Size(390, 5000),
    Locale locale = const Locale('en'),
    double textScale = 1,
    Set<String> modules = const {},
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final cancelToken = CancelToken();
    Future<void> sharer(
      Uint8List bytes,
      String name, {
      required String mimeType,
      Rect? origin,
    }) async => shared.add(mimeType);

    final router = GoRouter(
      initialLocation: '/reports',
      routes: [
        GoRoute(path: '/reports', builder: (_, _) => const ReportsScreen()),
        GoRoute(
          path: '/items/:id',
          builder: (_, s) => Text('ITEM/${s.pathParameters['id']}'),
        ),
        GoRoute(
          path: '/expenses/budgets/:budgetId',
          builder: (_, s) => Text('BUDGET/${s.pathParameters['budgetId']}'),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          shellModulesProvider.overrideWithValue(modules),
          expensesRepositoryProvider.overrideWithValue(expenses),
          reportsRepositoryProvider.overrideWithValue(reports),
          locationsRepositoryProvider.overrideWithValue(locations),
          tagsRepositoryProvider.overrideWithValue(tags),
          reportFileSharerProvider.overrideWithValue(sharer),
          insuranceReportControllerProvider.overrideWith(
            (ref) => InsuranceReportController(
              repository: reports,
              cancelToken: cancelToken,
              share: sharer,
            ),
          ),
          bomReportControllerProvider.overrideWith(
            (ref) => BomReportController(
              repository: reports,
              cancelToken: cancelToken,
              share: sharer,
            ),
          ),
          labelSheetControllerProvider.overrideWith(
            (ref) => LabelSheetController(share: sharer),
          ),
          analyticsControllerProvider.overrideWith((ref) => analytics),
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
    return router;
  }

  // The switch drops its labels when they won't fit, so tap the icon.
  Future<void> openExport(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.ios_share_rounded));
    await tester.pumpAndSettle();
  }

  // ── Step 0: keep-list (DESIGN_HANDOFF.md:938-953) ──────────────────────

  testWidgets('keep: summary keeps every insight card', (tester) async {
    await pump(tester);

    for (final title in [
      'What your things are worth', // was "Value by Location"
      'Warranties ending soon', // was "Upcoming Warranties"
      'Total Value Over Time',
      'Value by Category',
      'Most Expensive Items',
      'Lent Items',
      'Maintenance Costs',
    ]) {
      expect(find.text(title), findsOneWidget, reason: title);
    }
    expect(find.text('Expiring within 30 days'), findsOneWidget);
    for (final chip in ['1M', '3M', '6M', '1Y', 'All']) {
      expect(find.widgetWithText(ChoiceChip, chip), findsOneWidget);
    }
  });

  testWidgets('keep: period chips change the value-over-time period', (
    tester,
  ) async {
    await pump(tester);

    await tester.tap(find.widgetWithText(ChoiceChip, '1Y'));
    await tester.pumpAndSettle();
    expect(analytics.periods, [AnalyticsPeriod.oneYear]);
  });

  testWidgets('keep: warranty rows open the item', (tester) async {
    final router = await pump(tester);

    expect(find.textContaining('Until '), findsOneWidget);
    expect(find.textContaining('12 days left'), findsOneWidget);
    await tester.tap(find.text('Fridge'));
    await tester.pumpAndSettle();
    expect(router.state.uri.path, '/items/item-3');
  });

  testWidgets('keep: most expensive rows open the item', (tester) async {
    final router = await pump(tester);

    await tester.tap(find.text('Laptop'));
    await tester.pumpAndSettle();
    expect(router.state.uri.path, '/items/item-1');
  });

  testWidgets('keep: pull-to-refresh reloads the summaries', (tester) async {
    await pump(tester, size: const Size(390, 900));

    await tester.fling(find.byType(ListView).first, const Offset(0, 400), 800);
    await tester.pumpAndSettle();
    expect(analytics.refreshes, 1);
  });

  testWidgets('keep: export tab keeps all three exports and their forms', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Bill of Materials'), findsNothing);

    await openExport(tester);
    for (final text in [
      'Print or share',
      'Bill of Materials',
      'Download CSV',
      'Insurance Report',
      'Locations',
      'Tags',
      'No locations yet', // no locations to filter by in this fixture
      'No tags yet',
      'Insured items only',
      'Generate Report',
      'Label Sheet',
      'Page setup',
      'Generate Labels',
    ]) {
      expect(find.text(text), findsWidgets, reason: text);
    }
    for (final field in ['From ID', 'To ID', 'Rows', 'Columns']) {
      expect(find.widgetWithText(TextField, field), findsOneWidget);
    }
    await tester.tap(find.text('Page setup'));
    await tester.pumpAndSettle();
    for (final field in [
      'Sheet width (mm)',
      'Sheet height (mm)',
      'Top/bottom margin (mm)',
      'Side margins (mm)',
      'Start at label',
    ]) {
      expect(find.widgetWithText(TextField, field), findsOneWidget);
    }
    expect(find.text('Skip labels already used on the first sheet.'), findsOne);
  });

  testWidgets('keep: insurance report sends the insured-only filter', (
    tester,
  ) async {
    await pump(tester);
    await openExport(tester);

    await tester.tap(find.text('Insured items only'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Generate Report'));
    await tester.pumpAndSettle();

    verify(
      () => reports.getInsurancePdf(
        locationIds: const [],
        tagIds: const [],
        insuredOnly: true,
        lang: 'en',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(shared, ['application/pdf']);
  });

  testWidgets('keep: cached copy notice is an info banner', (tester) async {
    when(
      () => reports.getBomCsv(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(
      CachedReportFallback(
        bytes: Uint8List.fromList([1]),
        savedAt: DateTime(2026, 10, 1, 9),
      ),
    );
    await pump(tester);
    await openExport(tester);

    await tester.tap(find.text('Download CSV'));
    await tester.pumpAndSettle();

    final banner = find.ancestor(
      of: find.textContaining("Couldn't reach the server"),
      matching: find.byType(HBanner),
    );
    expect(banner, findsOneWidget);
    expect(tester.widget<HBanner>(banner).tone, HTone.info);
    expect(shared, ['text/csv']);
  });

  testWidgets('keep: export errors show as a danger banner', (tester) async {
    when(
      () => reports.getBomCsv(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const ForbiddenException(message: 'no'));
    await pump(tester);
    await openExport(tester);

    await tester.tap(find.text('Download CSV'));
    await tester.pumpAndSettle();

    final banner = find.ancestor(
      of: find.text("You don't have permission to export reports."),
      matching: find.byType(HBanner),
    );
    expect(tester.widget<HBanner>(banner).tone, HTone.danger);
  });

  // ── Step 1: redesign ───────────────────────────────────────────────────

  testWidgets('summary shows worth by room bars', (tester) async {
    await pump(tester);

    expect(find.text('1,600.00 in total, by room'), findsOneWidget);
    // Biggest first; zero-value places get no bar.
    expect(
      tester.getTopLeft(find.text('Garage')).dy,
      lessThan(tester.getTopLeft(find.text('Office')).dy),
    );
    expect(find.text('Attic'), findsNothing);
    expect(find.text('950.00'), findsOneWidget);

    final card = find.ancestor(
      of: find.text('What your things are worth'),
      matching: find.byType(GlassCard),
    );
    final bars = tester
        .widgetList<HBar>(
          find.descendant(of: card, matching: find.byType(HBar)),
        )
        .toList();
    expect(bars.map((b) => b.hue), [roomHue('loc-1'), roomHue('loc-2')]);
    expect(bars.first.value, 1);
    expect(bars.last.value, closeTo(650 / 950, 1e-9));
  });

  testWidgets('spending card hidden without expenses module', (tester) async {
    await pump(tester);

    expect(find.text('Spending this month'), findsNothing);
    verifyNever(
      () => expenses.fetchBudgets(cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('no monthly budget: no spending card and no extra grid slot', (
    tester,
  ) async {
    when(
      () => expenses.fetchBudgets(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_budget('b2', 'Coffee', RepeatCycle.weekly)]);
    Rect card(String title) => tester.getRect(
      find
          .ancestor(of: find.text(title), matching: find.byType(GlassCard))
          .first,
    );

    // One column: Worth → Warranties keep the normal 12 px gap.
    await pump(tester, modules: {HoomiModule.expenses.id});
    verify(
      () => expenses.fetchBudgets(cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.byType(ReportsSpendingCard), findsNothing);
    expect(find.text('Spending this month'), findsNothing);
    expect(
      card('Warranties ending soon').top -
          card('What your things are worth').bottom,
      12,
    );

    // Two columns: the second column starts level with the first.
    await pump(
      tester,
      size: const Size(1280, 4000),
      modules: {HoomiModule.expenses.id},
    );
    expect(find.byType(ReportsSpendingCard), findsNothing);
    expect(
      card('Warranties ending soon').top,
      card('What your things are worth').top,
    );
  });

  testWidgets('spending card shows monthly budgets in their own currency', (
    tester,
  ) async {
    final router = await pump(tester, modules: {HoomiModule.expenses.id});

    expect(find.text('Spending this month'), findsOneWidget);
    expect(find.text('By budget'), findsOneWidget);
    expect(find.text('Groceries'), findsOneWidget);
    expect(find.text('€120.00'), findsOneWidget);
    // "This month": the weekly budget is not listed.
    expect(find.text('Coffee'), findsNothing);
    final bar = tester.widget<HBar>(
      find.descendant(
        of: find.ancestor(
          of: find.text('Groceries'),
          matching: find.byType(MergeSemantics),
        ),
        matching: find.byType(HBar),
      ),
    );
    expect(bar.value, closeTo(0.4, 1e-9));
    expect(bar.hue, HoomiModule.expenses.hue);

    await tester.tap(find.text('Groceries'));
    await tester.pumpAndSettle();
    expect(router.state.uri.path, '/expenses/budgets/b1');
  });

  testWidgets('export tab generates CSV via repository', (tester) async {
    await pump(tester);
    await openExport(tester);

    await tester.tap(find.text('Download CSV'));
    await tester.pumpAndSettle();

    verify(
      () => reports.getBomCsv(cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(shared, ['text/csv']);
  });

  testWidgets('label sheet validation messages kept', (tester) async {
    await pump(tester);
    await openExport(tester);

    expect(find.text('Required'), findsNothing);
    await tester.tap(find.text('Generate Labels'));
    await tester.pumpAndSettle();
    expect(find.text('Required'), findsNWidgets(2));

    await tester.enterText(find.widgetWithText(TextField, 'From ID'), '10');
    await tester.enterText(find.widgetWithText(TextField, 'To ID'), '5');
    await tester.pumpAndSettle();
    expect(find.text('Must be ≥ From ID'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'To ID'), '1000');
    await tester.pumpAndSettle();
    expect(find.text('Up to 500 labels at a time'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'To ID'), '29');
    await tester.enterText(find.widgetWithText(TextField, 'Rows'), '100');
    await tester.pumpAndSettle();
    expect(find.textContaining("Labels don't fit"), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Rows'), '10');
    await tester.pumpAndSettle();
    expect(find.text('20 labels · 1 page'), findsOneWidget);
    expect(shared, isEmpty);
  });

  testWidgets('320 px, Arabic 2x text: both tabs fit', (tester) async {
    await pump(
      tester,
      size: const Size(320, 9000),
      locale: const Locale('ar'),
      textScale: 2,
      modules: {HoomiModule.expenses.id},
    );
    expect(tester.takeException(), isNull);

    final l10n = await AppLocalizations.delegate.load(const Locale('ar'));
    // The switch stays on-screen (icons + tooltips at this size).
    final tab = tester.getRect(find.byIcon(Icons.ios_share_rounded));
    expect(tab.left, greaterThanOrEqualTo(0));
    expect(tab.right, lessThanOrEqualTo(320));
    expect(find.byTooltip(l10n.reportsExportsHeader), findsOneWidget);
    await openExport(tester);
    expect(tester.takeException(), isNull);
    expect(find.text(l10n.reportsBomTitle), findsOneWidget);
  });

  testWidgets('wide screens show export and summary side by side', (
    tester,
  ) async {
    await pump(tester, size: const Size(1280, 4000));

    expect(find.byIcon(Icons.ios_share_rounded), findsNothing); // no switch
    final export = tester.getTopLeft(find.text('Bill of Materials'));
    final summary = tester.getTopLeft(find.text('What your things are worth'));
    expect(export.dx, lessThan(summary.dx));
  });
}
