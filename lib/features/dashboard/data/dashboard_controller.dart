import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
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

  bool get hasAnyData =>
      stats.isRenderable ||
      recentItems.isRenderable ||
      maintenanceAlerts.isRenderable;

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
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = DashboardController(
        repository: ref.read(dashboardRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            itemCreated: (_) => ref.invalidateSelf(),
            itemUpdated: (_) => ref.invalidateSelf(),
            itemDeleted: (_) => ref.invalidateSelf(),
          );
        });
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

  Future<void> load() async {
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
    state = state.copyWith(isRefreshing: true);
    try {
      await load();
    } finally {
      state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> reloadStats() async {
    state = state.copyWith(
      stats: DashboardSection<GroupStatistics>.loading(
        previousData: state.stats.data,
      ),
    );
    await _loadStats();
  }

  Future<void> reloadRecentItems() async {
    state = state.copyWith(
      recentItems: DashboardSection<List<RecentDashboardItem>>.loading(
        previousData: state.recentItems.data,
      ),
    );
    await _loadRecentItems();
  }

  Future<void> reloadMaintenanceAlerts() async {
    state = state.copyWith(
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loading(
        previousData: state.maintenanceAlerts.data,
      ),
    );
    await _loadMaintenanceAlerts();
  }

  Future<void> _loadStats() async {
    try {
      final stats = await _repository.fetchStatistics(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        stats: DashboardSection<GroupStatistics>.loaded(stats),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[DashboardController] _loadStats failed');
      state = state.copyWith(
        stats: DashboardSection<GroupStatistics>.failure(
          e,
          previousData: state.stats.data,
        ),
      );
    } catch (error) {
      printError(error, null, '[DashboardController] _loadStats failed');
      state = state.copyWith(
        stats: DashboardSection<GroupStatistics>.failure(
          error,
          previousData: state.stats.data,
        ),
      );
    }
  }

  Future<void> _loadRecentItems() async {
    try {
      final page = await _repository.fetchRecentItems(
        cancelToken: _cancelToken,
      );
      final items = page.items;
      state = state.copyWith(
        recentItems: items.isEmpty
            ? DashboardSection<List<RecentDashboardItem>>.empty(data: items)
            : DashboardSection<List<RecentDashboardItem>>.loaded(items),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[DashboardController] _loadRecentItems failed');
      state = state.copyWith(
        recentItems: DashboardSection<List<RecentDashboardItem>>.failure(
          e,
          previousData: state.recentItems.data,
        ),
      );
    } catch (error) {
      printError(error, null, '[DashboardController] _loadRecentItems failed');
      state = state.copyWith(
        recentItems: DashboardSection<List<RecentDashboardItem>>.failure(
          error,
          previousData: state.recentItems.data,
        ),
      );
    }
  }

  Future<void> _loadMaintenanceAlerts() async {
    try {
      final alerts = await _repository.fetchMaintenanceAlerts(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        maintenanceAlerts: alerts.isEmpty
            ? DashboardSection<List<MaintenanceAlert>>.empty(data: alerts)
            : DashboardSection<List<MaintenanceAlert>>.loaded(alerts),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(
        e,
        null,
        '[DashboardController] _loadMaintenanceAlerts failed',
      );
      state = state.copyWith(
        maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.failure(
          e,
          previousData: state.maintenanceAlerts.data,
        ),
      );
    } catch (error) {
      printError(
        error,
        null,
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
