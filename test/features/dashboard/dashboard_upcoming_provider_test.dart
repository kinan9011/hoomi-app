import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/dashboard/data/cached_dashboard_repository_provider.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_upcoming_provider.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';

/// Free tier, never touches the network.
class _FreeSubscriptionStatusNotifier extends SubscriptionStatusNotifier {
  _FreeSubscriptionStatusNotifier() : super(PaymentRepository(Dio())) {
    state = AsyncData(SubscriptionStatus.free());
  }

  @override
  Future<void> load() async {}
}

class _ThrowingDashboardRepository extends DashboardRepository {
  _ThrowingDashboardRepository() : super(Dio());

  @override
  Future<List<MaintenanceAlert>> fetchMaintenanceAlerts({
    int limit = 10,
    CancelToken? cancelToken,
  }) async {
    throw Exception('boom');
  }
}

class _FakeDashboardRepository extends DashboardRepository {
  _FakeDashboardRepository(this._alerts) : super(Dio());

  final List<MaintenanceAlert> _alerts;

  @override
  Future<List<MaintenanceAlert>> fetchMaintenanceAlerts({
    int limit = 10,
    CancelToken? cancelToken,
  }) async => _alerts;
}

/// Mimics the server + repository: full list, overdue first, limit applied
/// on the way out.
class _LimitHonouringDashboardRepository extends DashboardRepository {
  _LimitHonouringDashboardRepository(this._alerts) : super(Dio());

  final List<MaintenanceAlert> _alerts;
  final requestedLimits = <int>[];

  @override
  Future<List<MaintenanceAlert>> fetchMaintenanceAlerts({
    int limit = 10,
    CancelToken? cancelToken,
  }) async {
    requestedLimits.add(limit);
    // Like the server: soonest first, then the limit.
    final sorted = [..._alerts]
      ..sort((a, b) => a.scheduledDate!.compareTo(b.scheduledDate!));
    return sorted.take(limit).toList();
  }
}

MaintenanceAlert _alert(String id, DateTime date) => MaintenanceAlert(
  id: id,
  itemId: 'item-$id',
  itemName: 'Item $id',
  name: 'Task $id',
  scheduledDate: date,
);

void main() {
  final commonOverrides = [
    subscriptionStatusNotifierProvider.overrideWith(
      (ref) => _FreeSubscriptionStatusNotifier(),
    ),
  ];

  test(
    'disabled modules are skipped — resolves empty, no repo calls',
    () async {
      final container = ProviderContainer(
        overrides: [
          ...commonOverrides,
          enabledModulesProvider.overrideWithValue(const {}),
        ],
      );
      addTearDown(container.dispose);

      final events = await container.read(dashboardUpcomingProvider.future);
      expect(events, isEmpty);
    },
  );

  test('a failing source is swallowed, not propagated', () async {
    final container = ProviderContainer(
      overrides: [
        ...commonOverrides,
        enabledModulesProvider.overrideWithValue(const {'maintenance'}),
        cachedDashboardRepositoryProvider.overrideWithValue(
          _ThrowingDashboardRepository(),
        ),
      ],
    );
    addTearDown(container.dispose);

    final events = await container.read(dashboardUpcomingProvider.future);
    expect(events, isEmpty);
  });

  test('results are sorted by date ascending and capped at 10', () async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // 12 alerts, in reverse order, all within the next 7 days.
    final alerts = List.generate(
      12,
      (i) => _alert('$i', today.add(Duration(days: 6 - (i % 7)))),
    );

    final container = ProviderContainer(
      overrides: [
        ...commonOverrides,
        enabledModulesProvider.overrideWithValue(const {'maintenance'}),
        cachedDashboardRepositoryProvider.overrideWithValue(
          _FakeDashboardRepository(alerts),
        ),
      ],
    );
    addTearDown(container.dispose);

    final events = await container.read(dashboardUpcomingProvider.future);
    expect(events.length, 10);
    for (var i = 1; i < events.length; i++) {
      expect(events[i - 1].date.isAfter(events[i].date), isFalse);
    }
  });

  test('overdue maintenance does not crowd out this week\'s', () async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final alerts = [
      // 25 overdue entries sort ahead of the upcoming one server-side.
      for (var i = 0; i < 25; i++)
        _alert('old-$i', DateTime(today.year, today.month, today.day - 30 + i)),
      _alert('soon', DateTime(today.year, today.month, today.day + 2)),
    ];
    final repo = _LimitHonouringDashboardRepository(alerts);

    final container = ProviderContainer(
      overrides: [
        ...commonOverrides,
        enabledModulesProvider.overrideWithValue(const {'maintenance'}),
        cachedDashboardRepositoryProvider.overrideWithValue(repo),
      ],
    );
    addTearDown(container.dispose);

    final events = await container.read(dashboardUpcomingProvider.future);
    expect(events.map((e) => e.title), ['Task soon']);
    expect(repo.requestedLimits, [DashboardRepository.maxMaintenanceAlerts]);
  });
}
