import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';
import 'food_sync.dart';

class FoodAuditState {
  const FoodAuditState({
    required this.entries,
    required this.total,
    required this.isLoading,
    required this.isLoadingMore,
    required this.offset,
    this.error,
  });

  const FoodAuditState.initial()
    : entries = const <FoodAuditLogOut>[],
      total = 0,
      isLoading = false,
      isLoadingMore = false,
      offset = 0,
      error = null;

  final List<FoodAuditLogOut> entries;
  final int total;
  final bool isLoading;
  final bool isLoadingMore;
  final int offset;
  final Object? error;

  bool get hasMore => entries.length < total;

  FoodAuditState copyWith({
    List<FoodAuditLogOut>? entries,
    int? total,
    bool? isLoading,
    bool? isLoadingMore,
    int? offset,
    Object? error,
    bool clearError = false,
  }) {
    return FoodAuditState(
      entries: entries ?? this.entries,
      total: total ?? this.total,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      offset: offset ?? this.offset,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class FoodAuditController extends StateNotifier<FoodAuditState> {
  FoodAuditController(this._repository, {this.itemId})
    : super(const FoodAuditState.initial()) {
    load();
  }

  final FoodRepository _repository;

  /// One item's history (server filter `foodItemId`); null = every item.
  final String? itemId;
  static const int _limit = 20;

  int _generation = 0;
  String? _action;
  String? _from;

  /// Server-side action / start-time filters (null clears); reloads.
  Future<void> setFilters({String? action, DateTime? from}) {
    _action = action;
    _from = from?.toUtc().toIso8601String();
    return load();
  }

  FoodAuditLogQuery _query(int offset) => FoodAuditLogQuery(
    foodItemId: itemId,
    action: _action,
    from: _from,
    limit: _limit,
    offset: offset,
  );

  /// First page, newest first (`GET /food/audit` with the item and filters).
  Future<void> load() async {
    final generation = ++_generation;
    state = state.copyWith(
      isLoading: true,
      isLoadingMore: false,
      clearError: true,
    );
    try {
      final result = await _repository.fetchAuditLog(_query(0));
      if (!mounted || generation != _generation) return;
      state = state.copyWith(
        entries: result.entries,
        total: result.total,
        offset: result.entries.length,
        isLoading: false,
      );
    } catch (e) {
      if (!mounted || generation != _generation) return;
      state = state.copyWith(isLoading: false, error: e);
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;
    final generation = _generation;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    try {
      final result = await _repository.fetchAuditLog(_query(state.offset));
      if (!mounted || generation != _generation) return;
      // New writes shift the newest-first offsets; never list an entry twice.
      final seen = {for (final e in state.entries) e.id};
      state = state.copyWith(
        entries: [
          ...state.entries,
          ...result.entries.where((e) => seen.add(e.id)),
        ],
        total: result.total,
        offset: state.offset + result.entries.length,
        isLoadingMore: false,
      );
    } catch (e) {
      if (!mounted || generation != _generation) return;
      state = state.copyWith(isLoadingMore: false, error: e);
    }
  }

  Future<void> refresh() => load();
}

/// The audit log, or one item's history when the argument is an item id.
/// Reloads on a collection switch and after any food write (every item
/// create/delete/consume/restock is logged).
final foodAuditControllerProvider = StateNotifierProvider.autoDispose
    .family<FoodAuditController, FoodAuditState, String?>((ref, itemId) {
      final controller = FoodAuditController(
        ref.watch(foodRepositoryProvider),
        itemId: itemId,
      );
      watchFoodDataChanges(ref, onChange: controller.refresh);
      return controller;
    });
