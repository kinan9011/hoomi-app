import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../models/subscription_tracker_models.dart';
import 'subscription_tracker_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum SubscriptionTrackerListStatus { initial, loading, loaded, empty, failure }

enum SubscriptionTrackerMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class SubscriptionTrackerListState {
  const SubscriptionTrackerListState({
    required this.status,
    required this.allSubscriptions,
    required this.filteredSubscriptions,
    required this.searchQuery,
    this.categoryFilter,
    this.activeFilter,
    required this.pausedOnly,
    required this.isRefreshing,
    this.error,
    required this.createStatus,
    this.createError,
  });

  const SubscriptionTrackerListState.initial()
    : status = SubscriptionTrackerListStatus.initial,
      allSubscriptions = const <TrackedSubscriptionOut>[],
      filteredSubscriptions = const <TrackedSubscriptionOut>[],
      searchQuery = '',
      categoryFilter = null,
      activeFilter = null,
      pausedOnly = false,
      isRefreshing = false,
      error = null,
      createStatus = SubscriptionTrackerMutationStatus.idle,
      createError = null;

  final SubscriptionTrackerListStatus status;
  final List<TrackedSubscriptionOut> allSubscriptions;
  final List<TrackedSubscriptionOut> filteredSubscriptions;
  final String searchQuery;
  final String? categoryFilter;
  final bool? activeFilter;
  final bool pausedOnly;
  final bool isRefreshing;
  final Object? error;
  final SubscriptionTrackerMutationStatus createStatus;
  final Object? createError;

  SubscriptionTrackerListState copyWith({
    SubscriptionTrackerListStatus? status,
    List<TrackedSubscriptionOut>? allSubscriptions,
    List<TrackedSubscriptionOut>? filteredSubscriptions,
    String? searchQuery,
    String? categoryFilter,
    bool clearCategoryFilter = false,
    bool? activeFilter,
    bool clearActiveFilter = false,
    bool? pausedOnly,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    SubscriptionTrackerMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
  }) {
    return SubscriptionTrackerListState(
      status: status ?? this.status,
      allSubscriptions: allSubscriptions ?? this.allSubscriptions,
      filteredSubscriptions:
          filteredSubscriptions ?? this.filteredSubscriptions,
      searchQuery: searchQuery ?? this.searchQuery,
      categoryFilter: clearCategoryFilter
          ? null
          : (categoryFilter ?? this.categoryFilter),
      activeFilter: clearActiveFilter
          ? null
          : (activeFilter ?? this.activeFilter),
      pausedOnly: pausedOnly ?? this.pausedOnly,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      createStatus: createStatus ?? this.createStatus,
      createError: clearCreateError ? null : (createError ?? this.createError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final subscriptionTrackerListControllerProvider =
    StateNotifierProvider<
      SubscriptionTrackerListController,
      SubscriptionTrackerListState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SubscriptionTrackerListController(
        repository: ref.read(subscriptionTrackerRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class SubscriptionTrackerListController
    extends StateNotifier<SubscriptionTrackerListState> {
  SubscriptionTrackerListController({
    required SubscriptionTrackerRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const SubscriptionTrackerListState.initial());

  final SubscriptionTrackerRepository _repository;
  final CancelToken _cancelToken;
  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  // ─── Load / Refresh ─────────────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.allSubscriptions.isEmpty
          ? SubscriptionTrackerListStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final query = SubscriptionListQuery(
        category: state.categoryFilter,
        active: state.activeFilter,
      );
      final page = await _repository.fetchSubscriptions(
        query: query,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: page.data.isEmpty
            ? SubscriptionTrackerListStatus.empty
            : SubscriptionTrackerListStatus.loaded,
        allSubscriptions: page.data,
        clearError: true,
      );
      _applyLocalFilters();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SubscriptionTrackerListController] load failed');
      state = state.copyWith(
        status: state.allSubscriptions.isEmpty
            ? SubscriptionTrackerListStatus.failure
            : state.status,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SubscriptionTrackerListController] load failed',
      );
      state = state.copyWith(
        status: state.allSubscriptions.isEmpty
            ? SubscriptionTrackerListStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await load();
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  // ─── Filters ─────────────────────────────────────────────────────────────────

  void setSearchQuery(String query) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(Duration(milliseconds: Env.searchDebounceMsec), () {
      if (!mounted) return;
      state = state.copyWith(searchQuery: query);
      _applyLocalFilters();
    });
  }

  Future<void> applyFilters({
    String? category,
    bool? active,
    bool? pausedOnly,
  }) async {
    state = state.copyWith(
      categoryFilter: category,
      clearCategoryFilter: category == null,
      activeFilter: active,
      clearActiveFilter: active == null,
      pausedOnly: pausedOnly ?? state.pausedOnly,
    );
    // category and active require server-side refetch; pausedOnly is client-side
    await load();
  }

  /// Explicitly sets the [pausedOnly] client-side filter without triggering
  /// a server refetch. Parallel to [applyFilters] for server-side filters.
  void setPausedOnly(bool value) {
    state = state.copyWith(pausedOnly: value);
    _applyLocalFilters();
  }

  // ─── Create ──────────────────────────────────────────────────────────────────

  Future<void> createSubscription(TrackedSubscriptionCreate request) async {
    if (state.createStatus == SubscriptionTrackerMutationStatus.submitting) {
      return;
    }
    state = state.copyWith(
      createStatus: SubscriptionTrackerMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      await _repository.createSubscription(request, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        createStatus: SubscriptionTrackerMutationStatus.success,
      );
      if (!mounted) return;
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SubscriptionTrackerListController] createSubscription failed',
      );
      state = state.copyWith(
        createStatus: SubscriptionTrackerMutationStatus.failure,
        createError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SubscriptionTrackerListController] createSubscription failed',
      );
      state = state.copyWith(
        createStatus: SubscriptionTrackerMutationStatus.failure,
        createError: error,
      );
    }
  }

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: SubscriptionTrackerMutationStatus.idle,
      clearCreateError: true,
    );
  }

  // ─── Local Filters ───────────────────────────────────────────────────────────

  void _applyLocalFilters() {
    var items = state.allSubscriptions;

    // Client-side: paused filter
    if (state.pausedOnly) {
      items = items.where((s) => s.isPaused).toList(growable: false);
    }

    // Client-side: text search on name
    final query = state.searchQuery.toLowerCase().trim();
    if (query.isNotEmpty) {
      items = items
          .where((s) => s.name.toLowerCase().contains(query))
          .toList(growable: false);
    }

    // Do NOT touch status here — status reflects the last server fetch outcome.
    // UI should derive empty-state display from filteredSubscriptions.isEmpty.
    state = state.copyWith(filteredSubscriptions: items);
  }
}
