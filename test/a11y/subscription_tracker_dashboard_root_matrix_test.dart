import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_stats_provider.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/subscription_tracker_dashboard_screen.dart';

import '../helpers/screen_matrix.dart';

// Exercises the stats tiles, category chart and upcoming cards across the
// shared width / RTL / text-scale matrix.
SubscriptionTrackerStats _stats() {
  return const SubscriptionTrackerStats(
    monthlyTotal: 42.5,
    yearlyTotal: 510,
    lastMonthTotal: 40,
    primaryCurrency: 'USD',
    byCategory: [
      CategoryTotal(category: 'streaming', monthlyTotal: 32.5, count: 2),
      CategoryTotal(category: 'software', monthlyTotal: 10, count: 1),
    ],
    byCurrency: [
      CurrencyTotal(currency: 'USD', monthlyTotal: 32.5, count: 2),
      CurrencyTotal(currency: 'EUR', monthlyTotal: 10, count: 1),
    ],
    activeCount: 3,
    cancelledCount: 1,
  );
}

List<TrackedSubscriptionOut> _upcoming() => [
  TrackedSubscriptionOut(
    id: 'sub-1',
    name: 'Video streaming family plan',
    category: 'streaming',
    amount: 17.99,
    currency: 'USD',
    nextBilling: DateTime(2026, 10, 14),
    startedAt: DateTime(2025, 1, 1),
  ),
];

List<Override> _loadedOverrides() {
  return [
    subscriptionTrackerStatsProvider.overrideWith((ref) async => _stats()),
    subscriptionTrackerUpcomingProvider.overrideWith(
      (ref) async => _upcoming(),
    ),
    subscriptionTrackerRootListProvider.overrideWith(
      (ref) async => _upcoming(),
    ),
  ];
}

void main() {
  testWidgets(
    'SubscriptionTrackerDashboardScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const SubscriptionTrackerDashboardScreen(),
        overrides: _loadedOverrides(),
      );
    },
  );

  testWidgets(
    'SubscriptionTrackerDashboardScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const SubscriptionTrackerDashboardScreen(),
        overrides: _loadedOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
