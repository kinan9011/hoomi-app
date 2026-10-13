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

  /// True when the server pages oldest-first. The readings list endpoint
  /// returns ASC with a fixed page size and ignores `order`, so the newest
  /// readings sit on the last page; paging then walks backwards.
  bool _serverAscending = false;

  static List<MeterReadingOut> _newestFirst(Iterable<MeterReadingOut> items) {
    final byId = <String, MeterReadingOut>{for (final r in items) r.id: r};
    return byId.values.toList()
      ..sort((a, b) => b.readingAt.compareTo(a.readingAt));
  }

  /// Load the newest page.
  Future<void> load() async {
    state = state.copyWith(
      status: ReadingHistoryStatus.loading,
      clearError: true,
    );
    try {
      final first = await _repository.fetchReadings(
        state.meterId,
        page: 1,
        limit: state.pageSize,
        cancelToken: _cancelToken,
      );
      final items = first.items;
      _serverAscending =
          items.length > 1 &&
          items.first.readingAt.isBefore(items.last.readingAt);
      var readings = items;
      var currentPage = 1;
      if (_serverAscending && first.total > items.length && items.isNotEmpty) {
        final size = items.length;
        currentPage = (first.total + size - 1) ~/ size;
        final last = await _repository.fetchReadings(
          state.meterId,
          page: currentPage,
          limit: state.pageSize,
          cancelToken: _cancelToken,
        );
        readings = last.items;
        // A short last page: also pull the one before it so the screen has a
        // full page of recent readings.
        if (last.items.length < size && currentPage > 1) {
          currentPage -= 1;
          final prev = currentPage == 1
              ? items
              : (await _repository.fetchReadings(
                  state.meterId,
                  page: currentPage,
                  limit: state.pageSize,
                  cancelToken: _cancelToken,
                )).items;
          readings = [...readings, ...prev];
        }
      }
      state = state.copyWith(
        status: readings.isEmpty
            ? ReadingHistoryStatus.empty
            : ReadingHistoryStatus.loaded,
        readings: _newestFirst(readings),
        currentPage: currentPage,
        totalCount: first.total,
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

  /// Append the next (older) page to the existing list.
  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoadingMore) return;
    final nextPage = _serverAscending
        ? state.currentPage - 1
        : state.currentPage + 1;
    if (nextPage < 1) return;

    state = state.copyWith(isLoadingMore: true);
    try {
      final page = await _repository.fetchReadings(
        state.meterId,
        page: nextPage,
        limit: state.pageSize,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        readings: _newestFirst([...state.readings, ...page.items]),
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

  /// Optimistically remove a reading and call the repository. Rolls back on
  /// failure.
  Future<void> deleteReading(String meterId, String readingId) async {
    final prev = state.readings;
    state = state.copyWith(
      readings: prev.where((r) => r.id != readingId).toList(growable: false),
      totalCount: state.totalCount > 0 ? state.totalCount - 1 : 0,
    );
    try {
      await _repository.deleteReading(
        meterId,
        readingId,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[ReadingHistoryController] deleteReading failed',
      );
      state = state.copyWith(
        readings: prev,
        totalCount: state.totalCount + 1,
        status: ReadingHistoryStatus.loaded,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ReadingHistoryController] deleteReading failed',
      );
      state = state.copyWith(
        readings: prev,
        totalCount: state.totalCount + 1,
        status: ReadingHistoryStatus.loaded,
        error: error,
      );
    }
  }

  /// Replace a reading in-place with the server response. On failure the
  /// previous reading value is restored.
  Future<void> patchReading(
    String meterId,
    String readingId, {
    double? value,
    DateTime? readingAt,
  }) async {
    if (value == null && readingAt == null) {
      throw ArgumentError(
        'patchReading requires at least one of value or readingAt',
      );
    }
    final prev = state.readings;
    MeterReadingOut? previous;
    for (final r in prev) {
      if (r.id == readingId) {
        previous = r;
        break;
      }
    }
    try {
      final updated = await _repository.patchReading(
        meterId,
        readingId,
        MeterReadingUpdate(value: value, readingAt: readingAt),
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        readings: state.readings
            .map((r) => r.id == readingId ? updated : r)
            .toList(growable: false),
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ReadingHistoryController] patchReading failed');
      if (previous != null) {
        state = state.copyWith(readings: prev, error: error);
      } else {
        state = state.copyWith(error: error);
      }
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ReadingHistoryController] patchReading failed');
      if (previous != null) {
        state = state.copyWith(readings: prev, error: error);
      } else {
        state = state.copyWith(error: error);
      }
    }
  }
}
