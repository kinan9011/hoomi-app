import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../models/subscription_tracker_models.dart';
import 'subscription_tracker_repository.dart';
import 'subscription_tracker_sync.dart';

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

/// Rebuilt from scratch on active-group / user switch (no data from the
/// previous group or account survives). Writes made elsewhere on this device
/// trigger a silent reload that keeps search and filters.
final subscriptionTrackerListControllerProvider =
    StateNotifierProvider<
      SubscriptionTrackerListController,
      SubscriptionTrackerListState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final revision = ref.read(
        subscriptionTrackerDataRevisionProvider.notifier,
      );
      late final SubscriptionTrackerListController controller;
      watchSubscriptionTrackerChanges(
        ref,
        onChange: () => controller.load(),
        owner: () => controller,
      );
      controller = SubscriptionTrackerListController(
        repository: ref.read(subscriptionTrackerRepositoryProvider),
        cancelToken: cancelToken,
        // Captured now: the global notifier outlives this (possibly already
        // disposed) provider when a write completes after the page closed.
        onDataChanged: (source) => revision.bump(source: source),
      )..load();
      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class SubscriptionTrackerListController
    extends StateNotifier<SubscriptionTrackerListState> {
  SubscriptionTrackerListController({
    required SubscriptionTrackerRepository repository,
    required CancelToken cancelToken,
    void Function(Object source)? onDataChanged,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onDataChanged = onDataChanged,
       super(const SubscriptionTrackerListState.initial());

  final SubscriptionTrackerRepository _repository;
  final CancelToken _cancelToken;
  final void Function(Object source)? _onDataChanged;
  Timer? _searchDebounce;

  /// Incremented per [load]; responses from an older load are dropped so a
  /// slow request can't overwrite the result of a newer filter.
  int _loadSeq = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  // ─── Load / Refresh ─────────────────────────────────────────────────────────

  /// Loads every subscription matching the search and filters (all applied
  /// by the server), paging through the backend's 100-row cap. Sorting stays
  /// local (the "status" sort has no server key, and a re-sort needs no
  /// refetch).
  Future<void> load() async {
    final seq = ++_loadSeq;
    state = state.copyWith(
      status: state.allSubscriptions.isEmpty
          ? SubscriptionTrackerListStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final query = SubscriptionListQuery(
        search: state.searchQuery,
        category: state.categoryFilter,
        active: state.activeFilter,
        pausedOnly: state.pausedOnly,
      );
      final items = await _fetchAllPages(query);
      if (!mounted || seq != _loadSeq) return;
      state = state.copyWith(
        status: items.isEmpty
            ? SubscriptionTrackerListStatus.empty
            : SubscriptionTrackerListStatus.loaded,
        allSubscriptions: items,
        filteredSubscriptions: items,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadError(e, seq);
    } catch (error) {
      _onLoadError(error, seq);
    }
  }

  /// Pages through `GET /subscriptions` (server cap: 100 rows per page).
  Future<List<TrackedSubscriptionOut>> _fetchAllPages(
    SubscriptionListQuery query,
  ) async {
    const pageSize = 100;
    final merged = <TrackedSubscriptionOut>[];
    // Hard stop guards against a server that ignores `offset`.
    for (var guard = 0; guard < 100; guard++) {
      final page = await _repository.fetchSubscriptions(
        query: query.page(limit: pageSize, offset: merged.length),
        cancelToken: _cancelToken,
      );
      merged.addAll(page.data);
      if (page.data.length < pageSize || merged.length >= page.total) break;
    }
    return merged;
  }

  void _onLoadError(Object error, int seq) {
    if (!mounted || seq != _loadSeq) return;
    printError(error, null, '[SubscriptionTrackerListController] load failed');
    state = state.copyWith(
      status: state.allSubscriptions.isEmpty
          ? SubscriptionTrackerListStatus.failure
          : state.status,
      error: error,
    );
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

  /// Debounced server search over name, provider, category, payment method,
  /// notes and tags (case-insensitive).
  void setSearchQuery(String query) {
    _searchDebounce?.cancel();
    final trimmed = query.trim();
    void apply() {
      if (!mounted || trimmed == state.searchQuery) return;
      state = state.copyWith(searchQuery: trimmed);
      load();
    }

    if (trimmed.isEmpty) {
      apply(); // Clearing should feel instant.
    } else {
      _searchDebounce = Timer(
        Duration(milliseconds: Env.searchDebounceMsec),
        apply,
      );
    }
  }

  Future<void> applyFilters({
    String? category,
    bool? active,
    bool? pausedOnly,
  }) async {
    final changed =
        category != state.categoryFilter ||
        active != state.activeFilter ||
        (pausedOnly ?? state.pausedOnly) != state.pausedOnly;
    state = state.copyWith(
      categoryFilter: category,
      clearCategoryFilter: category == null,
      activeFilter: active,
      clearActiveFilter: active == null,
      pausedOnly: pausedOnly ?? state.pausedOnly,
    );
    if (changed || state.allSubscriptions.isEmpty) await load();
  }

  /// Sets the paused-only filter (server `status=paused`) and reloads.
  Future<void> setPausedOnly(bool value) async {
    if (value == state.pausedOnly) return;
    state = state.copyWith(pausedOnly: value);
    await load();
  }

  // ─── Create ──────────────────────────────────────────────────────────────────

  /// Creates a subscription. Returns the created row (so the caller can open
  /// its detail page) or `null` on failure; [SubscriptionTrackerListState.
  /// createError] then holds the error. Stats, upcoming, history and the
  /// list itself are refreshed.
  Future<TrackedSubscriptionOut?> createSubscription(
    TrackedSubscriptionCreate request,
  ) async {
    if (state.createStatus == SubscriptionTrackerMutationStatus.submitting) {
      return null;
    }
    state = state.copyWith(
      createStatus: SubscriptionTrackerMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      final created = await _repository.createSubscription(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return created;
      // Show it immediately; the reload below applies the filters.
      final items = [
        ...state.allSubscriptions.where((s) => s.id != created.id),
        created,
      ];
      state = state.copyWith(
        createStatus: SubscriptionTrackerMutationStatus.success,
        allSubscriptions: items,
        filteredSubscriptions: items,
        status: SubscriptionTrackerListStatus.loaded,
      );
      _onDataChanged?.call(this);
      unawaited(load());
      return created;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        if (mounted) {
          state = state.copyWith(
            createStatus: SubscriptionTrackerMutationStatus.idle,
          );
        }
        return null;
      }
      _onCreateError(e);
      return null;
    } catch (error) {
      _onCreateError(error);
      return null;
    }
  }

  void _onCreateError(Object error) {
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

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: SubscriptionTrackerMutationStatus.idle,
      clearCreateError: true,
    );
  }
}
