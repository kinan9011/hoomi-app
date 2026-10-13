import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

enum PrintingCatalogStatus {
  initial,
  loading,
  refreshing,
  loaded,
  empty,
  failure,
}

class PrintingCatalogState {
  const PrintingCatalogState({
    required this.status,
    required this.query,
    this.filterMaterial,
    this.filterManufacturer,
    this.filterDiameter,
    required this.page,
    required this.pageSize,
    required this.total,
    required this.totalPages,
    required this.items,
    required this.isRefreshing,
    this.error,
    this.selected = const <String, ExternalFilament>{},
    this.previewItems = const <ExternalFilament>[],
    this.previewSourceFormat = '',
    this.isPreviewActive = false,
  });

  const PrintingCatalogState.initial()
    : status = PrintingCatalogStatus.initial,
      query = '',
      filterMaterial = null,
      filterManufacturer = null,
      filterDiameter = null,
      page = 1,
      pageSize = 20,
      total = 0,
      totalPages = 0,
      items = const <ExternalFilament>[],
      isRefreshing = false,
      error = null,
      selected = const <String, ExternalFilament>{},
      previewItems = const <ExternalFilament>[],
      previewSourceFormat = '',
      isPreviewActive = false;

  final PrintingCatalogStatus status;
  final String query;
  final String? filterMaterial;
  final String? filterManufacturer;
  final double? filterDiameter;
  final int page;
  final int pageSize;
  final int total;
  final int totalPages;
  final List<ExternalFilament> items;
  final bool isRefreshing;
  final Object? error;
  final Map<String, ExternalFilament> selected;

  /// When [isPreviewActive] is true, the table renders [previewItems] in
  /// place of the cached official catalog with a "Preview" source chip.
  /// The URL is intentionally not stored per task spec (one-time, never
  /// persisted).
  final List<ExternalFilament> previewItems;
  final String previewSourceFormat;
  final bool isPreviewActive;

  int get selectedCount => selected.length;
  bool isSelected(String id) => selected.containsKey(id);
  bool get isOverSelectionCap => selected.length > 100;

  PrintingCatalogState copyWith({
    PrintingCatalogStatus? status,
    String? query,
    String? filterMaterial,
    bool clearMaterial = false,
    String? filterManufacturer,
    bool clearManufacturer = false,
    double? filterDiameter,
    bool clearDiameter = false,
    int? page,
    int? pageSize,
    int? total,
    int? totalPages,
    List<ExternalFilament>? items,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    Map<String, ExternalFilament>? selected,
    List<ExternalFilament>? previewItems,
    String? previewSourceFormat,
    bool? isPreviewActive,
  }) => PrintingCatalogState(
    status: status ?? this.status,
    query: query ?? this.query,
    filterMaterial: clearMaterial
        ? null
        : (filterMaterial ?? this.filterMaterial),
    filterManufacturer: clearManufacturer
        ? null
        : (filterManufacturer ?? this.filterManufacturer),
    filterDiameter: clearDiameter
        ? null
        : (filterDiameter ?? this.filterDiameter),
    page: page ?? this.page,
    pageSize: pageSize ?? this.pageSize,
    total: total ?? this.total,
    totalPages: totalPages ?? this.totalPages,
    items: items ?? this.items,
    isRefreshing: isRefreshing ?? this.isRefreshing,
    selected: selected ?? this.selected,
    previewItems: previewItems ?? this.previewItems,
    previewSourceFormat: previewSourceFormat ?? this.previewSourceFormat,
    isPreviewActive: isPreviewActive ?? this.isPreviewActive,
    error: clearError ? null : (error ?? this.error),
  );
}

