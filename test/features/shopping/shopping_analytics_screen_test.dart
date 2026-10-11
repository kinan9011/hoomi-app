import 'dart:async';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_analytics_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingAnalyticsRepository {}

Widget _wrap(_MockRepo repo) {
  return ProviderScope(
    overrides: [shoppingAnalyticsRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp(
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

Future<void> _pumpAnalytics(WidgetTester tester, _MockRepo repo) async {
  // Wide enough for _AnalyticsWindowClass.expanded (>=840) — the frequency
  // section renders a DataTable only at that width, a Column list below it.
  tester.view.physicalSize = const Size(1024, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(_wrap(repo));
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
        totals: [
          SpendingPeriod(period: '2026-01', total: 1200),
          SpendingPeriod(period: '2026-02', total: 980),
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
      expect(find.byType(SegmentedButton<String>), findsOneWidget);
      expect(find.text('SPENDING'), findsOneWidget);
      expect(find.text('PURCHASE FREQUENCY'), findsOneWidget);
      expect(find.text('SEASONAL SUGGESTIONS'), findsOneWidget);
      expect(find.text('Spending trend'), findsOneWidget);
      expect(find.text('By store'), findsOneWidget);
      expect(find.text('Top items'), findsOneWidget);
      expect(find.byType(LineChart), findsOneWidget);
      expect(find.byType(PieChart), findsOneWidget);
      // Top items is a ranked-row list (_RankedAmountRow), not a bar chart.
      expect(find.byType(DataTable), findsOneWidget);
      expect(find.text('Milk'), findsWidgets);
      expect(find.text('Bread'), findsOneWidget);
      expect(find.text('Pumpkin'), findsOneWidget);
      // Average-days column formats with 1 decimal digit
      // (NumberFormat.decimalPatternDigits(decimalDigits: 1)).
      expect(find.text('3.0'), findsOneWidget);
      expect(find.text('14.0'), findsOneWidget);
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

  testWidgets(
    'analytics screen keeps healthy sections when one endpoint fails',
    (tester) async {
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
      expect(find.widgetWithText(FilledButton, 'Retry'), findsOneWidget);
      // Healthy Frequency + Seasonal sections still rendered.
      expect(find.byType(DataTable), findsOneWidget);
      expect(find.text('Milk'), findsWidgets);
      expect(find.text('Pumpkin'), findsOneWidget);
    },
  );
}
