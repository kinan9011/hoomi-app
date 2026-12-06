import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum TransactionPicturesStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class TransactionPicturesState {
  const TransactionPicturesState({
    required this.status,
    required this.pictures,
    required this.txId,
    this.uploading = false,
    this.error,
  });

  const TransactionPicturesState.initial(this.txId)
    : status = TransactionPicturesStatus.initial,
      pictures = const <PictureOut>[],
      uploading = false,
      error = null;

  final TransactionPicturesStatus status;
  final List<PictureOut> pictures;
  final String txId;
  final bool uploading;
  final Object? error;

  TransactionPicturesState copyWith({
    TransactionPicturesStatus? status,
    List<PictureOut>? pictures,
    bool? uploading,
    Object? error,
    bool clearError = false,
  }) {
    return TransactionPicturesState(
      status: status ?? this.status,
      pictures: pictures ?? this.pictures,
      txId: txId,
      uploading: uploading ?? this.uploading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final transactionPicturesControllerProvider =
    StateNotifierProvider.family<
      TransactionPicturesController,
      TransactionPicturesState,
      String
    >((ref, txId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TransactionPicturesController(
        repository: ref.read(expensesRepositoryProvider),
        txId: txId,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class TransactionPicturesController
    extends StateNotifier<TransactionPicturesState> {
  TransactionPicturesController({
    required ExpensesRepository repository,
    required String txId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(TransactionPicturesState.initial(txId));

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: TransactionPicturesStatus.loading,
      clearError: true,
    );
    try {
      final pictures = await _repository.fetchPictures(
        state.txId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: TransactionPicturesStatus.loaded,
        pictures: pictures,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TransactionPicturesController] load failed');
      state = state.copyWith(
        status: TransactionPicturesStatus.error,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TransactionPicturesController] load failed');
      state = state.copyWith(
        status: TransactionPicturesStatus.error,
        error: error,
      );
    }
  }

  Future<void> upload(String filePath, {String? filename}) async {
    state = state.copyWith(uploading: true, clearError: true);
    try {
      final created = await _repository.uploadPicture(
        state.txId,
        filePath,
        filename: filename,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        pictures: [...state.pictures, created],
        uploading: false,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TransactionPicturesController] upload failed');
      state = state.copyWith(uploading: false, error: error);
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TransactionPicturesController] upload failed');
      state = state.copyWith(uploading: false, error: error);
      rethrow;
    }
  }

  Future<void> delete(String pictureId) async {
    final removed = state.pictures.where((p) => p.id == pictureId).toList();
    final updated = state.pictures
        .where((p) => p.id != pictureId)
        .toList(growable: false);
    state = state.copyWith(pictures: updated);
    try {
      await _repository.deletePicture(
        state.txId,
        pictureId,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TransactionPicturesController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(pictures: [...state.pictures, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TransactionPicturesController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(pictures: [...state.pictures, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    }
  }
}
