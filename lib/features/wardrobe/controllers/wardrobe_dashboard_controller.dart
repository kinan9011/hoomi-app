// Wardrobe dashboard controller (Phase 3) — feeds WardrobeHomeScreen's real
// item-count / today-worn-count summary. Deliberately thin: it only reads
// `GET /items` (for a count — no pagination exists on this route, see
// items.md) and `GET /wear/today`, both already exposed by
// WardrobeItemsRepository. Lifecycle/planning counts (looks, lending,
// reports) stay Phase 4's job.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/wardrobe_items_repository.dart';

enum WardrobeDashboardStatus { initial, loading, loaded, failure }

class WardrobeDashboardState {
  const WardrobeDashboardState({
    required this.status,
    required this.itemCount,
    required this.todayWornCount,
    required this.isRefreshing,
    this.error,
  });

  const WardrobeDashboardState.initial()
    : status = WardrobeDashboardStatus.initial,
      itemCount = 0,
      todayWornCount = 0,
      isRefreshing = false,
      error = null;

  final WardrobeDashboardStatus status;
  final int itemCount;
  final int todayWornCount;
  final bool isRefreshing;
  final Object? error;

  WardrobeDashboardState copyWith({
    WardrobeDashboardStatus? status,
    int? itemCount,
    int? todayWornCount,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
  }) {
    return WardrobeDashboardState(
      status: status ?? this.status,
      itemCount: itemCount ?? this.itemCount,
      todayWornCount: todayWornCount ?? this.todayWornCount,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

final wardrobeDashboardControllerProvider =
    StateNotifierProvider<WardrobeDashboardController, WardrobeDashboardState>((
      ref,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WardrobeDashboardController(
        repository: ref.watch(wardrobeItemsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class WardrobeDashboardController
    extends StateNotifier<WardrobeDashboardState> {
  WardrobeDashboardController({
    required WardrobeItemsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeDashboardState.initial());

  final WardrobeItemsRepository _repository;
  final CancelToken _cancelToken;
  int _requestId = 0;

  Future<void> load() => _fetch(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch(showLoading: state.status != WardrobeDashboardStatus.loaded);
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  Future<void> _fetch({required bool showLoading}) async {
    final requestId = ++_requestId;
    if (showLoading) {
      state = state.copyWith(
        status: WardrobeDashboardStatus.loading,
        clearError: true,
      );
    }

    try {
      final items = await _repository.fetchItems(cancelToken: _cancelToken);
      final today = await _repository.fetchToday(cancelToken: _cancelToken);
      if (!mounted || requestId != _requestId) return;
      state = state.copyWith(
        status: WardrobeDashboardStatus.loaded,
        itemCount: items.length,
        todayWornCount: today.items.length,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted || requestId != _requestId) return;
      printError(e, null, '[WardrobeDashboardController] load failed');
      state = state.copyWith(status: WardrobeDashboardStatus.failure, error: e);
    } catch (error) {
      if (!mounted || requestId != _requestId) return;
      printError(error, null, '[WardrobeDashboardController] load failed');
      state = state.copyWith(
        status: WardrobeDashboardStatus.failure,
        error: error,
      );
    }
  }
}
