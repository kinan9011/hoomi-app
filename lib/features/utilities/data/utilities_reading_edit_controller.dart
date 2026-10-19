import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_reading_history_controller.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ReadingEditStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ReadingEditState {
  const ReadingEditState({required this.status, this.error});

  const ReadingEditState.initial()
    : status = ReadingEditStatus.idle,
      error = null;

  final ReadingEditStatus status;
  final Object? error;

  ReadingEditState copyWith({
    ReadingEditStatus? status,
    Object? error,
    bool clearError = false,
  }) {
    return ReadingEditState(
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final readingEditControllerProvider =
    StateNotifierProvider.autoDispose<ReadingEditController, ReadingEditState>(
      (ref) => ReadingEditController(
        ref: ref,
        repository: ref.read(utilitiesRepositoryProvider),
      ),
    );

// ─── Controller ───────────────────────────────────────────────────────────────

class ReadingEditController extends StateNotifier<ReadingEditState> {
  ReadingEditController({
    required Ref ref,
    required UtilitiesRepository repository,
  }) : _ref = ref,
       _repository = repository,
       super(const ReadingEditState.initial());

  final Ref _ref;
  final UtilitiesRepository _repository;

  Future<MeterReadingOut> patch(
    String meterId,
    String readingId, {
    double? value,
    DateTime? readingAt,
    String? note,
  }) async {
    if (value == null && readingAt == null && note == null) {
      throw ArgumentError(
        'ReadingEditController.patch requires at least one of value, '
        'readingAt or note',
      );
    }
    final request = MeterReadingUpdate(
      value: value,
      readingAt: readingAt,
      note: note,
    );
    state = state.copyWith(
      status: ReadingEditStatus.submitting,
      clearError: true,
    );
    try {
      final reading = await _repository.patchReading(
        meterId,
        readingId,
        request,
      );
      if (mounted) {
        state = state.copyWith(status: ReadingEditStatus.success);
        _ref.invalidate(readingHistoryControllerProvider(meterId));
      }
      return reading;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[ReadingEditController] patch failed');
      state = state.copyWith(status: ReadingEditStatus.failure, error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[ReadingEditController] patch failed');
      state = state.copyWith(status: ReadingEditStatus.failure, error: error);
      rethrow;
    }
  }

  void clearFeedback() {
    state = state.copyWith(status: ReadingEditStatus.idle, clearError: true);
  }
}
