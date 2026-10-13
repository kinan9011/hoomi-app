import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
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
    this.typeFilter,
    this.error,
    required this.isRefreshing,
    this.lowStockSpools,
    this.lowStockSource = LowStockSource.local,
    this.lowStockError,
  });

  const PrintingSpoolsState.initial()
    : status = PrintingSpoolsStatus.initial,
      allSpools = const <SpoolOut>[],
      filteredSpools = const <SpoolOut>[],
      searchQuery = '',
      archivedFilter = null,
      typeFilter = null,
      error = null,
      isRefreshing = false,
      lowStockSpools = const <SpoolOut>[],
      lowStockSource = LowStockSource.local,
      lowStockError = null;

  final PrintingSpoolsStatus status;
  final List<SpoolOut> allSpools;
  final List<SpoolOut> filteredSpools;
  final String searchQuery;
  final bool? archivedFilter;

  /// Client-side filter on `FilamentOut.type` (e.g. `'filament'` vs `'bottle'`).
  /// `null` means "all types". Composes with [searchQuery] — both predicates
  /// must match for a spool to land in [filteredSpools].
  final String? typeFilter;
  final Object? error;
  final bool isRefreshing;

  /// Backend-provided low-stock list (uses `settings.lowStockThreshold`).
  /// When [lowStockSource] is [LowStockSource.local] we fall back to a
  /// client-side 10% calc so the dashboard always shows something.
  final List<SpoolOut>? lowStockSpools;
  final LowStockSource lowStockSource;
  final Object? lowStockError;

  PrintingSpoolsState copyWith({
    PrintingSpoolsStatus? status,
    List<SpoolOut>? allSpools,
    List<SpoolOut>? filteredSpools,
    String? searchQuery,
    bool? archivedFilter,
    bool clearArchivedFilter = false,
    String? typeFilter,
    bool clearTypeFilter = false,
    Object? error,
    bool clearError = false,
    bool? isRefreshing,
    List<SpoolOut>? lowStockSpools,
    LowStockSource? lowStockSource,
    Object? lowStockError,
    bool clearLowStockError = false,
  }) {
    return PrintingSpoolsState(
      status: status ?? this.status,
      allSpools: allSpools ?? this.allSpools,
      filteredSpools: filteredSpools ?? this.filteredSpools,
      searchQuery: searchQuery ?? this.searchQuery,
      archivedFilter: clearArchivedFilter
          ? null
          : (archivedFilter ?? this.archivedFilter),
      typeFilter: clearTypeFilter ? null : (typeFilter ?? this.typeFilter),
      error: clearError ? null : (error ?? this.error),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      lowStockSpools: lowStockSpools ?? this.lowStockSpools,
      lowStockSource: lowStockSource ?? this.lowStockSource,
      lowStockError: clearLowStockError
          ? null
          : (lowStockError ?? this.lowStockError),
    );
  }
}

