import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/printing_models.dart';
import 'printing_repository.dart';

enum PrintingLabelPresetsStatus {
  initial,
  loading,
  refreshing,
  loaded,
  empty,
  failure,
}

class PrintingLabelPresetsState {
  const PrintingLabelPresetsState({
    required this.status,
    required this.presets,
    this.error,
  });

  const PrintingLabelPresetsState.initial()
    : status = PrintingLabelPresetsStatus.initial,
      presets = const <LabelPreset>[],
      error = null;

  final PrintingLabelPresetsStatus status;
  final List<LabelPreset> presets;
  final Object? error;

  PrintingLabelPresetsState copyWith({
    PrintingLabelPresetsStatus? status,
    List<LabelPreset>? presets,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingLabelPresetsState(
      status: status ?? this.status,
      presets: presets ?? this.presets,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class PrintingLabelPresetsController
    extends StateNotifier<PrintingLabelPresetsState> {
  PrintingLabelPresetsController(this._repository)
    : super(const PrintingLabelPresetsState.initial()) {
    refresh();
  }

  final PrintingRepository _repository;
  CancelToken? _cancelToken;

  Future<void> refresh() async {
    _cancelToken?.cancel('superseded');
    _cancelToken = CancelToken();
    final isInitial = state.presets.isEmpty;
    state = state.copyWith(
      status: isInitial
          ? PrintingLabelPresetsStatus.loading
          : PrintingLabelPresetsStatus.refreshing,
      clearError: true,
    );
    try {
      final items = await _repository.fetchLabelPresets(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = PrintingLabelPresetsState(
        status: items.isEmpty
            ? PrintingLabelPresetsStatus.empty
            : PrintingLabelPresetsStatus.loaded,
        presets: items,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      state = state.copyWith(
        status: PrintingLabelPresetsStatus.failure,
        error: e,
      );
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(
        status: PrintingLabelPresetsStatus.failure,
        error: e,
      );
    }
  }

  Future<void> applyCreated(LabelPreset preset) async {
    state = state.copyWith(presets: [...state.presets, preset]);
  }

  Future<void> applyUpdated(LabelPreset preset) async {
    state = state.copyWith(
      presets: [for (final p in state.presets) p.id == preset.id ? preset : p],
    );
  }

  Future<void> applyDeleted(String id) async {
    state = state.copyWith(
      presets: state.presets.where((p) => p.id != id).toList(),
    );
  }

  /// Full delete flow: repo call then local-state mutation. Surfaces the
  /// repository exception to the caller so the UI can show a snackbar.
  Future<void> deletePreset(String id) async {
    await _repository.deleteLabelPreset(id, cancelToken: _cancelToken);
    await applyDeleted(id);
  }

  @override
  void dispose() {
    _cancelToken?.cancel('dispose');
    super.dispose();
  }
}

final printingLabelPresetsControllerProvider =
    StateNotifierProvider<
      PrintingLabelPresetsController,
      PrintingLabelPresetsState
    >((ref) {
      final repo = ref.watch(printingRepositoryProvider);
      return PrintingLabelPresetsController(repo);
    });
