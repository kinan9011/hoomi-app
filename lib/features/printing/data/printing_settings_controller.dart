import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrintingSettingsStatus { initial, loading, loaded, failure }

enum PrintingSettingsMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingSettingsState {
  const PrintingSettingsState({
    required this.status,
    this.settings,
    required this.mutationStatus,
    this.error,
  });

  const PrintingSettingsState.initial()
    : status = PrintingSettingsStatus.initial,
      settings = null,
      mutationStatus = PrintingSettingsMutationStatus.idle,
      error = null;

  final PrintingSettingsStatus status;
  final SettingsOut? settings;
  final PrintingSettingsMutationStatus mutationStatus;
  final Object? error;

  PrintingSettingsState copyWith({
    PrintingSettingsStatus? status,
    SettingsOut? settings,
    PrintingSettingsMutationStatus? mutationStatus,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingSettingsState(
      status: status ?? this.status,
      settings: settings ?? this.settings,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingSettingsControllerProvider =
    StateNotifierProvider<PrintingSettingsController, PrintingSettingsState>((
      ref,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingSettingsController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingSettingsController
    extends StateNotifier<PrintingSettingsState> {
  PrintingSettingsController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const PrintingSettingsState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.settings == null
          ? PrintingSettingsStatus.loading
          : state.status,
      clearError: true,
    );
    try {
      final settings = await _repository.fetchSettings(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: PrintingSettingsStatus.loaded,
        settings: settings,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSettingsController] load failed',
      );
      state = state.copyWith(
        status: state.settings == null
            ? PrintingSettingsStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSettingsController] load failed',
      );
      state = state.copyWith(
        status: state.settings == null
            ? PrintingSettingsStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> refresh() => load();

  /// PUT /settings. Throws on failure so the screen can show an inline error.
  Future<SettingsOut> save(SettingsUpdate request) async {
    state = state.copyWith(
      mutationStatus: PrintingSettingsMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.updateSettings(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return updated;
      state = state.copyWith(
        settings: updated,
        mutationStatus: PrintingSettingsMutationStatus.success,
      );
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingSettingsController] save failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingSettingsMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingSettingsController] save failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingSettingsMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: PrintingSettingsMutationStatus.idle,
      clearError: true,
    );
  }
}