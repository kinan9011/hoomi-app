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
    required this.rows,
    this.error,
  });

  const ExplorerResultsState.initial()
    : status = ExplorerResultsStatus.idle,
      rows = const <AmountsQueryRow>[],
      error = null;

  final ExplorerResultsStatus status;
  final List<AmountsQueryRow> rows;
  final Object? error;

  ExplorerResultsState copyWith({
    ExplorerResultsStatus? status,
    List<AmountsQueryRow>? rows,
    Object? error,
    bool clearError = false,
  }) {
    return ExplorerResultsState(
      status: status ?? this.status,
      rows: rows ?? this.rows,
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
    state = state.copyWith(
      status: ExplorerResultsStatus.loading,
      clearError: true,
    );
    try {
      final rows = await _repository.fetchExplorerResults(
        explorerId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: ExplorerResultsStatus.loaded,
        rows: rows,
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
