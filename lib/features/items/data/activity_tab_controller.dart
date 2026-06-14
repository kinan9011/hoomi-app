import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

enum ActivityTabStatus { initial, loading, loaded, failure }

class ActivityTabState {
  const ActivityTabState({
    required this.itemId,
    required this.status,
    required this.entries,
    required this.currentPage,
    required this.totalCount,
    required this.pageSize,
    this.selectedFilter,
    required this.isLoadingMore,
    required this.isLoadingMoreError,
    this.error,
  });

  const ActivityTabState.initial(String itemId)
      : itemId = itemId,
        status = ActivityTabStatus.initial,
        entries = const [],
        currentPage = 1,
        totalCount = 0,
        pageSize = 25,
        selectedFilter = null,
        isLoadingMore = false,
        isLoadingMoreError = false,
        error = null;

  final String itemId;
  final ActivityTabStatus status;
  final List<ActivityLogEntry> entries;
  final int currentPage;
  final int totalCount;
  final int pageSize;
  final String? selectedFilter;
  final bool isLoadingMore;
  final bool isLoadingMoreError;
  final Object? error;

  /// True when there are more pages to load.
  bool get hasMore => entries.length < totalCount;

  ActivityTabState copyWith({
    ActivityTabStatus? status,
    List<ActivityLogEntry>? entries,
    int? currentPage,
    int? totalCount,
    String? selectedFilter,
    bool clearSelectedFilter = false,
    bool? isLoadingMore,
    bool? isLoadingMoreError,
    Object? error,
    bool clearError = false,
  }) {
    return ActivityTabState(
      itemId: itemId,
      status: status ?? this.status,
      entries: entries ?? this.entries,
      currentPage: currentPage ?? this.currentPage,
      totalCount: totalCount ?? this.totalCount,
      pageSize: pageSize,
      selectedFilter: clearSelectedFilter ? null : (selectedFilter ?? this.selectedFilter),
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isLoadingMoreError: isLoadingMoreError ?? this.isLoadingMoreError,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Provider — does NOT call ..load().
/// Lazy load is triggered by the widget via addPostFrameCallback in initState (D-05).
final activityTabControllerProvider =
    StateNotifierProvider.autoDispose.family<ActivityTabController, ActivityTabState, String>(
  (ref, itemId) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    return ActivityTabController(
      itemId: itemId,
      repository: ref.read(itemsRepositoryProvider),
      cancelToken: cancelToken,
    );
    // NO ..load() — widget initState triggers load
  },
);

class ActivityTabController extends StateNotifier<ActivityTabState> {
  ActivityTabController({
    required String itemId,
    required ItemsRepository repository,
    required CancelToken cancelToken,
  })  : _repository = repository,
        _cancelToken = cancelToken,
        super(ActivityTabState.initial(itemId));

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  /// Load page 1 with the currently selected filter.
  Future<void> load() async {
    state = state.copyWith(
      status: ActivityTabStatus.loading,
      clearError: true,
    );
    try {
      final page = await _repository.fetchActivity(
        state.itemId,
        page: 1,
        pageSize: state.pageSize,
        eventType: state.selectedFilter,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        status: ActivityTabStatus.loaded,
        entries: page.items,
        currentPage: 1,
        totalCount: page.total,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ActivityTabController] load failed');
      state = state.copyWith(
        status: ActivityTabStatus.failure,
        error: e,
      );
    } catch (error) {
      printError(error, null, '[ActivityTabController] load failed');
      state = state.copyWith(
        status: ActivityTabStatus.failure,
        error: error,
      );
    }
  }

  /// Change the active filter chip.
  ///
  /// D-12 / Pitfall 7: resets page to 1 and clears entries BEFORE fetching
  /// so stale page-2 data never appears under a new filter.
  Future<void> setFilter(String? eventType) async {
    // Reset: clear entries, reset page, set new filter.
    state = state.copyWith(
      selectedFilter: eventType,
      clearSelectedFilter: eventType == null,
      entries: const [],
      currentPage: 1,
      totalCount: 0,
      clearError: true,
    );
    // load() reads state.selectedFilter which was just updated.
    await load();
  }

  /// Append the next page to the existing list (D-13: load-more, not infinite scroll).
  Future<void> loadMore() async {
    // Guard: no-op if nothing more to load or already loading more.
    if (!state.hasMore || state.isLoadingMore) return;

    state = state.copyWith(isLoadingMore: true);
    try {
      final nextPage = state.currentPage + 1;
      final page = await _repository.fetchActivity(
        state.itemId,
        page: nextPage,
        pageSize: state.pageSize,
        eventType: state.selectedFilter,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        entries: [...state.entries, ...page.items], // D-13: append, not replace
        currentPage: nextPage,
        totalCount: page.total,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ActivityTabController] loadMore failed');
      state = state.copyWith(
        isLoadingMore: false,
        isLoadingMoreError: true,
        error: e,
      );
    } catch (error) {
      printError(error, null, '[ActivityTabController] loadMore failed');
      state = state.copyWith(
        isLoadingMore: false,
        isLoadingMoreError: true,
        error: error,
      );
    }
  }
}