final printingCatalogControllerProvider =
    StateNotifierProvider<PrintingCatalogController, PrintingCatalogState>((
      ref,
    ) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingCatalogController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class PrintingCatalogController extends StateNotifier<PrintingCatalogState> {
  PrintingCatalogController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const PrintingCatalogState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;
  Timer? _searchDebounce;
  int _generation = 0;

  void toggleSelection(ExternalFilament item) {
    final next = Map<String, ExternalFilament>.from(state.selected);
    if (next.remove(item.id) == null) {
      if (next.length >= 100) {
        state = state.copyWith(error: StateError('Select at most 100 items'));
        return;
      }
      next[item.id] = item;
    }
    state = state.copyWith(selected: next, clearError: true);
  }

  void toggleVisibleSelection() {
    final allSelected = state.items.every((item) => state.isSelected(item.id));
    if (allSelected) {
      final next = Map<String, ExternalFilament>.from(state.selected)
        ..removeWhere((id, _) => state.items.any((item) => item.id == id));
      state = state.copyWith(selected: next);
      return;
    }
    final next = Map<String, ExternalFilament>.from(state.selected);
    for (final item in state.items) {
      if (next.length >= 100) break;
      next[item.id] = item;
    }
    state = state.copyWith(selected: next, clearError: true);
  }

  void clearSelection() => state = state.copyWith(selected: const {});

  /// Drops successfully-imported externalIds from the selection so the user
  /// can retry just the failures/skips from a mixed result.
  void pruneSelection(Iterable<String> externalIds) {
    if (externalIds.isEmpty) {
      clearSelection();
      return;
    }
    final keep = state.selected.keys.toSet()..removeAll(externalIds);
    final next = <String, ExternalFilament>{
      for (final id in keep)
        if (state.selected.containsKey(id)) id: state.selected[id]!,
    };
    state = state.copyWith(selected: next, clearError: true);
  }

  /// Swaps the visible table to a one-time preview source. Caller passes
  /// already-normalized [ExternalFilament]s (built from the JSON preview
  /// response) so the existing row layout + checkbox machinery work
  /// unchanged.
  void setPreviewItems(
    List<ExternalFilament> items, {
    String sourceFormat = '',
  }) {
    state = state.copyWith(
      previewItems: items,
      previewSourceFormat: sourceFormat,
      isPreviewActive: true,
      // Drop accumulated selection when switching sources so users don't
      // accidentally import a mix of cached + preview rows.
      selected: const <String, ExternalFilament>{},
      clearError: true,
    );
  }

  /// Returns the table to the cached official catalog and clears the
  /// preview selection.
  void resetPreview() {
    state = state.copyWith(
      previewItems: const <ExternalFilament>[],
      previewSourceFormat: '',
      isPreviewActive: false,
      selected: const <String, ExternalFilament>{},
      clearError: true,
    );
  }

  /// Read-only accessor for the latest state. UI can also watch the
  /// `printingCatalogControllerProvider` directly when reactivity is wanted.
  PrintingCatalogState get current => state;
  @override
  void dispose() {
    _searchDebounce?.cancel();
    _cancelToken.cancel();
    super.dispose();
  }

  Future<void> load() => _fetch();

  Future<void> setSearchQuery(String value) async {
    _searchDebounce?.cancel();
    final query = value.trim();
    state = state.copyWith(query: query, page: 1, clearError: true);
    final completer = Completer<void>();
    _searchDebounce = Timer(
      const Duration(milliseconds: Env.searchDebounceMsec),
      () async {
        try {
          await _fetch();
          completer.complete();
        } catch (error) {
          completer.completeError(error);
        }
      },
    );
    return completer.future;
  }

  Future<void> setFilters({
    String? filterMaterial,
    bool clearMaterial = false,
    String? filterManufacturer,
    bool clearManufacturer = false,
    double? filterDiameter,
    bool clearDiameter = false,
  }) async {
    state = state.copyWith(
      filterMaterial: filterMaterial,
      clearMaterial: clearMaterial,
      filterManufacturer: filterManufacturer,
      clearManufacturer: clearManufacturer,
      filterDiameter: filterDiameter,
      clearDiameter: clearDiameter,
      page: 1,
      clearError: true,
    );
    await _fetch();
  }

  Future<void> clearFilters() async {
    state = state.copyWith(
      clearMaterial: true,
      clearManufacturer: true,
      clearDiameter: true,
      page: 1,
      clearError: true,
    );
    await _fetch();
  }

  Future<void> goToPage(int page) async {
    final target = page.clamp(1, state.totalPages > 0 ? state.totalPages : 1);
    state = state.copyWith(page: target, clearError: true);
    await _fetch();
  }

  Future<void> refresh() async {
    state = state.copyWith(
      status: state.items.isEmpty
          ? PrintingCatalogStatus.loading
          : PrintingCatalogStatus.refreshing,
      isRefreshing: true,
      clearError: true,
    );
    await _fetch(refreshing: true);
  }

  Future<void> _fetch({bool refreshing = false}) async {
    final requestGeneration = ++_generation;
    if (!refreshing && state.items.isEmpty) {
      state = state.copyWith(
        status: PrintingCatalogStatus.loading,
        clearError: true,
      );
    }
    try {
      final result = await _repository.browseCatalog(
        q: state.query.isEmpty ? null : state.query,
        page: state.page,
        limit: state.pageSize,
        material: state.filterMaterial,
        manufacturer: state.filterManufacturer,
        diameter: state.filterDiameter,
        cancelToken: _cancelToken,
      );
      if (!mounted || requestGeneration != _generation) return;
      final totalPages = result.totalPages > 0
          ? result.totalPages
          : (result.total == 0 ? 0 : (result.total / state.pageSize).ceil());
      final clampedPage = totalPages == 0 ? 1 : state.page.clamp(1, totalPages);
      if (clampedPage != state.page) {
        state = state.copyWith(page: clampedPage);
        await _fetch();
        return;
      }
      state = state.copyWith(
        status: result.items.isEmpty
            ? PrintingCatalogStatus.empty
            : PrintingCatalogStatus.loaded,
        items: result.items,
        total: result.total,
        totalPages: totalPages,
        isRefreshing: false,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel ||
          !mounted ||
          requestGeneration != _generation) {
        return;
      }
      state = state.copyWith(
        status: state.items.isEmpty
            ? PrintingCatalogStatus.failure
            : state.status,
        isRefreshing: false,
        error: error,
      );
    } catch (error) {
      if (!mounted || requestGeneration != _generation) return;
      state = state.copyWith(
        status: state.items.isEmpty
            ? PrintingCatalogStatus.failure
            : state.status,
        isRefreshing: false,
        error: error,
      );
    }
  }
}
