import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/network/connectivity_service.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../models/dashboard_models.dart';
import 'dashboard_repository.dart';

enum DashboardSectionStatus { initial, loading, loaded, empty, failure }

class DashboardSection<T> {
  const DashboardSection({required this.status, this.data, this.error});

  const DashboardSection.initial()
    : status = DashboardSectionStatus.initial,
      data = null,
      error = null;

  final DashboardSectionStatus status;
  final T? data;
  final Object? error;

  bool get hasData => data != null;
  bool get isLoading => status == DashboardSectionStatus.loading;
  bool get isFailure => status == DashboardSectionStatus.failure;
  bool get isRenderable =>
      status == DashboardSectionStatus.loaded ||
      status == DashboardSectionStatus.empty;

  DashboardSection<T> copyWith({
    DashboardSectionStatus? status,
    T? data,
    Object? error,
    bool clearData = false,
    bool clearError = false,
  }) {
    return DashboardSection<T>(
      status: status ?? this.status,
      data: clearData ? null : (data ?? this.data),
      error: clearError ? null : (error ?? this.error),
    );
  }

  factory DashboardSection.loading({T? previousData}) {
    return DashboardSection<T>(
      status: DashboardSectionStatus.loading,
      data: previousData,
    );
  }

  factory DashboardSection.loaded(T data) {
    return DashboardSection<T>(
      status: DashboardSectionStatus.loaded,
      data: data,
    );
  }

  factory DashboardSection.empty({T? data}) {
    return DashboardSection<T>(
      status: DashboardSectionStatus.empty,
      data: data,
    );
  }

  factory DashboardSection.failure(Object error, {T? previousData}) {
    return DashboardSection<T>(
      status: DashboardSectionStatus.failure,
      data: previousData,
      error: error,
    );
  }
}

class DashboardState {
  const DashboardState({
    required this.stats,
    required this.recentItems,
    required this.maintenanceAlerts,
    this.isRefreshing = false,
  });

  const DashboardState.initial()
    : stats = const DashboardSection<GroupStatistics>.initial(),
      recentItems = const DashboardSection<List<RecentDashboardItem>>.initial(),
      maintenanceAlerts =
          const DashboardSection<List<MaintenanceAlert>>.initial(),
      isRefreshing = false;

  final DashboardSection<GroupStatistics> stats;
  final DashboardSection<List<RecentDashboardItem>> recentItems;
  final DashboardSection<List<MaintenanceAlert>> maintenanceAlerts;
  final bool isRefreshing;

  /// True once any section has something to show — including data kept
  /// from a previous load while a refresh is in flight or after it failed.
  /// Without the `hasData` arm every refresh flipped the whole screen to the
  /// full-page loader (and a failed refresh to the full-page error).
  bool get hasAnyData =>
      stats.isRenderable ||
      stats.hasData ||
      recentItems.isRenderable ||
      recentItems.hasData ||
      maintenanceAlerts.isRenderable ||
      maintenanceAlerts.hasData;

  bool get hasTotalFailure =>
      !hasAnyData &&
      stats.isFailure &&
      recentItems.isFailure &&
      maintenanceAlerts.isFailure;

  bool get isInitialLoading =>
      !hasAnyData &&
      (stats.isLoading || recentItems.isLoading || maintenanceAlerts.isLoading);

  DashboardState copyWith({
    DashboardSection<GroupStatistics>? stats,
    DashboardSection<List<RecentDashboardItem>>? recentItems,
    DashboardSection<List<MaintenanceAlert>>? maintenanceAlerts,
    bool? isRefreshing,
  }) {
    return DashboardState(
      stats: stats ?? this.stats,
      recentItems: recentItems ?? this.recentItems,
      maintenanceAlerts: maintenanceAlerts ?? this.maintenanceAlerts,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

final dashboardControllerProvider =
    StateNotifierProvider<DashboardController, DashboardState>((ref) {
      // Rebuild (fresh state + fresh requests) when the active collection
      // changes: the controller is kept alive by the shell, so without this
      // it kept showing the previous collection's numbers. `select` compares
      // by value, so re-setting the same id on startup is not a switch.
      ref.watch(activeGroupIdProvider.select((id) => id));

      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = DashboardController(
        repository: ref.read(dashboardRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

      // Server-side changes refresh in place (previous data stays visible);
      // invalidating the provider used to reset the screen to the loader.
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          final relevant =
              event.mapOrNull(
                itemCreated: (_) => true,
                itemUpdated: (_) => true,
                itemDeleted: (_) => true,
                locationMutated: (_) => true,
                tagMutated: (_) => true,
                maintenanceMutated: (_) => true,
              ) ??
              false;
          if (relevant) controller.refreshInBackground();
        });
      });

      // Coming back online: replace whatever the offline cache served.
      ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
        final wasOnline = prev?.valueOrNull ?? true;
        final isOnline = next.valueOrNull ?? false;
        if (isOnline && !wasOnline) controller.refreshInBackground();
      });

      return controller;
    });

