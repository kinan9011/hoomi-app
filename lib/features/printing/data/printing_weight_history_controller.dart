import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrintingWeightHistoryStatus { initial, loading, loaded, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingWeightHistoryState {
  const PrintingWeightHistoryState({
    required this.spoolId,
    required this.status,
    required this.entries,
    required this.page,
    required this.hasMore,
    required this.isLoadingMore,
    this.error,
  });

  const PrintingWeightHistoryState.initial(this.spoolId)
    : status = PrintingWeightHistoryStatus.initial,
      entries = const <WeightHistoryEntry>[],
      page = 0,
      hasMore = true,
      isLoadingMore = false,
      error = null;

  final String spoolId;
  final PrintingWeightHistoryStatus status;
  final List<WeightHistoryEntry> entries;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final Object? error;

  PrintingWeightHistoryState copyWith({
    PrintingWeightHistoryStatus? status,
    List<WeightHistoryEntry>? entries,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingWeightHistoryState(
      spoolId: spoolId,
      status: status ?? this.status,
      entries: entries ?? this.entries,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingWeightHistoryControllerProvider = StateNotifierProvider.autoDispose
    .family<
      PrintingWeightHistoryController,
      PrintingWeightHistoryState,
      String
    >((ref, spoolId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingWeightHistoryController(
        spoolId: spoolId,
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingWeightHistoryController
    extends StateNotifier<PrintingWeightHistoryState> {
  PrintingWeightHistoryController({
    required String spoolId,
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(PrintingWeightHistoryState.initial(spoolId));

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  /// Page size for the initial load and "load more" calls. The
  /// weight-history screen renders one tile per row, so 20 keeps
  /// both the response and the rebuild small.
  static const int _pageSize = 20;

  Future<void> load() async {
    state = state.copyWith(
      status: state.entries.isEmpty
          ? PrintingWeightHistoryStatus.loading
          : state.status,
      clearError: true,
    );
    try {
      final result = await _repository.fetchSpoolWeightHistory(
        state.spoolId,
        page: 1,
        limit: _pageSize,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: PrintingWeightHistoryStatus.loaded,
        entries: result.entries,
        page: 1,
        hasMore: result.entries.length >= _pageSize,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingWeightHistoryController] load failed',
      );
      state = state.copyWith(
        status: state.entries.isEmpty
            ? PrintingWeightHistoryStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingWeightHistoryController] load failed',
      );
      state = state.copyWith(
        status: state.entries.isEmpty
            ? PrintingWeightHistoryStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> refresh() => load();

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    final nextPage = state.page + 1;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    try {
      final result = await _repository.fetchSpoolWeightHistory(
        state.spoolId,
        page: nextPage,
        limit: _pageSize,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        entries: <WeightHistoryEntry>[...state.entries, ...result.entries],
        page: nextPage,
        hasMore: result.entries.length >= _pageSize,
        isLoadingMore: false,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingWeightHistoryController] loadMore failed',
      );
      state = state.copyWith(isLoadingMore: false, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingWeightHistoryController] loadMore failed',
      );
      state = state.copyWith(isLoadingMore: false, error: error);
    }
  }
}
