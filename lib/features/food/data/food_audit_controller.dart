import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';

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
  FoodAuditController(this._repository)
    : super(const FoodAuditState.initial()) {
    load();
  }

  final FoodRepository _repository;
  static const int _limit = 20;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await _repository.fetchAuditLog(
        const FoodAuditLogQuery(limit: _limit, offset: 0),
      );
      if (!mounted) return;
      state = state.copyWith(
        entries: result.entries,
        total: result.total,
        offset: _limit,
        isLoading: false,
      );
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(isLoading: false, error: e);
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true);
    try {
      final result = await _repository.fetchAuditLog(
        FoodAuditLogQuery(limit: _limit, offset: state.offset),
      );
      if (!mounted) return;
      state = state.copyWith(
        entries: [...state.entries, ...result.entries],
        total: result.total,
        offset: state.offset + _limit,
        isLoadingMore: false,
      );
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(isLoadingMore: false, error: e);
    }
  }

  Future<void> refresh() => load();
}

final foodAuditControllerProvider =
    StateNotifierProvider.autoDispose<FoodAuditController, FoodAuditState>(
      (ref) => FoodAuditController(ref.watch(foodRepositoryProvider)),
    );
