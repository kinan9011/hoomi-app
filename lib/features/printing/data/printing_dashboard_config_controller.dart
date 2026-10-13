import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrintingDashboardConfigStatus { initial, loading, loaded, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingDashboardConfigState {
  const PrintingDashboardConfigState({
    required this.status,
    required this.widgets,
    this.error,
  });

  const PrintingDashboardConfigState.initial()
    : status = PrintingDashboardConfigStatus.initial,
      widgets = const <WidgetConfig>[],
      error = null;

  final PrintingDashboardConfigStatus status;
  final List<WidgetConfig> widgets;
  final Object? error;

  PrintingDashboardConfigState copyWith({
    PrintingDashboardConfigStatus? status,
    List<WidgetConfig>? widgets,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingDashboardConfigState(
      status: status ?? this.status,
      widgets: widgets ?? this.widgets,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingDashboardConfigControllerProvider =
    StateNotifierProvider<
      PrintingDashboardConfigController,
      PrintingDashboardConfigState
    >((ref) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingDashboardConfigController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingDashboardConfigController
    extends StateNotifier<PrintingDashboardConfigState> {
  PrintingDashboardConfigController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const PrintingDashboardConfigState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.widgets.isEmpty
          ? PrintingDashboardConfigStatus.loading
          : state.status,
      clearError: true,
    );
    try {
      final config = await _repository.fetchDashboardConfig(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: PrintingDashboardConfigStatus.loaded,
        // List position drives reorder indices; keep it equal to `order`.
        widgets: [...config.widgets]
          ..sort((a, b) => a.order.compareTo(b.order)),
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingDashboardConfigController] load failed',
      );
      state = state.copyWith(
        status: state.widgets.isEmpty
            ? PrintingDashboardConfigStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingDashboardConfigController] load failed',
      );
      state = state.copyWith(
        status: state.widgets.isEmpty
            ? PrintingDashboardConfigStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> refresh() => load();

  /// Toggle a single widget's visibility, then auto-save the full list.
  Future<void> setVisible(String id, bool visible) async {
    final next = state.widgets
        .map(
          (w) => w.id == id
              ? WidgetConfig(id: w.id, visible: visible, order: w.order)
              : w,
        )
        .toList(growable: false);
    final previous = state.widgets;
    state = state.copyWith(widgets: next);
    await _persist(next, previous);
  }

  /// Reorder a single widget (used by ReorderableListView). Index is into the
  /// CURRENT state's list, not the saved backend order.
  Future<void> reorder(int oldIndex, int newIndex) async {
    if (oldIndex < 0 || oldIndex >= state.widgets.length) return;
    final adjustedNew = newIndex > oldIndex ? newIndex - 1 : newIndex;
    if (adjustedNew < 0 || adjustedNew >= state.widgets.length) return;
    if (oldIndex == adjustedNew) return;

    final next = [...state.widgets];
    final moved = next.removeAt(oldIndex);
    next.insert(adjustedNew, moved);
    final renumbered = [
      for (var i = 0; i < next.length; i++)
        WidgetConfig(id: next[i].id, visible: next[i].visible, order: i),
    ];
    final previous = state.widgets;
    state = state.copyWith(widgets: renumbered);
    await _persist(renumbered, previous);
  }

  /// Persist [widgets]. Reverts local state to [snapshot] on failure (the
  /// snapshot used to be taken after the optimistic write, so the revert
  /// was a no-op).
  Future<void> _persist(
    List<WidgetConfig> widgets,
    List<WidgetConfig> snapshot,
  ) async {
    try {
      await _repository.updateDashboardConfig(
        DashboardConfigUpdate(widgets: widgets),
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      printError(
        error,
        null,
        '[PrintingDashboardConfigController] persist failed',
      );
      if (!mounted) return;
      state = state.copyWith(widgets: snapshot, error: error);
    } catch (error) {
      printError(
        error,
        null,
        '[PrintingDashboardConfigController] persist failed',
      );
      if (!mounted) return;
      state = state.copyWith(widgets: snapshot, error: error);
    }
  }
}
