import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/network/connectivity_service.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:mocktail/mocktail.dart';

class _MockDashboardRepository extends Mock implements DashboardRepository {}

void main() {
  late _MockDashboardRepository repository;
  late DashboardController controller;

  const stats = GroupStatistics(
    totalUsers: 2,
    totalItems: 48,
    totalLocations: 6,
    totalTags: 10,
    totalItemPrice: 13499,
    totalWithWarranty: 12,
  );

  final recentItems = [
    RecentDashboardItem(
      id: 'item-1',
      assetId: 'A-100',
      name: 'Espresso Machine',
      quantity: 1,
      purchasePrice: 799,
      insuranceValue: 900,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      location: const DashboardLocationSummary(
        id: 'location-1',
        name: 'Kitchen',
      ),
      thumbnailId: 'thumb-1',
      imageId: 'image-1',
    ),
  ];

  final alerts = [
    MaintenanceAlert(
      id: 'maintenance-1',
      itemId: 'item-9',
      itemName: 'Boiler',
      name: 'Annual service',
      scheduledDate: DateTime.parse('2026-06-10T00:00:00.000Z'),
      completedDate: null,
      description: 'Inspect valves.',
      cost: 149.5,
      recurringIntervalDays: 365,
    ),
  ];

  setUp(() {
    repository = _MockDashboardRepository();
    controller = DashboardController(
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  test('load calls all three repository methods', () async {
    when(
      () => repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => stats);
    when(
      () => repository.fetchRecentItems(
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async =>
          RecentItemsPage(page: 1, pageSize: 10, total: 1, items: recentItems),
    );
    when(
      () => repository.fetchMaintenanceAlerts(
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => alerts);

    await controller.load();

    verify(
      () => repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
    ).called(1);
    verify(
      () => repository.fetchRecentItems(
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verify(
      () => repository.fetchMaintenanceAlerts(
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('full success sets sections to loaded states', () async {
    when(
      () => repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => stats);
    when(
      () => repository.fetchRecentItems(
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async =>
          RecentItemsPage(page: 1, pageSize: 10, total: 1, items: recentItems),
    );
    when(
      () => repository.fetchMaintenanceAlerts(
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => alerts);

    await controller.load();

    expect(controller.state.stats.status, DashboardSectionStatus.loaded);
    expect(controller.state.recentItems.status, DashboardSectionStatus.loaded);
    expect(
      controller.state.maintenanceAlerts.status,
      DashboardSectionStatus.loaded,
    );
  });

  test(
    'stats failure with recent and maintenance success keeps partial dashboard usable',
    () async {
      when(
        () =>
            repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));
      when(
        () => repository.fetchRecentItems(
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => RecentItemsPage(
          page: 1,
          pageSize: 10,
          total: 1,
          items: recentItems,
        ),
      );
      when(
        () => repository.fetchMaintenanceAlerts(
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => alerts);

      await controller.load();

      expect(controller.state.hasAnyData, isTrue);
      expect(controller.state.hasTotalFailure, isFalse);
      expect(controller.state.stats.status, DashboardSectionStatus.failure);
      expect(
        controller.state.recentItems.status,
        DashboardSectionStatus.loaded,
      );
      expect(
        controller.state.maintenanceAlerts.status,
        DashboardSectionStatus.loaded,
      );
    },
  );

  test('full failure produces total failure', () async {
    when(
      () => repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NetworkException(message: 'offline'));
    when(
      () => repository.fetchRecentItems(
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NetworkException(message: 'offline'));
    when(
      () => repository.fetchMaintenanceAlerts(
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NetworkException(message: 'offline'));

    await controller.load();

    expect(controller.state.hasAnyData, isFalse);
    expect(controller.state.hasTotalFailure, isTrue);
  });

  test(
    'refresh keeps previous loaded data while isRefreshing is true',
    () async {
      when(
        () =>
            repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => stats);
      when(
        () => repository.fetchRecentItems(
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => RecentItemsPage(
          page: 1,
          pageSize: 10,
          total: 1,
          items: recentItems,
        ),
      );
      when(
        () => repository.fetchMaintenanceAlerts(
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => alerts);

      await controller.load();

      final statsCompleter = Completer<GroupStatistics>();
      final recentCompleter = Completer<RecentItemsPage>();
      final alertsCompleter = Completer<List<MaintenanceAlert>>();

      when(
        () =>
            repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => statsCompleter.future);
      when(
        () => repository.fetchRecentItems(
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => recentCompleter.future);
      when(
        () => repository.fetchMaintenanceAlerts(
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => alertsCompleter.future);

      final refreshFuture = controller.refresh();
      await Future<void>.delayed(Duration.zero);

      expect(controller.state.isRefreshing, isTrue);
      expect(controller.state.stats.data?.totalItems, 48);
      expect(controller.state.recentItems.data, isNotEmpty);
      expect(controller.state.maintenanceAlerts.data, isNotEmpty);

      statsCompleter.complete(stats);
      recentCompleter.complete(
        RecentItemsPage(page: 1, pageSize: 10, total: 1, items: recentItems),
      );
      alertsCompleter.complete(alerts);
      await refreshFuture;

      expect(controller.state.isRefreshing, isFalse);
    },
  );

  void stubAll({
    Future<GroupStatistics> Function()? statsAnswer,
    Future<List<MaintenanceAlert>> Function()? alertsAnswer,
  }) {
    when(
      () => repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => statsAnswer?.call() ?? Future.value(stats));
    when(
      () => repository.fetchRecentItems(
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async =>
          RecentItemsPage(page: 1, pageSize: 10, total: 1, items: recentItems),
    );
    when(
      () => repository.fetchMaintenanceAlerts(
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => alertsAnswer?.call() ?? Future.value(alerts));
  }

  test(
    'a refresh with previous data is not reported as the initial load',
    () async {
      stubAll();
      await controller.load();

      final pending = Completer<GroupStatistics>();
      stubAll(statsAnswer: () => pending.future);
      final refresh = controller.refresh();
      await Future<void>.delayed(Duration.zero);

      // The screen swaps to a full-page loader on isInitialLoading; it
      // used to do so on every pull-to-refresh.
      expect(controller.state.stats.isLoading, isTrue);
      expect(controller.state.hasAnyData, isTrue);
      expect(controller.state.isInitialLoading, isFalse);

      pending.complete(stats);
      await refresh;
    },
  );

  test('a failed refresh with previous data is not a total failure', () async {
    stubAll();
    await controller.load();

    when(
      () => repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NetworkException(message: 'offline'));
    when(
      () => repository.fetchRecentItems(
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NetworkException(message: 'offline'));
    when(
      () => repository.fetchMaintenanceAlerts(
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NetworkException(message: 'offline'));
    await controller.refresh();

    expect(controller.state.stats.isFailure, isTrue);
    expect(controller.state.stats.data?.totalItems, 48);
    expect(controller.state.hasTotalFailure, isFalse);
  });

  test('a slow earlier response does not overwrite a newer one', () async {
    final slow = Completer<GroupStatistics>();
    stubAll(statsAnswer: () => slow.future);
    final first = controller.load();
    await Future<void>.delayed(Duration.zero);

    const newer = GroupStatistics(
      totalUsers: 2,
      totalItems: 49,
      totalLocations: 6,
      totalTags: 10,
      totalItemPrice: 13999,
      totalWithWarranty: 12,
    );
    stubAll(statsAnswer: () async => newer);
    await controller.load();
    expect(controller.state.stats.data?.totalItems, 49);

    slow.complete(stats); // 48, from the superseded request
    await first;
    expect(controller.state.stats.data?.totalItems, 49);
  });

  test('responses arriving after dispose are dropped silently', () async {
    final pending = Completer<GroupStatistics>();
    stubAll(statsAnswer: () => pending.future);
    final load = controller.load();
    await Future<void>.delayed(Duration.zero);

    controller.dispose();
    pending.complete(stats);
    // Used to throw "Tried to use DashboardController after dispose".
    await expectLater(load, completes);
  });

  test('background refreshes coalesce while one is running', () async {
    var statsCalls = 0;
    final gate = Completer<GroupStatistics>();
    stubAll(
      statsAnswer: () {
        statsCalls++;
        return statsCalls == 1 ? gate.future : Future.value(stats);
      },
    );

    final first = controller.refreshInBackground();
    controller.refreshInBackground();
    controller.refreshInBackground();
    controller.refreshInBackground();
    gate.complete(stats);
    await first;
    await Future<void>.delayed(Duration.zero);

    // One running reload + exactly one queued follow-up.
    expect(statsCalls, 2);
  });

  group('dashboardControllerProvider', () {
    ProviderContainer makeContainer() {
      final container = ProviderContainer(
        overrides: [
          dashboardRepositoryProvider.overrideWithValue(repository),
          wsEventStreamProvider.overrideWith((ref) => const Stream.empty()),
          onlineStatusProvider.overrideWith((ref) => Stream.value(true)),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    test('switching collection starts over with a fresh load', () async {
      stubAll();
      final container = makeContainer();
      container.read(activeGroupIdProvider.notifier).state = 'group-a';
      final sub = container.listen(dashboardControllerProvider, (_, _) {});
      final before = container.read(dashboardControllerProvider.notifier);
      await Future<void>.delayed(Duration.zero);

      // Same id again (startup re-sets it after fetching the group): no
      // rebuild.
      container.read(activeGroupIdProvider.notifier).state = 'group-a';
      await Future<void>.delayed(Duration.zero);
      expect(container.read(dashboardControllerProvider.notifier), before);

      container.read(activeGroupIdProvider.notifier).state = 'group-b';
      await Future<void>.delayed(Duration.zero);
      final after = container.read(dashboardControllerProvider.notifier);
      expect(after, isNot(before));
      verify(
        () =>
            repository.fetchStatistics(cancelToken: any(named: 'cancelToken')),
      ).called(2);
      sub.close();
    });
  });
}
