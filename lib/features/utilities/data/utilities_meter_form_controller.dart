import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_meters_controller.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum UtilitiesMeterFormStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class UtilitiesMeterFormState {
  const UtilitiesMeterFormState({required this.status, this.error});

  const UtilitiesMeterFormState.initial()
    : status = UtilitiesMeterFormStatus.idle,
      error = null;

  final UtilitiesMeterFormStatus status;
  final Object? error;

  UtilitiesMeterFormState copyWith({
    UtilitiesMeterFormStatus? status,
    Object? error,
    bool clearError = false,
  }) {
    return UtilitiesMeterFormState(
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final utilitiesMeterFormControllerProvider =
    StateNotifierProvider<
      UtilitiesMeterFormController,
      UtilitiesMeterFormState
    >((ref) {
      return UtilitiesMeterFormController(
        ref: ref,
        repository: ref.read(utilitiesRepositoryProvider),
      );
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class UtilitiesMeterFormController
    extends StateNotifier<UtilitiesMeterFormState> {
  UtilitiesMeterFormController({
    required Ref ref,
    required UtilitiesRepository repository,
  }) : _ref = ref,
       _repository = repository,
       super(const UtilitiesMeterFormState.initial());

  final Ref _ref;
  final UtilitiesRepository _repository;

  void _invalidateMeterLists() {
    _ref.invalidate(utilitiesMetersControllerProvider);
  }

  Future<MeterOut> createMeter(MeterCreate request) async {
    state = state.copyWith(
      status: UtilitiesMeterFormStatus.submitting,
      clearError: true,
    );
    try {
      final meter = await _repository.createMeter(request);
      if (mounted) {
        state = state.copyWith(status: UtilitiesMeterFormStatus.success);
        _invalidateMeterLists();
      }
      return meter;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[UtilitiesMeterFormController] createMeter failed',
      );
      state = state.copyWith(
        status: UtilitiesMeterFormStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[UtilitiesMeterFormController] createMeter failed',
      );
      state = state.copyWith(
        status: UtilitiesMeterFormStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  Future<MeterOut> updateMeter(String id, MeterUpdate request) async {
    state = state.copyWith(
      status: UtilitiesMeterFormStatus.submitting,
      clearError: true,
    );
    try {
      final meter = await _repository.updateMeter(id, request);
      if (mounted) {
        state = state.copyWith(status: UtilitiesMeterFormStatus.success);
        _invalidateMeterLists();
      }
      return meter;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[UtilitiesMeterFormController] updateMeter failed',
      );
      state = state.copyWith(
        status: UtilitiesMeterFormStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[UtilitiesMeterFormController] updateMeter failed',
      );
      state = state.copyWith(
        status: UtilitiesMeterFormStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  Future<void> deleteMeter(String id) async {
    state = state.copyWith(
      status: UtilitiesMeterFormStatus.submitting,
      clearError: true,
    );
    try {
      await _repository.deleteMeter(id);
      if (mounted) {
        state = state.copyWith(status: UtilitiesMeterFormStatus.success);
        _invalidateMeterLists();
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[UtilitiesMeterFormController] deleteMeter failed',
      );
      state = state.copyWith(
        status: UtilitiesMeterFormStatus.failure,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[UtilitiesMeterFormController] deleteMeter failed',
      );
      state = state.copyWith(
        status: UtilitiesMeterFormStatus.failure,
        error: error,
      );
    }
  }

  void clearFeedback() {
    state = state.copyWith(
      status: UtilitiesMeterFormStatus.idle,
      clearError: true,
    );
  }
}
