import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ExplorerResultsStatus { idle, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class ExplorerResultsState {
  const ExplorerResultsState({
    required this.status,
    required this.result,
    this.error,
  });

  const ExplorerResultsState.initial()
    : status = ExplorerResultsStatus.idle,
      result = null,
      error = null;

  final ExplorerResultsStatus status;
  // Backend returns `AmountsQueryRow[]` (OpenAPI `getExplorerResults`):
  // income/expense/net per dimension for the explorer's chart type. Trend
  // and heatmap explorers always yield an empty list (time-based charts).
  final List<AmountsQueryRow>? result;
  final Object? error;

  ExplorerResultsState copyWith({
    ExplorerResultsStatus? status,
    List<AmountsQueryRow>? result,
    Object? error,
    bool clearError = false,
  }) {
    return ExplorerResultsState(
      status: status ?? this.status,
      result: result ?? this.result,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final explorerResultsControllerProvider =
    StateNotifierProvider.family<
      ExplorerResultsController,
      ExplorerResultsState,
      String
    >((ref, explorerId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ExplorerResultsController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
        explorerId: explorerId,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ExplorerResultsController extends StateNotifier<ExplorerResultsState> {
  ExplorerResultsController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
    required this.explorerId,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ExplorerResultsState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;
  final String explorerId;

  Future<void> load() async {
    // Re-run taps while a run is in flight would only race each other.
    if (state.status == ExplorerResultsStatus.loading) return;
    state = state.copyWith(
      status: ExplorerResultsStatus.loading,
      clearError: true,
    );
    try {
      final result = await _repository.fetchExplorerResults(
        explorerId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: ExplorerResultsStatus.loaded,
        result: result,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ExplorerResultsController] load failed');
      state = state.copyWith(status: ExplorerResultsStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ExplorerResultsController] load failed');
      state = state.copyWith(status: ExplorerResultsStatus.error, error: error);
    }
  }
}
