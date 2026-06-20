import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ReadingHistoryStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ReadingHistoryState {
  const ReadingHistoryState({
    required this.meterId,
    required this.status,
    required this.readings,
    required this.currentPage,
    required this.totalCount,
    required this.pageSize,
    required this.isLoadingMore,
    required this.isLoadingMoreError,
    this.error,
  });

  const ReadingHistoryState.initial(this.meterId)
    : status = ReadingHistoryStatus.initial,
      readings = const [],
      currentPage = 1,
      totalCount = 0,
      pageSize = 25,
      isLoadingMore = false,
      isLoadingMoreError = false,
      error = null;

  final String meterId;
  final ReadingHistoryStatus status;
  final List<MeterReadingOut> readings;
  final int currentPage;
  final int totalCount;
  final int pageSize;
  final bool isLoadingMore;
  final bool isLoadingMoreError;
  final Object? error;

  /// True when there are more pages to load.
  bool get hasMore => readings.length < totalCount;

  ReadingHistoryState copyWith({
    ReadingHistoryStatus? status,
    List<MeterReadingOut>? readings,
    int? currentPage,
    int? totalCount,
    bool? isLoadingMore,
    bool? isLoadingMoreError,
    Object? error,
    bool clearError = false,
  }) {
    return ReadingHistoryState(
      meterId: meterId,
      status: status ?? this.status,
      readings: readings ?? this.readings,
      currentPage: currentPage ?? this.currentPage,
      totalCount: totalCount ?? this.totalCount,
      pageSize: pageSize,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isLoadingMoreError: isLoadingMoreError ?? this.isLoadingMoreError,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

/// Provider — does NOT call ..load().
/// Lazy load is triggered by the widget via addPostFrameCallback in initState.
final readingHistoryControllerProvider = StateNotifierProvider.autoDispose
    .family<ReadingHistoryController, ReadingHistoryState, String>((
      ref,
      meterId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ReadingHistoryController(
        meterId: meterId,
        repository: ref.read(utilitiesRepositoryProvider),
        cancelToken: cancelToken,
      );
      // NO ..load() — widget initState triggers load
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ReadingHistoryController extends StateNotifier<ReadingHistoryState> {
  ReadingHistoryController({
    required String meterId,
    required UtilitiesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(ReadingHistoryState.initial(meterId));

  final UtilitiesRepository _repository;
  final CancelToken _cancelToken;

  /// Load page 1.
  Future<void> load() async {
    state = state.copyWith(
      status: ReadingHistoryStatus.loading,
      clearError: true,
    );
    try {
      final page = await _repository.fetchReadings(
        state.meterId,
        page: 1,
        limit: state.pageSize,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        status: page.readings.isEmpty
            ? ReadingHistoryStatus.empty
            : ReadingHistoryStatus.loaded,
        readings: page.readings,
        currentPage: 1,
        totalCount: page.total,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ReadingHistoryController] load failed');
      state = state.copyWith(status: ReadingHistoryStatus.failure, error: e);
    } catch (error) {
      printError(error, null, '[ReadingHistoryController] load failed');
      state = state.copyWith(
        status: ReadingHistoryStatus.failure,
        error: error,
      );
    }
  }

  /// Append the next page to the existing list.
  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoadingMore) return;

    state = state.copyWith(isLoadingMore: true);
    try {
      final nextPage = state.currentPage + 1;
      final page = await _repository.fetchReadings(
        state.meterId,
        page: nextPage,
        limit: state.pageSize,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        readings: [...state.readings, ...page.readings],
        currentPage: nextPage,
        totalCount: page.total,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ReadingHistoryController] loadMore failed');
      state = state.copyWith(
        isLoadingMore: false,
        isLoadingMoreError: true,
        error: e,
      );
    } catch (error) {
      printError(error, null, '[ReadingHistoryController] loadMore failed');
      state = state.copyWith(
        isLoadingMore: false,
        isLoadingMoreError: true,
        error: error,
      );
    }
  }

  /// Reset pagination and reload from page 1.
  Future<void> refresh() async {
    state = state.copyWith(
      readings: const [],
      currentPage: 1,
      totalCount: 0,
      isLoadingMore: false,
      isLoadingMoreError: false,
      clearError: true,
    );
    await load();
  }
}
