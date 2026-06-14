import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

enum LendingTabStatus { initial, loading, loaded, failure }

class LendingTabState {
  const LendingTabState({
    required this.itemId,
    required this.status,
    required this.records,
    required this.isSubmitting,
    this.error,
    this.mutationError,
  });

  // ignore: prefer_initializing_formals
  const LendingTabState.initial(String itemId)
    : itemId = itemId,
      status = LendingTabStatus.initial,
      records = const <LendingRecord>[],
      isSubmitting = false,
      error = null,
      mutationError = null;

  final String itemId;
  final LendingTabStatus status;
  final List<LendingRecord> records;
  final bool isSubmitting;
  final Object? error;
  final Object? mutationError;

  LendingTabState copyWith({
    LendingTabStatus? status,
    List<LendingRecord>? records,
    bool? isSubmitting,
    Object? error,
    bool clearError = false,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return LendingTabState(
      itemId: itemId,
      status: status ?? this.status,
      records: records ?? this.records,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: clearError ? null : (error ?? this.error),
      mutationError:
          clearMutationError ? null : (mutationError ?? this.mutationError),
    );
  }
}

// CRITICAL: No ..load() — widget initState triggers load via addPostFrameCallback
final lendingTabControllerProvider = StateNotifierProvider.autoDispose.family<
    LendingTabController, LendingTabState, String>((ref, itemId) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return LendingTabController(
    itemId: itemId,
    repository: ref.read(itemsRepositoryProvider),
    cancelToken: cancelToken,
  );
});

class LendingTabController extends StateNotifier<LendingTabState> {
  LendingTabController({
    required String itemId,
    required ItemsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(LendingTabState.initial(itemId));

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.records.isEmpty
          ? LendingTabStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final records = await _repository.fetchLendingRecords(state.itemId, cancelToken: _cancelToken);
      state = state.copyWith(
        status: LendingTabStatus.loaded,
        records: records,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[LendingTabController] load failed');
      state = state.copyWith(
        status: LendingTabStatus.failure,
        error: e,
      );
    } catch (error) {
      printError(error, null, '[LendingTabController] load failed');
      state = state.copyWith(
        status: LendingTabStatus.failure,
        error: error,
      );
    }
  }

  Future<void> createRecord(LendingRecordCreate request) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.createLendingRecord(state.itemId, request, cancelToken: _cancelToken);
      // D-10: always reload from API after mutation — no optimistic update
      await load();
      state = state.copyWith(isSubmitting: false);
    } catch (error) {
      printError(error, null, '[LendingTabController] createRecord failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  Future<void> markReturned(String recordId) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.markLendingReturned(recordId, LendingReturnBody(), cancelToken: _cancelToken);
      // D-10: reload so record.returnedDate is set (D-11: record stays in list with isReturned=true)
      await load();
      state = state.copyWith(isSubmitting: false);
    } catch (error) {
      printError(error, null, '[LendingTabController] markReturned failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  Future<void> deleteRecord(String recordId) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.deleteLendingRecord(recordId, cancelToken: _cancelToken);
      // D-10: reload from API after delete
      await load();
      state = state.copyWith(isSubmitting: false);
    } catch (error) {
      printError(error, null, '[LendingTabController] deleteRecord failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }
}
