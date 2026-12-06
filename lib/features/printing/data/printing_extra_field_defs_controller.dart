import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrintingExtraFieldDefsStatus { initial, loading, loaded, empty, failure }

enum PrintingExtraFieldDefsMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingExtraFieldDefsState {
  const PrintingExtraFieldDefsState({
    required this.status,
    required this.entityType,
    required this.defs,
    required this.mutationStatus,
    this.error,
  });

  const PrintingExtraFieldDefsState.initial()
    : status = PrintingExtraFieldDefsStatus.initial,
      entityType = 'spool',
      defs = const <ExtraFieldDefOut>[],
      mutationStatus = PrintingExtraFieldDefsMutationStatus.idle,
      error = null;

  /// Active entity filter: one of `manufacturer` | `filament` | `spool`.
  /// Defs are re-fetched whenever this changes (see `setEntityType`).
  final String entityType;
  final PrintingExtraFieldDefsStatus status;
  final List<ExtraFieldDefOut> defs;
  final PrintingExtraFieldDefsMutationStatus mutationStatus;
  final Object? error;

  PrintingExtraFieldDefsState copyWith({
    PrintingExtraFieldDefsStatus? status,
    String? entityType,
    List<ExtraFieldDefOut>? defs,
    PrintingExtraFieldDefsMutationStatus? mutationStatus,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingExtraFieldDefsState(
      status: status ?? this.status,
      entityType: entityType ?? this.entityType,
      defs: defs ?? this.defs,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingExtraFieldDefsControllerProvider =
    StateNotifierProvider<
      PrintingExtraFieldDefsController,
      PrintingExtraFieldDefsState
    >((ref) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingExtraFieldDefsController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingExtraFieldDefsController
    extends StateNotifier<PrintingExtraFieldDefsState> {
  PrintingExtraFieldDefsController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const PrintingExtraFieldDefsState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.defs.isEmpty
          ? PrintingExtraFieldDefsStatus.loading
          : state.status,
      clearError: true,
    );
    final entityType = state.entityType;
    try {
      final list = await _repository.fetchExtraFieldDefs(
        entity: entityType,
        cancelToken: _cancelToken,
      );
      // A quick tab switch must not show the previous entity's defs.
      if (!mounted || entityType != state.entityType) return;
      state = state.copyWith(
        status: list.isEmpty
            ? PrintingExtraFieldDefsStatus.empty
            : PrintingExtraFieldDefsStatus.loaded,
        defs: list,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[PrintingExtraFieldDefsController] load failed');
      state = state.copyWith(
        status: state.defs.isEmpty
            ? PrintingExtraFieldDefsStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingExtraFieldDefsController] load failed');
      state = state.copyWith(
        status: state.defs.isEmpty
            ? PrintingExtraFieldDefsStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> setEntityType(String entityType) async {
    if (entityType == state.entityType) return;
    state = state.copyWith(
      entityType: entityType,
      defs: const <ExtraFieldDefOut>[],
      status: PrintingExtraFieldDefsStatus.loading,
    );
    await load();
  }

  Future<ExtraFieldDefOut> createExtraFieldDef(
    ExtraFieldDefCreate request,
  ) async {
    state = state.copyWith(
      mutationStatus: PrintingExtraFieldDefsMutationStatus.submitting,
      clearError: true,
    );
    try {
      final def = await _repository.createExtraFieldDef(
        request,
        cancelToken: _cancelToken,
      );
      await load();
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingExtraFieldDefsMutationStatus.success,
        );
      }
      return def;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingExtraFieldDefsController] createExtraFieldDef failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingExtraFieldDefsMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingExtraFieldDefsController] createExtraFieldDef failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingExtraFieldDefsMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  Future<ExtraFieldDefOut> updateExtraFieldDef(
    String id,
    ExtraFieldDefUpdate request,
  ) async {
    state = state.copyWith(
      mutationStatus: PrintingExtraFieldDefsMutationStatus.submitting,
      clearError: true,
    );
    try {
      final def = await _repository.updateExtraFieldDef(
        id,
        request,
        cancelToken: _cancelToken,
      );
      await load();
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingExtraFieldDefsMutationStatus.success,
        );
      }
      return def;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingExtraFieldDefsController] updateExtraFieldDef failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingExtraFieldDefsMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingExtraFieldDefsController] updateExtraFieldDef failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingExtraFieldDefsMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  Future<void> deleteExtraFieldDef(String id) async {
    state = state.copyWith(
      mutationStatus: PrintingExtraFieldDefsMutationStatus.submitting,
      clearError: true,
    );
    try {
      await _repository.deleteExtraFieldDef(id, cancelToken: _cancelToken);
      await load();
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingExtraFieldDefsMutationStatus.success,
        );
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingExtraFieldDefsController] deleteExtraFieldDef failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingExtraFieldDefsMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingExtraFieldDefsController] deleteExtraFieldDef failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingExtraFieldDefsMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: PrintingExtraFieldDefsMutationStatus.idle,
      clearError: true,
    );
  }
}
