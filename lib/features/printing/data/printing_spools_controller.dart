import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';

// ─── Status Enum ─────────────────────────────────────────────────────────────

enum PrintingSpoolsStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingSpoolsState {
  const PrintingSpoolsState({
    required this.status,
    required this.allSpools,
    required this.filteredSpools,
    required this.searchQuery,
    this.archivedFilter,
    this.error,
    required this.isRefreshing,
  });

  const PrintingSpoolsState.initial()
    : status = PrintingSpoolsStatus.initial,
      allSpools = const <SpoolOut>[],
      filteredSpools = const <SpoolOut>[],
      searchQuery = '',
      archivedFilter = null,
      error = null,
      isRefreshing = false;

  final PrintingSpoolsStatus status;
  final List<SpoolOut> allSpools;
  final List<SpoolOut> filteredSpools;
  final String searchQuery;
  final bool? archivedFilter;
  final Object? error;
  final bool isRefreshing;

  PrintingSpoolsState copyWith({
    PrintingSpoolsStatus? status,
    List<SpoolOut>? allSpools,
    List<SpoolOut>? filteredSpools,
    String? searchQuery,
    bool? archivedFilter,
    bool clearArchivedFilter = false,
    Object? error,
    bool clearError = false,
    bool? isRefreshing,
  }) {
    return PrintingSpoolsState(
      status: status ?? this.status,
      allSpools: allSpools ?? this.allSpools,
      filteredSpools: filteredSpools ?? this.filteredSpools,
      searchQuery: searchQuery ?? this.searchQuery,
      archivedFilter:
          clearArchivedFilter ? null : (archivedFilter ?? this.archivedFilter),
      error: clearError ? null : (error ?? this.error),
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingSpoolsControllerProvider =
    StateNotifierProvider<PrintingSpoolsController, PrintingSpoolsState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingSpoolsController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingSpoolsController extends StateNotifier<PrintingSpoolsState> {
  PrintingSpoolsController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const PrintingSpoolsState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;
  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Future<void> load() async {
    state = state.copyWith(
      status: state.allSpools.isEmpty
          ? PrintingSpoolsStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final spools = await _repository.fetchSpools(
        archived: state.archivedFilter,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: spools.isEmpty
            ? PrintingSpoolsStatus.empty
            : PrintingSpoolsStatus.loaded,
        allSpools: spools,
        clearError: true,
      );
      _applyFilters();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[PrintingSpoolsController] load failed');
      state = state.copyWith(
        status: state.allSpools.isEmpty
            ? PrintingSpoolsStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingSpoolsController] load failed');
      state = state.copyWith(
        status: state.allSpools.isEmpty
            ? PrintingSpoolsStatus.failure
            : state.status,
        error: error,
      );
    }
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

  void setSearchQuery(String query) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: Env.searchDebounceMsec), () {
      if (!mounted) return;
      state = state.copyWith(searchQuery: query);
      _applyFilters();
    });
  }

  Future<void> setArchivedFilter(bool? archived) async {
    if (archived == null) {
      state = state.copyWith(clearArchivedFilter: true);
    } else {
      state = state.copyWith(archivedFilter: archived);
    }
    await load();
  }

  Future<SpoolOut> createSpool(SpoolCreate request) async {
    final spool = await _repository.createSpool(request, cancelToken: _cancelToken);
    await load();
    return spool;
  }

  Future<void> deleteSpool(String id) async {
    await _repository.deleteSpool(id, cancelToken: _cancelToken);
    await load();
  }

  /// Bulk-delete many spools in one round-trip, then re-list so the
  /// local cache matches whatever the server actually removed. Returns
  /// the `affected` count from the server (`0` is not an error — see
  /// divergence #1: foreign / cross-tenant IDs are silently ignored
  /// to avoid existence leaks). The caller drives the snackbar text.
  Future<int> bulkDeleteSpools(List<String> ids) async {
    if (ids.isEmpty) return 0;
    final result = await _repository.bulkDeleteSpools(
      ids,
      cancelToken: _cancelToken,
    );
    await load();
    return result.affected;
  }

  void _applyFilters() {
    final query = state.searchQuery.toLowerCase().trim();
    if (query.isEmpty) {
      state = state.copyWith(
        filteredSpools: state.allSpools,
        status: state.allSpools.isEmpty
            ? PrintingSpoolsStatus.empty
            : PrintingSpoolsStatus.loaded,
      );
      return;
    }

    final filtered = state.allSpools.where((spool) {
      final filament = spool.filament;
      final fields = <String>[
        if (filament != null) filament.name,
        if (filament != null) filament.material,
        spool.notes,
        if (spool.lotNumber != null) spool.lotNumber!,
      ];
      return fields.any((f) => f.toLowerCase().contains(query));
    }).toList(growable: false);

    state = state.copyWith(
      filteredSpools: filtered,
      status: filtered.isEmpty
          ? PrintingSpoolsStatus.empty
          : PrintingSpoolsStatus.loaded,
    );
  }
}
