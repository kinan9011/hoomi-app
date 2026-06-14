import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

enum MoveHistoryTabStatus { initial, loading, loaded, failure }

class MoveHistoryTabState {
  const MoveHistoryTabState({
    required this.itemId,
    required this.status,
    required this.items,
    this.nextCursor,
    required this.isLoadingMore,
    this.error,
  });

  const MoveHistoryTabState.initial(String itemId)
      : itemId = itemId,
        status = MoveHistoryTabStatus.initial,
        items = const [],
        nextCursor = null,
        isLoadingMore = false,
        error = null;

  final String itemId;
  final MoveHistoryTabStatus status;
  final List<ItemMoveEvent> items;
  final String? nextCursor;
  final bool isLoadingMore;
  final Object? error;

  bool get hasMore => nextCursor != null;

  MoveHistoryTabState copyWith({
    MoveHistoryTabStatus? status,
    List<ItemMoveEvent>? items,
    String? nextCursor,
    bool clearNextCursor = false,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
  }) {
    return MoveHistoryTabState(
      itemId: itemId,
      status: status ?? this.status,
      items: items ?? this.items,
      nextCursor: clearNextCursor ? null : (nextCursor ?? this.nextCursor),
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Provider — does NOT call ..load().
/// Lazy load is triggered by the widget via addPostFrameCallback in initState.
final itemMoveHistoryProvider =
    StateNotifierProvider.autoDispose.family<ItemMoveHistoryNotifier, MoveHistoryTabState, String>(
  (ref, itemId) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    return ItemMoveHistoryNotifier(
      itemId: itemId,
      repository: ref.read(itemsRepositoryProvider),
      cancelToken: cancelToken,
    );
    // NO ..load() — widget initState triggers load
  },
);

class ItemMoveHistoryNotifier extends StateNotifier<MoveHistoryTabState> {
  ItemMoveHistoryNotifier({
    required String itemId,
    required ItemsRepository repository,
    required CancelToken cancelToken,
  })  : _repository = repository,
        _cancelToken = cancelToken,
        super(MoveHistoryTabState.initial(itemId));

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: MoveHistoryTabStatus.loading,
      items: const [],
      clearNextCursor: true,
      clearError: true,
    );
    try {
      final page = await _repository.fetchMoveHistory(
        state.itemId,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        status: MoveHistoryTabStatus.loaded,
        items: page.items,
        nextCursor: page.nextCursor,
        clearNextCursor: page.nextCursor == null,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[MoveHistoryTabController] load failed');
      state = state.copyWith(
        status: MoveHistoryTabStatus.failure,
        error: e,
      );
    } catch (error, stack) {
      printError(error, stack, '[MoveHistoryTabController] load failed');
      state = state.copyWith(
        status: MoveHistoryTabStatus.failure,
        error: error,
      );
    }
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoadingMore) return;

    state = state.copyWith(isLoadingMore: true);
    try {
      final page = await _repository.fetchMoveHistory(
        state.itemId,
        cursor: state.nextCursor,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        items: [...state.items, ...page.items],
        nextCursor: page.nextCursor,
        clearNextCursor: page.nextCursor == null,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[MoveHistoryTabController] loadMore failed');
      state = state.copyWith(
        isLoadingMore: false,
        error: e,
      );
    } catch (error, stack) {
      printError(error, stack, '[MoveHistoryTabController] loadMore failed');
      state = state.copyWith(
        isLoadingMore: false,
        error: error,
      );
    }
  }
}
