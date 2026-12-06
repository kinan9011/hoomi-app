import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

enum ImportBatchesListStatus { initial, loading, loaded, error }

class ImportBatchesListState {
  const ImportBatchesListState({
    required this.status,
    required this.batches,
    this.error,
  });

  const ImportBatchesListState.initial()
    : status = ImportBatchesListStatus.initial,
      batches = const <ImportBatchOut>[],
      error = null;

  final ImportBatchesListStatus status;
  final List<ImportBatchOut> batches;
  final Object? error;

  ImportBatchesListState copyWith({
    ImportBatchesListStatus? status,
    List<ImportBatchOut>? batches,
    Object? error,
    bool clearError = false,
  }) {
    return ImportBatchesListState(
      status: status ?? this.status,
      batches: batches ?? this.batches,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

final importBatchesListControllerProvider =
    // autoDispose: group-scoped data must not survive a collection switch.
    StateNotifierProvider.autoDispose<
      ImportBatchesListController,
      ImportBatchesListState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ImportBatchesListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class ImportBatchesListController
    extends StateNotifier<ImportBatchesListState> {
  ImportBatchesListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ImportBatchesListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: ImportBatchesListStatus.loading,
      clearError: true,
    );
    try {
      final batches = await _repository.fetchImportBatches(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: ImportBatchesListStatus.loaded,
        batches: batches,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ImportBatchesListController] load failed');
      state = state.copyWith(
        status: ImportBatchesListStatus.error,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ImportBatchesListController] load failed');
      state = state.copyWith(
        status: ImportBatchesListStatus.error,
        error: error,
      );
    }
  }

  Future<DeletedCount> rollback(String batchId) async {
    try {
      final deleted = await _repository.rollbackImportBatch(
        batchId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return deleted;
      state = state.copyWith(
        batches: state.batches
            .where((b) => b.id != batchId)
            .toList(growable: false),
      );
      return deleted;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[ImportBatchesListController] rollback failed');
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[ImportBatchesListController] rollback failed');
      state = state.copyWith(error: error);
      rethrow;
    }
  }
}
