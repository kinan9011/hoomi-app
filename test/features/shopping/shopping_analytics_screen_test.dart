import 'dart:async';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/filter_controls.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_analytics_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingAnalyticsRepository {}

Widget _wrap(_MockRepo repo, {Locale? locale}) {
  return ProviderScope(
    overrides: [shoppingAnalyticsRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const ShoppingAnalyticsScreen(showAppBar: true),
    ),
  );
}

Future<void> _pumpAnalytics(
  WidgetTester tester,
  _MockRepo repo, {
  Locale? locale,
}) async {
  // Wide enough for _AnalyticsWindowClass.expanded (>=840) — the frequency
  // section renders a DataTable only at that width, a Column list below it.
  tester.view.physicalSize = const Size(1024, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(_wrap(repo, locale: locale));
}

void main() {
  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    when(
      () => repo.fetchSpending(
        period: any(named: 'period'),
        months: any(named: 'months'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const SpendingOverview(
        // Backend order: newest first.
        totals: [
          SpendingPeriod(period: '2026-02', total: 980),
          SpendingPeriod(period: '2026-01', total: 1200),
        ],
        byStore: [
          StoreSpending(storeId: 's1', storeName: 'Market', total: 1500),
        ],
        topItems: [TopItem(name: 'Milk', total: 400, count: 8)],
      ),
    );
    when(
      () => repo.fetchFrequency(
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => FrequencyResult(
        items: [
          FrequencyItem(
            name: 'Milk',
            purchaseCount: 8,
            avgDaysBetween: 3,
            predictedNext: DateTime.now(),
          ),
          FrequencyItem(
            name: 'Bread',
            purchaseCount: 4,
            avgDaysBetween: 14,
            predictedNext: DateTime.now().add(const Duration(days: 7)),
          ),
          FrequencyItem(
            name: 'Rice',
            purchaseCount: 2,
            predictedNext: DateTime.now().add(const Duration(days: 30)),
          ),
        ],
      ),
    );
    when(
      () => repo.fetchSeasonal(
        month: any(named: 'month'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const SeasonalResult(
        suggestions: [
          SeasonalItem(name: 'Pumpkin', lastBought: null, yearsBought: 2),
        ],
      ),
    );
  });

  testWidgets(
    'analytics screen renders three sections + period selector + charts',
    (tester) async {
      await _pumpAnalytics(tester, repo);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.byType(ShoppingAnalyticsScreen), findsOneWidget);
      expect(
        find.byType(HoomiViewToggle<ShoppingSpendingPeriod>),
        findsOneWidget,
      );
      expect(find.text('Spending'), findsOneWidget);
      expect(find.text('Purchase frequency'), findsOneWidget);
      expect(find.text('Seasonal suggestions'), findsOneWidget);
      expect(find.text('Spending trend'), findsOneWidget);
      expect(find.text('By store'), findsOneWidget);
      expect(find.text('Top items'), findsOneWidget);
      expect(find.byType(BarChart), findsOneWidget);
      expect(find.byType(PieChart), findsOneWidget);
      // Top items is a ranked-row list (_RankedAmountRow), not a bar chart.
      expect(find.byType(DataTable), findsOneWidget);
      expect(find.text('Milk'), findsWidgets);
      expect(find.text('Bread'), findsOneWidget);
      expect(find.text('Pumpkin'), findsOneWidget);
      // Average days is a whole number of days (backend int), no "3.0".
      final table = find.byType(DataTable);
      expect(find.descendant(of: table, matching: find.text('3')), findsOne);
      expect(find.descendant(of: table, matching: find.text('14')), findsOne);
      expect(find.text('3.0'), findsNothing);
      // Total over the range: 12.00 + 9.80.
      expect(find.text('21.80'), findsOneWidget);
      expect(find.text('Last 12 months'), findsOneWidget);
    },
  );

  testWidgets('analytics screen shows loading indicator on initial fetch', (
    tester,
  ) async {
    final pendingSpending = Completer<SpendingOverview>();
    final pendingFrequency = Completer<FrequencyResult>();
    final pendingSeasonal = Completer<SeasonalResult>();
    when(
      () => repo.fetchSpending(
        period: any(named: 'period'),
        months: any(named: 'months'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => pendingSpending.future);
    when(
      () => repo.fetchFrequency(
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => pendingFrequency.future);
    when(
      () => repo.fetchSeasonal(
        month: any(named: 'month'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => pendingSeasonal.future);

    await _pumpAnalytics(tester, repo);
    await tester.pump();

    // One per pending section (spending/frequency/seasonal) plus the small
    // spinner inside the header's refresh button while any is loading.
    expect(find.byType(CircularProgressIndicator), findsNWidgets(4));

    pendingSpending.complete(const SpendingOverview());
    pendingFrequency.complete(const FrequencyResult());
    pendingSeasonal.complete(const SeasonalResult());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
  });

  testWidgets('analytics screen keeps healthy sections when one endpoint fails', (
    tester,
  ) async {
    when(
      () => repo.fetchSpending(
        period: any(named: 'period'),
        months: any(named: 'months'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('boom 500'));

    await _pumpAnalytics(tester, repo);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    // No global error screen — page rendered.
    expect(find.byType(ShoppingAnalyticsScreen), findsOneWidget);
    // Failing Spending section shows inline failure + retry.
    expect(
      find.text(
        'This section could not be loaded. Check the connection and try again.',
      ),
      findsOneWidget,
    );
    expect(find.widgetWithText(HButton, 'Retry'), findsOneWidget);
    // Healthy Frequency + Seasonal sections still rendered.
    expect(find.byType(DataTable), findsOneWidget);
    expect(find.text('Milk'), findsWidgets);
    expect(find.text('Pumpkin'), findsOneWidget);
  });

  testWidgets('spending bars run oldest to newest', (tester) async {
    await _pumpAnalytics(tester, repo);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    final chart = tester.widget<BarChart>(find.byType(BarChart));
    expect(chart.data.barGroups.map((g) => g.barRods.single.toY), [12.0, 9.8]);
  });

  testWidgets('RTL mirrors the time axis and renders without overflow', (
    tester,
  ) async {
    await _pumpAnalytics(tester, repo, locale: const Locale('ar'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(tester.takeException(), isNull);
    final chart = tester.widget<BarChart>(find.byType(BarChart));
    // Newest bar at the reading end (left in RTL is the end).
    expect(chart.data.barGroups.map((g) => g.barRods.single.toY), [9.8, 12.0]);
    expect(chart.data.titlesData.rightTitles.sideTitles.showTitles, isTrue);
    expect(chart.data.titlesData.leftTitles.sideTitles.showTitles, isFalse);
  });

  testWidgets('empty analytics show empty states, no charts', (tester) async {
    when(
      () => repo.fetchSpending(
        period: any(named: 'period'),
        months: any(named: 'months'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const SpendingOverview());
    when(
      () => repo.fetchFrequency(
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const FrequencyResult());
    when(
      () => repo.fetchSeasonal(
        month: any(named: 'month'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const SeasonalResult());

    await _pumpAnalytics(tester, repo);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.byType(BarChart), findsNothing);
    expect(find.byType(PieChart), findsNothing);
    expect(
      find.text('No spending totals are available for this period.'),
      findsOneWidget,
    );
    expect(
      find.text('No repeat-purchase data is available yet.'),
      findsOneWidget,
    );
  });

  testWidgets('a single period renders one bar', (tester) async {
    when(
      () => repo.fetchSpending(
        period: any(named: 'period'),
        months: any(named: 'months'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const SpendingOverview(
        totals: [SpendingPeriod(period: '2026', total: 5000)],
      ),
    );

    await _pumpAnalytics(tester, repo);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(tester.takeException(), isNull);
    final chart = tester.widget<BarChart>(find.byType(BarChart));
    expect(chart.data.barGroups, hasLength(1));
  });

  testWidgets('switching to week requests weekly totals over 3 months', (
    tester,
  ) async {
    await _pumpAnalytics(tester, repo);
    await tester.pump();

    await tester.tap(find.text('Week'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    verify(
      () => repo.fetchSpending(
        period: 'week',
        months: 3,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(find.text('Last 3 months'), findsOneWidget);
  });
}
