import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../items/models/item_models.dart';
import 'maintenance_repository.dart';

enum MaintenanceFilterStatus { scheduled, completed }

enum MaintenanceLoadStatus { initial, loading, loaded, failure }

enum MaintenanceDateFilter { all, thisWeek, thisMonth }

class MaintenanceState {
  const MaintenanceState({
    required this.activeTab,
    required this.status,
    required this.entries,
    required this.isSubmitting,
    required this.isLoadingMore,
    required this.currentPage,
    required this.hasMore,
    this.dateFilter = MaintenanceDateFilter.all,
    this.error,
    this.mutationError,
  });

  const MaintenanceState.initial()
    : activeTab = MaintenanceFilterStatus.scheduled,
      status = MaintenanceLoadStatus.initial,
      entries = const <MaintenanceEntrySummary>[],
      isSubmitting = false,
      isLoadingMore = false,
      currentPage = 1,
      hasMore = true,
      dateFilter = MaintenanceDateFilter.all,
      error = null,
      mutationError = null;

  final MaintenanceFilterStatus activeTab;
  final MaintenanceLoadStatus status;
  final List<MaintenanceEntrySummary> entries;
  final bool isSubmitting;
  final bool isLoadingMore;
  final int currentPage;
  final bool hasMore;
  final MaintenanceDateFilter dateFilter;
  final Object? error;
  final Object? mutationError;

  MaintenanceState copyWith({
    MaintenanceFilterStatus? activeTab,
    MaintenanceLoadStatus? status,
    List<MaintenanceEntrySummary>? entries,
    bool? isSubmitting,
    bool? isLoadingMore,
    int? currentPage,
    bool? hasMore,
    MaintenanceDateFilter? dateFilter,
    Object? error,
    bool clearError = false,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return MaintenanceState(
      activeTab: activeTab ?? this.activeTab,
      status: status ?? this.status,
      entries: entries ?? this.entries,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      dateFilter: dateFilter ?? this.dateFilter,
      error: clearError ? null : (error ?? this.error),
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
    );
  }
}

// CRITICAL: No ..load() — widget initState triggers load via addPostFrameCallback
final maintenanceControllerProvider =
    StateNotifierProvider<MaintenanceController, MaintenanceState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = MaintenanceController(
        repository: ref.read(maintenanceRepositoryProvider),
        cancelToken: cancelToken,
      );

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(maintenanceMutated: (_) => ref.invalidateSelf());
        });
      });

      return controller;
    });

class MaintenanceController extends StateNotifier<MaintenanceState> {
  MaintenanceController({
    required MaintenanceRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const MaintenanceState.initial());

  final MaintenanceRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.entries.isEmpty
          ? MaintenanceLoadStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final page = await _repository.fetchMaintenance(
        status: state.activeTab.name,
        page: 1,
        pageSize: 25,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        status: MaintenanceLoadStatus.loaded,
        entries: page.items,
        currentPage: 1,
        hasMore: page.total > page.items.length,
        isLoadingMore:
            false, // defensive reset in case load() is called while loadMore is in-flight
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[MaintenanceController] load failed');
      state = state.copyWith(
        status: MaintenanceLoadStatus.failure,
        error: e,
        isLoadingMore: false,
      );
    } catch (error) {
      printError(error, null, '[MaintenanceController] load failed');
      state = state.copyWith(
        status: MaintenanceLoadStatus.failure,
        error: error,
        isLoadingMore: false,
      );
    }
  }

  Future<void> loadMore() async {
    if (!state.hasMore ||
        state.status == MaintenanceLoadStatus.loading ||
        state.isLoadingMore) {
      return;
    }
    state = state.copyWith(isLoadingMore: true);

    try {
      final nextPage = state.currentPage + 1;
      final page = await _repository.fetchMaintenance(
        status: state.activeTab.name,
        page: nextPage,
        pageSize: 25,
        cancelToken: _cancelToken,
      );
      final allEntries = [...state.entries, ...page.items];
      state = state.copyWith(
        entries: allEntries,
        currentPage: nextPage,
        hasMore: page.total > allEntries.length,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[MaintenanceController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, mutationError: e);
    } catch (error) {
      printError(error, null, '[MaintenanceController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, mutationError: error);
    }
  }

  void switchTab(MaintenanceFilterStatus tab) {
    state = state.copyWith(
      activeTab: tab,
      entries: const [],
      currentPage: 1,
      hasMore: true,
      dateFilter: MaintenanceDateFilter.all,
      clearError: true,
    );
    load();
  }

  Future<void> markComplete(MaintenanceEntrySummary entry) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.markComplete(
        entry.id,
        name: entry.name,
        cancelToken: _cancelToken,
      );
      await load();
      state = state.copyWith(isSubmitting: false);
    } on QueuedOfflineException catch (e) {
      await _onQueuedOffline(e);
    } catch (error) {
      printError(error, null, '[MaintenanceController] markComplete failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  void setDateFilter(MaintenanceDateFilter filter) =>
      state = state.copyWith(dateFilter: filter);

  Future<void> snooze(MaintenanceEntrySummary entry, Duration duration) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      final base = entry.scheduledDate ?? DateTime.now();
      final newDate = base.add(duration);
      await _repository.snoozeEntry(
        entry.id,
        name: entry.name,
        newScheduledDate: newDate,
        cancelToken: _cancelToken,
      );
      await load();
      state = state.copyWith(isSubmitting: false);
    } on QueuedOfflineException catch (e) {
      await _onQueuedOffline(e);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[MaintenanceController] snooze failed');
      state = state.copyWith(isSubmitting: false, mutationError: e);
    } catch (error) {
      printError(error, null, '[MaintenanceController] snooze failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  /// Snooze to an absolute date. The controller owns the arithmetic so the
  /// card does not need to pre-compute a Duration from a potentially stale
  /// DateTime.now() call.
  Future<void> snoozeToDate(
    MaintenanceEntrySummary entry,
    DateTime newScheduledDate,
  ) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.snoozeEntry(
        entry.id,
        name: entry.name,
        newScheduledDate: newScheduledDate,
        cancelToken: _cancelToken,
      );
      await load();
      state = state.copyWith(isSubmitting: false);
    } on QueuedOfflineException catch (e) {
      await _onQueuedOffline(e);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[MaintenanceController] snoozeToDate failed');
      state = state.copyWith(isSubmitting: false, mutationError: e);
    } catch (error) {
      printError(error, null, '[MaintenanceController] snoozeToDate failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  Future<void> deleteEntry(String entryId) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.deleteEntry(entryId, cancelToken: _cancelToken);
      await load();
      state = state.copyWith(isSubmitting: false);
    } on QueuedOfflineException catch (e) {
      await _onQueuedOffline(e);
    } catch (error) {
      printError(error, null, '[MaintenanceController] deleteEntry failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  /// A write that was queued in the offline outbox counts as a success:
  /// refresh from the local cache and surface the [QueuedOfflineException] as
  /// [MaintenanceState.mutationError] so the UI shows the "saved offline"
  /// snackbar instead of a failure.
  Future<void> _onQueuedOffline(QueuedOfflineException e) async {
    await load();
    state = state.copyWith(isSubmitting: false, mutationError: e);
  }

  void refresh() {
    state = state.copyWith(
      entries: const [],
      status: MaintenanceLoadStatus.loading,
      currentPage: 1,
      hasMore: true,
      clearError: true,
    );
    load();
  }
}
