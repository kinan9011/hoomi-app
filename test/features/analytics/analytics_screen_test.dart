import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/analytics/data/analytics_controller.dart';
import 'package:hoomi_app/features/analytics/models/analytics_models.dart';
import 'package:hoomi_app/features/analytics/ui/analytics_screen.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart'
    show DashboardSection;
import 'package:hoomi_app/features/items/models/item_models.dart'
    show ItemSummary;
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

// ---------------------------------------------------------------------------
// Fake controller — returns a fixed state; never calls repository.
// ---------------------------------------------------------------------------
class _FakeAnalyticsController extends StateNotifier<AnalyticsState>
    implements AnalyticsController {
  _FakeAnalyticsController(super.state);

  @override
  Future<void> load() async {}
  @override
  Future<void> refresh() async {}
  @override
  Future<void> setPeriod(AnalyticsPeriod period) async {
    state = state.copyWith(period: period);
  }

  @override
  Future<void> reloadTagStats() async {}
  @override
  Future<void> reloadLocationStats() async {}
  @override
  Future<void> reloadMostExpensive() async {}
  @override
  Future<void> reloadWarrantyExpiring() async {}
  @override
  Future<void> reloadActiveLending() async {}
  @override
  Future<void> reloadMaintenanceCosts() async {}
  @override
  Future<void> reloadValueOverTime() async {}
}

// ---------------------------------------------------------------------------
// Helper: fully-loaded AnalyticsState with minimal data in each section.
// ---------------------------------------------------------------------------
AnalyticsState _loadedState({AnalyticsPeriod period = AnalyticsPeriod.oneYear}) {
  final tagStats = DashboardSection<List<TagStat>>.loaded(
    [const TagStat(id: '1', name: 'Electronics', total: 100)],
  );
  final locationStats = DashboardSection<List<LocationStat>>.loaded(
    [const LocationStat(id: '1', name: 'Living Room', total: 200)],
  );
  final _now = DateTime(2025, 1, 1);
  final mostExpensive = DashboardSection<List<ItemSummary>>.loaded(
    [
      ItemSummary(
        id: '1',
        assetId: 'A1',
        name: 'Laptop',
        quantity: 1,
        createdAt: _now,
        updatedAt: _now,
        purchasePrice: 999,
        warrantyExpires: null,
      ),
    ],
  );
  final warrantyExpiring = DashboardSection<List<ItemSummary>>.loaded(
    [
      ItemSummary(
        id: '2',
        assetId: 'A2',
        name: 'TV',
        quantity: 1,
        createdAt: _now,
        updatedAt: _now,
        purchasePrice: 500,
        warrantyExpires: DateTime.now().add(const Duration(days: 10)),
      ),
    ],
  );
  final activeLending = DashboardSection<ActiveLendingResponse>.loaded(
    const ActiveLendingResponse(count: 3, items: []),
  );
  final maintenanceCosts = DashboardSection<List<MaintenanceCostByPeriod>>.loaded(
    [const MaintenanceCostByPeriod(period: '2024-01', total: 50)],
  );
  final valueOverTime = DashboardSection<ValueOverTime>.loaded(
    const ValueOverTime(
      priceAtStart: 0,
      priceAtEnd: 1000,
      start: null,
      end: null,
      entries: [],
    ),
  );

  return AnalyticsState(
    tagStats: tagStats,
    locationStats: locationStats,
    mostExpensive: mostExpensive,
    warrantyExpiring: warrantyExpiring,
    activeLending: activeLending,
    maintenanceCosts: maintenanceCosts,
    valueOverTime: valueOverTime,
    period: period,
    isRefreshing: false,
  );
}

// ---------------------------------------------------------------------------
// Widget wrapper
// ---------------------------------------------------------------------------
Widget _wrap(Widget child, {List<Override> overrides = const []}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: AppTheme.lightTheme,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

Override _fakeOverride(_FakeAnalyticsController controller) {
  return analyticsControllerProvider.overrideWith((ref) => controller);
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------
void main() {
  // ANLT-06: AnalyticsScreen renders 7 section card titles
  testWidgets(
    'ANLT-06: AnalyticsScreen renders 7 section card titles',
    (tester) async {
      final controller = _FakeAnalyticsController(_loadedState());

      await tester.pumpWidget(
        _wrap(const AnalyticsScreen(), overrides: [_fakeOverride(controller)]),
      );
      await tester.pumpAndSettle();

      // Verify all 7 section title strings are present
      expect(find.text('Value by Category'), findsOneWidget);
      expect(find.text('Value by Location'), findsOneWidget);
      expect(find.text('Total Value Over Time'), findsOneWidget);
      expect(find.text('Maintenance Costs'), findsOneWidget);
      expect(find.text('Most Expensive Items'), findsOneWidget);
      expect(find.text('Upcoming Warranties'), findsOneWidget);
      expect(find.text('Lent Items'), findsOneWidget);
    },
  );

  // ANLT-07: AnalyticsScreen shows retry button on section failure
  testWidgets(
    'ANLT-07: AnalyticsScreen shows retry button on section failure',
    (tester) async {
      // tagStats in failure, all others loaded
      final failureState = AnalyticsState(
        tagStats: DashboardSection<List<TagStat>>.failure(
          Exception('network'),
          previousData: null,
        ),
        locationStats: DashboardSection<List<LocationStat>>.loaded(
          [const LocationStat(id: '1', name: 'Garage', total: 100)],
        ),
        mostExpensive: DashboardSection<List<ItemSummary>>.loaded([]),
        warrantyExpiring: DashboardSection<List<ItemSummary>>.loaded([]),
        activeLending: DashboardSection<ActiveLendingResponse>.loaded(
          const ActiveLendingResponse(count: 0),
        ),
        maintenanceCosts: DashboardSection<List<MaintenanceCostByPeriod>>.loaded(
          [],
        ),
        valueOverTime: DashboardSection<ValueOverTime>.loaded(
          const ValueOverTime(
            priceAtStart: 0,
            priceAtEnd: 0,
            start: null,
            end: null,
          ),
        ),
        period: AnalyticsPeriod.oneYear,
        isRefreshing: false,
      );

      final controller = _FakeAnalyticsController(failureState);

      await tester.pumpWidget(
        _wrap(const AnalyticsScreen(), overrides: [_fakeOverride(controller)]),
      );
      await tester.pumpAndSettle();

      // Retry button should be visible for the failed section
      expect(find.text('Try again'), findsWidgets);
    },
  );

  // ANLT-08: Period chip tap updates selected period
  testWidgets(
    'ANLT-08: period chip tap updates selected period',
    (tester) async {
      // Start with period = oneYear; expect that tapping '1M' chip sets oneMonth
      final controller =
          _FakeAnalyticsController(_loadedState(period: AnalyticsPeriod.oneYear));

      await tester.pumpWidget(
        _wrap(const AnalyticsScreen(), overrides: [_fakeOverride(controller)]),
      );
      await tester.pumpAndSettle();

      // The '1Y' chip should be selected initially
      expect(controller.state.period, AnalyticsPeriod.oneYear);

      // Scroll to the period chips (they are in the 3rd section card)
      // Use ensureVisible on the first chip (1M chip)
      final chipFinder = find.widgetWithText(FilterChip, '1M').first;
      await tester.ensureVisible(chipFinder);
      await tester.pumpAndSettle();

      // Tap the '1M' chip
      await tester.tap(chipFinder);
      await tester.pumpAndSettle();

      // Controller state should now be oneMonth
      expect(controller.state.period, AnalyticsPeriod.oneMonth);
    },
  );
}
