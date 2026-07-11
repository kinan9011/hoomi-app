import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_reading_history_controller.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ReadingFormStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ReadingFormState {
  const ReadingFormState({required this.status, this.error});

  const ReadingFormState.initial()
    : status = ReadingFormStatus.idle,
      error = null;

  final ReadingFormStatus status;
  final Object? error;

  ReadingFormState copyWith({
    ReadingFormStatus? status,
    Object? error,
    bool clearError = false,
  }) {
    return ReadingFormState(
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final readingFormControllerProvider =
    StateNotifierProvider.autoDispose<ReadingFormController, ReadingFormState>(
      (ref) => ReadingFormController(
        ref: ref,
        repository: ref.read(utilitiesRepositoryProvider),
      ),
    );

// ─── Controller ───────────────────────────────────────────────────────────────

class ReadingFormController extends StateNotifier<ReadingFormState> {
  ReadingFormController({
    required Ref ref,
    required UtilitiesRepository repository,
  }) : _ref = ref,
       _repository = repository,
       super(const ReadingFormState.initial());

  final Ref _ref;
  final UtilitiesRepository _repository;

  Future<MeterReadingOut> submit(
    String meterId,
    MeterReadingCreate request,
  ) async {
    state = state.copyWith(
      status: ReadingFormStatus.submitting,
      clearError: true,
    );
    try {
      final reading = await _repository.createReading(meterId, request);
      if (mounted) {
        state = state.copyWith(status: ReadingFormStatus.success);
        _ref
            .read(readingHistoryControllerProvider(meterId).notifier)
            .refresh();
      }
      return reading;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[ReadingFormController] submit failed');
      state = state.copyWith(status: ReadingFormStatus.failure, error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[ReadingFormController] submit failed');
      state = state.copyWith(status: ReadingFormStatus.failure, error: error);
      rethrow;
    }
  }

  void clearFeedback() {
    state = state.copyWith(status: ReadingFormStatus.idle, clearError: true);
  }
}
