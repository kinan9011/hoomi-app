// Wardrobe dashboard controller (Phase 3) — feeds WardrobeHomeScreen's
// item-count / today-worn-count summary from ONE request: `GET /wear/today?tz=`
// lists every active item (the daily check-off list) with `items_total` and
// the server-computed `worn_today` count for the device's calendar day.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_items_repository.dart';
import '../models/wardrobe_core_models.dart';
import 'wardrobe_ws_reload.dart';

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
      // Collection switch: rebuild so the counts belong to the new group.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeDashboardController(
        repository: ref.watch(wardrobeItemsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      // Wardrobe item, wear and move writes also send `item.mutation`.
      wardrobeReloadOnEvents(
        ref,
        (e) => e is WsEventItemUpdated,
        controller.refresh,
      );
      return controller;
    });

class WardrobeDashboardController
    extends StateNotifier<WardrobeDashboardState> {
  WardrobeDashboardController({
    required WardrobeItemsRepository repository,
    required CancelToken cancelToken,
    DateTime Function()? clock,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _clock = clock ?? DateTime.now,
       super(const WardrobeDashboardState.initial());

  final WardrobeItemsRepository _repository;
  final CancelToken _cancelToken;
  final DateTime Function() _clock;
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
      final today = await _repository.fetchToday(
        now: _clock(),
        cancelToken: _cancelToken,
      );
      if (!mounted || requestId != _requestId) return;
      state = state.copyWith(
        status: WardrobeDashboardStatus.loaded,
        itemCount: today.itemsTotal ?? today.items.length,
        todayWornCount: today.wornTodayTotal,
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