class DashboardController extends StateNotifier<DashboardState> {
  DashboardController({
    required DashboardRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const DashboardState.initial());

  final DashboardRepository _repository;
  final CancelToken _cancelToken;

  // Per-section request generations. A response is applied only if no newer
  // request for the same section started meanwhile, so a slow earlier load
  // (initial load racing a pull-to-refresh, two WebSocket events in a row)
  // can't overwrite fresher data.
  int _statsGen = 0;
  int _recentGen = 0;
  int _alertsGen = 0;

  Future<void>? _backgroundRefresh;
  bool _backgroundRefreshQueued = false;

  Future<void> load() async {
    if (!mounted) return;
    state = state.copyWith(
      stats: DashboardSection<GroupStatistics>.loading(
        previousData: state.stats.data,
      ),
      recentItems: DashboardSection<List<RecentDashboardItem>>.loading(
        previousData: state.recentItems.data,
      ),
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loading(
        previousData: state.maintenanceAlerts.data,
      ),
    );

    await Future.wait<void>([
      _loadStats(),
      _loadRecentItems(),
      _loadMaintenanceAlerts(),
    ]);
  }

  Future<void> refresh() async {
    if (!mounted) return;
    state = state.copyWith(isRefreshing: true);
    try {
      await load();
    } finally {
      if (mounted) state = state.copyWith(isRefreshing: false);
    }
  }

  /// Reload triggered by a push (WebSocket event, reconnect). Bursts are
  /// coalesced: while one reload runs, further calls queue exactly one
  /// follow-up instead of firing a request round per event.
  Future<void> refreshInBackground() {
    final running = _backgroundRefresh;
    if (running != null) {
      _backgroundRefreshQueued = true;
      return running;
    }
    final future = _runBackgroundRefresh();
    _backgroundRefresh = future;
    return future;
  }

  Future<void> _runBackgroundRefresh() async {
    try {
      do {
        _backgroundRefreshQueued = false;
        await load();
      } while (_backgroundRefreshQueued && mounted);
    } finally {
      _backgroundRefresh = null;
    }
  }

  Future<void> reloadStats() async {
    if (!mounted) return;
    state = state.copyWith(
      stats: DashboardSection<GroupStatistics>.loading(
        previousData: state.stats.data,
      ),
    );
    await _loadStats();
  }

  Future<void> reloadRecentItems() async {
    if (!mounted) return;
    state = state.copyWith(
      recentItems: DashboardSection<List<RecentDashboardItem>>.loading(
        previousData: state.recentItems.data,
      ),
    );
    await _loadRecentItems();
  }

  Future<void> reloadMaintenanceAlerts() async {
    if (!mounted) return;
    state = state.copyWith(
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loading(
        previousData: state.maintenanceAlerts.data,
      ),
    );
    await _loadMaintenanceAlerts();
  }

  bool _isCancel(Object error) =>
      error is DioException && error.type == DioExceptionType.cancel;

  Future<void> _loadStats() async {
    final gen = ++_statsGen;
    bool current() => mounted && gen == _statsGen;
    try {
      final stats = await _repository.fetchStatistics(
        cancelToken: _cancelToken,
      );
      if (!current()) return;
      state = state.copyWith(
        stats: DashboardSection<GroupStatistics>.loaded(stats),
      );
    } catch (error, stackTrace) {
      if (_isCancel(error) || !current()) return;
      printError(error, stackTrace, '[DashboardController] _loadStats failed');
      state = state.copyWith(
        stats: DashboardSection<GroupStatistics>.failure(
          error,
          previousData: state.stats.data,
        ),
      );
    }
  }

  Future<void> _loadRecentItems() async {
    final gen = ++_recentGen;
    bool current() => mounted && gen == _recentGen;
    try {
      final page = await _repository.fetchRecentItems(
        cancelToken: _cancelToken,
      );
      if (!current()) return;
      final items = page.items;
      state = state.copyWith(
        recentItems: items.isEmpty
            ? DashboardSection<List<RecentDashboardItem>>.empty(data: items)
            : DashboardSection<List<RecentDashboardItem>>.loaded(items),
      );
    } catch (error, stackTrace) {
      if (_isCancel(error) || !current()) return;
      printError(
        error,
        stackTrace,
        '[DashboardController] _loadRecentItems failed',
      );
      state = state.copyWith(
        recentItems: DashboardSection<List<RecentDashboardItem>>.failure(
          error,
          previousData: state.recentItems.data,
        ),
      );
    }
  }

  Future<void> _loadMaintenanceAlerts() async {
    final gen = ++_alertsGen;
    bool current() => mounted && gen == _alertsGen;
    try {
      final alerts = await _repository.fetchMaintenanceAlerts(
        cancelToken: _cancelToken,
      );
      if (!current()) return;
      state = state.copyWith(
        maintenanceAlerts: alerts.isEmpty
            ? DashboardSection<List<MaintenanceAlert>>.empty(data: alerts)
            : DashboardSection<List<MaintenanceAlert>>.loaded(alerts),
      );
    } catch (error, stackTrace) {
      if (_isCancel(error) || !current()) return;
      printError(
        error,
        stackTrace,
        '[DashboardController] _loadMaintenanceAlerts failed',
      );
      state = state.copyWith(
        maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.failure(
          error,
          previousData: state.maintenanceAlerts.data,
        ),
      );
    }
  }
}