enum LowStockSource { local, endpoint }

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingSpoolsControllerProvider =
    StateNotifierProvider<PrintingSpoolsController, PrintingSpoolsState>((ref) {
      // Rebuild for the new collection after a group switch.
      ref.watch(activeGroupIdProvider.select((id) => id));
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

  /// Bumped per [load]; an older response (e.g. the previous archived
  /// filter) must not overwrite a newer one.
  int _loadSeq = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Future<void> load() async {
    final seq = ++_loadSeq;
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
      if (!mounted || seq != _loadSeq) return;
      state = state.copyWith(
        status: spools.isEmpty
            ? PrintingSpoolsStatus.empty
            : PrintingSpoolsStatus.loaded,
        allSpools: spools,
        clearError: true,
      );
      _applyFilters();
      // Best-effort: refresh low-stock from the endpoint after a successful
      // spool list load. Failure falls back to local calc silently.
      unawaited(refreshLowStock());
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted || seq != _loadSeq) return;
      printError(error, null, '[PrintingSpoolsController] load failed');
      state = state.copyWith(
        status: state.allSpools.isEmpty
            ? PrintingSpoolsStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted || seq != _loadSeq) return;
      printError(error, null, '[PrintingSpoolsController] load failed');
      state = state.copyWith(
        status: state.allSpools.isEmpty
            ? PrintingSpoolsStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  /// Re-fetch the backend's low-stock list. On failure the local 10%
  /// fallback (see [_localLowStock]) stays in place and [lowStockSource]
  /// flips to [LowStockSource.local].
  Future<void> refreshLowStock() async {
    try {
      final low = await _repository.fetchLowStockSpools(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        lowStockSpools: low,
        lowStockSource: LowStockSource.endpoint,
        clearLowStockError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      // Fall back to local calc so the dashboard still has data.
      state = state.copyWith(
        lowStockSpools: _localLowStock(),
        lowStockSource: LowStockSource.local,
        lowStockError: error,
      );
    } catch (error) {
      if (!mounted) return;
      state = state.copyWith(
        lowStockSpools: _localLowStock(),
        lowStockSource: LowStockSource.local,
        lowStockError: error,
      );
    }
  }

  /// Spools under 10% remaining. Matches the threshold the backend uses
  /// by default (settings.lowStockThreshold = 0.10).
  List<SpoolOut> _localLowStock() {
    return state.allSpools
        .where(
          (s) => s.weightTotal > 0 && s.weightRemaining / s.weightTotal < 0.10,
        )
        .toList(growable: false);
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
    _searchDebounce = Timer(
      const Duration(milliseconds: Env.searchDebounceMsec),
      () {
        if (!mounted) return;
        state = state.copyWith(searchQuery: query);
        _applyFilters();
      },
    );
  }

  Future<void> setArchivedFilter(bool? archived) async {
    if (archived == null) {
      state = state.copyWith(clearArchivedFilter: true);
    } else {
      state = state.copyWith(archivedFilter: archived);
    }
    await load();
  }

  /// Client-side filter on `FilamentOut.type`. `null` clears the filter.
  /// No backend round-trip — just recomputes [filteredSpools] from the
  /// already-fetched [allSpools]. Composes with [searchQuery] inside
  /// [_applyFilters].
  void setTypeFilter(String? type) {
    if (type == null) {
      state = state.copyWith(clearTypeFilter: true);
    } else {
      state = state.copyWith(typeFilter: type);
    }
    _applyFilters();
  }

  Future<SpoolOut> createSpool(SpoolCreate request) async {
    final spool = await _repository.createSpool(
      request,
      cancelToken: _cancelToken,
    );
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

  /// Bulk archive / unarchive. Same semantics as [bulkDeleteSpools] —
  /// returns `affected` count, foreign IDs are silently dropped.
  /// Caller drives the snackbar copy.
  Future<int> bulkUpdateSpools(String action, List<String> ids) async {
    if (ids.isEmpty) return 0;
    final result = await _repository.bulkUpdateSpools(
      action,
      ids,
      cancelToken: _cancelToken,
    );
    await load();
    return result.affected;
  }

  void _applyFilters() {
    final query = state.searchQuery.toLowerCase().trim();
    final typeFilter = state.typeFilter;
    final hasQuery = query.isNotEmpty;
    final hasType = typeFilter != null && typeFilter.isNotEmpty;

    if (!hasQuery && !hasType) {
      state = state.copyWith(
        filteredSpools: state.allSpools,
        status: state.allSpools.isEmpty
            ? PrintingSpoolsStatus.empty
            : PrintingSpoolsStatus.loaded,
      );
      return;
    }

    final filtered = state.allSpools
        .where((spool) {
          if (hasType && (spool.filament?.type ?? '') != typeFilter) {
            return false;
          }
          if (hasQuery) {
            final filament = spool.filament;
            final fields = <String>[
              if (filament != null) filament.name,
              if (filament != null) filament.material,
              if (filament != null) filament.colorName,
              spool.notes,
              if (spool.lotNumber != null) spool.lotNumber!,
            ];
            if (!fields.any((f) => f.toLowerCase().contains(query))) {
              return false;
            }
          }
          return true;
        })
        .toList(growable: false);

    state = state.copyWith(
      filteredSpools: filtered,
      status: filtered.isEmpty
          ? PrintingSpoolsStatus.empty
          : PrintingSpoolsStatus.loaded,
    );

    // If we just changed the spool list and the endpoint result is stale,
    // recompute the local low-stock fallback so the dashboard stays in
    // sync until the next endpoint refresh lands.
    if (state.lowStockSource == LowStockSource.local) {
      state = state.copyWith(lowStockSpools: _localLowStock());
    }
  }
}
