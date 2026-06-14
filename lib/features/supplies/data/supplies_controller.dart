import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../models/supplies_models.dart';
import 'supplies_detail_controller.dart';
import 'supplies_repository.dart';

// ─── Status Enum ─────────────────────────────────────────────────────────────

enum SuppliesStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class SuppliesState {
  const SuppliesState({
    required this.query,
    required this.items,
    required this.total,
    required this.status,
    required this.isRefreshing,
    required this.isLoadingMore,
    this.error,
    this.appendError,
    this.createStatus = SuppliesMutationStatus.idle,
    this.createError,
  });

  const SuppliesState.initial()
    : query = const SupplyItemQuery(),
      items = const <SupplyItemOut>[],
      total = 0,
      status = SuppliesStatus.initial,
      isRefreshing = false,
      isLoadingMore = false,
      error = null,
      appendError = null,
      createStatus = SuppliesMutationStatus.idle,
      createError = null;

  final SupplyItemQuery query;
  final List<SupplyItemOut> items;
  final int total;
  final SuppliesStatus status;
  final bool isRefreshing;
  final bool isLoadingMore;
  final Object? error;
  final Object? appendError;
  final SuppliesMutationStatus createStatus;
  final Object? createError;

  bool get hasMore => items.length < total;

  SuppliesState copyWith({
    SupplyItemQuery? query,
    List<SupplyItemOut>? items,
    int? total,
    SuppliesStatus? status,
    bool? isRefreshing,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
    Object? appendError,
    bool clearAppendError = false,
    SuppliesMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
  }) {
    return SuppliesState(
      query: query ?? this.query,
      items: items ?? this.items,
      total: total ?? this.total,
      status: status ?? this.status,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
      appendError: clearAppendError ? null : (appendError ?? this.appendError),
      createStatus: createStatus ?? this.createStatus,
      createError: clearCreateError ? null : (createError ?? this.createError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final suppliesControllerProvider =
    StateNotifierProvider<SuppliesController, SuppliesState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = SuppliesController(
        repository: ref.read(suppliesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            suppliesMutated: (_) => ref.invalidateSelf(),
          );
        });
      });

      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class SuppliesController extends StateNotifier<SuppliesState> {
  SuppliesController({
    required SuppliesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const SuppliesState.initial());

  final SuppliesRepository _repository;
  final CancelToken _cancelToken;
  Timer? _searchDebounce;
  int _requestId = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Future<void> load() async {
    await _loadPage(
      query: state.query.copyWith(page: 1),
      showLoadingState: true,
      refreshing: false,
    );
  }

  Future<void> refresh() async {
    state = state.copyWith(
      isRefreshing: true,
      clearError: true,
      clearAppendError: true,
    );

    try {
      await _loadPage(
        query: state.query.copyWith(page: 1),
        showLoadingState: state.items.isEmpty,
        refreshing: true,
      );
    } finally {
      state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> retry() => load();

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) {
      return;
    }

    final requestId = ++_requestId;
    state = state.copyWith(isLoadingMore: true, clearAppendError: true);
    try {
      final pageSize = state.query.pageSize ?? 25;
      final nextPage = (state.items.length ~/ pageSize) + 1;
      final nextQuery = state.query.copyWith(
        page: nextPage,
        pageSize: pageSize,
      );
      final page = await _repository.fetchSupplyItems(nextQuery, cancelToken: _cancelToken);
      if (requestId != _requestId) return;
      final combined = [...state.items, ...page.items];
      state = state.copyWith(
        query: nextQuery,
        items: combined,
        total: page.total,
        status:
            combined.isEmpty ? SuppliesStatus.empty : SuppliesStatus.loaded,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      printError(e, null, '[SuppliesController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: e);
    } catch (error) {
      if (requestId != _requestId) return;
      printError(error, null, '[SuppliesController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: error);
    } finally {
      if (mounted && requestId == _requestId && state.isLoadingMore) {
        state = state.copyWith(isLoadingMore: false);
      }
    }
  }

  // Passing null for any parameter preserves the existing value for that filter.
  // To remove all active filters entirely, call clearFilters() instead.
  Future<void> applyFilters({
    String? categoryId,
    String? locationId,
    String? search,
    int? pageSize,
  }) {
    return _applyQuery(
      state.query.copyWith(
        categoryId: categoryId ?? state.query.categoryId,
        locationId: locationId ?? state.query.locationId,
        search: search ?? state.query.search,
        pageSize: pageSize ?? state.query.pageSize,
        page: 1,
      ),
    );
  }

  Future<void> clearFilters() {
    return _applyQuery(const SupplyItemQuery());
  }

  Future<void> createItem(SupplyItemCreate request) async {
    if (state.createStatus == SuppliesMutationStatus.submitting) return;
    state = state.copyWith(
      createStatus: SuppliesMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      await _repository.createSupplyItem(request, cancelToken: _cancelToken);
      state = state.copyWith(createStatus: SuppliesMutationStatus.success);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SuppliesController] createItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: e,
      );
    } catch (error) {
      printError(error, null, '[SuppliesController] createItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: error,
      );
    }
  }

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: SuppliesMutationStatus.idle,
      clearCreateError: true,
    );
  }

  Future<void> _applyQuery(SupplyItemQuery query) async {
    _searchDebounce?.cancel();
    await _loadPage(query: query, showLoadingState: true, refreshing: false);
  }

  Future<void> _loadPage({
    required SupplyItemQuery query,
    required bool showLoadingState,
    required bool refreshing,
  }) async {
    final requestId = ++_requestId;
    final previousItems = state.items;

    if (showLoadingState) {
      state = state.copyWith(
        query: query,
        status:
            previousItems.isEmpty ? SuppliesStatus.loading : state.status,
        clearError: true,
        clearAppendError: true,
      );
    } else {
      state = state.copyWith(
        query: query,
        clearError: true,
        clearAppendError: true,
      );
    }

    try {
      final page = await _repository.fetchSupplyItems(query, cancelToken: _cancelToken);
      if (requestId != _requestId) {
        return;
      }

      state = state.copyWith(
        query: query,
        items: page.items,
        total: page.total,
        status:
            page.items.isEmpty ? SuppliesStatus.empty : SuppliesStatus.loaded,
        clearError: true,
        clearAppendError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) {
        return;
      }

      printError(e, null, '[SuppliesController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? SuppliesStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      if (requestId != _requestId) {
        return;
      }

      printError(error, null, '[SuppliesController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? SuppliesStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }
}
