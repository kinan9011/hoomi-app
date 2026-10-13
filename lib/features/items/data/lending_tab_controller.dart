import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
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

  const LendingTabState.initial(this.itemId)
    : status = LendingTabStatus.initial,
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
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
    );
  }
}

// CRITICAL: No ..load() — widget initState triggers load via addPostFrameCallback
final lendingTabControllerProvider = StateNotifierProvider.autoDispose
    .family<LendingTabController, LendingTabState, String>((ref, itemId) {
      ref.watch(activeGroupIdProvider);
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
      status: state.records.isEmpty ? LendingTabStatus.loading : state.status,
      clearError: true,
    );

    try {
      final records = await _repository.fetchLendingRecords(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(status: LendingTabStatus.loaded, records: records);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[LendingTabController] load failed');
      state = state.copyWith(status: LendingTabStatus.failure, error: e);
    } catch (error) {
      printError(error, null, '[LendingTabController] load failed');
      if (!mounted) return;
      state = state.copyWith(status: LendingTabStatus.failure, error: error);
    }
  }

  /// Returns true when the server accepted the record.
  Future<bool> createRecord(LendingRecordCreate request) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.createLendingRecord(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
    } catch (error) {
      printError(error, null, '[LendingTabController] createRecord failed');
      if (mounted) {
        state = state.copyWith(isSubmitting: false, mutationError: error);
      }
      return false;
    }
    if (!mounted) return true;
    // D-10: always reload from API after mutation — no optimistic update.
    // A failed reload must not be reported as a failed save.
    await load();
    if (mounted) state = state.copyWith(isSubmitting: false);
    return true;
  }

  // Optimistic mutation: updates state synchronously so Dismissible's
  // dismissed key disappears from the tree before the next frame, avoiding
  // the "dismissed Dismissible is still part of the tree" assertion.
  // See also CategoryListController.delete for the same pattern.

  /// Returns false (and restores the record) when the server rejected it.
  Future<bool> markReturned(String recordId) async {
    final index = state.records.indexWhere((r) => r.id == recordId);
    if (index == -1) return false;
    if (state.records[index].isReturned) return true;
    final original = state.records[index];
    final optimistic = List<LendingRecord>.from(state.records)
      ..[index] = original.copyWith(returnedDate: DateTime.now());
    state = state.copyWith(
      isSubmitting: true,
      clearMutationError: true,
      records: optimistic,
    );

    try {
      final saved = await _repository.markLendingReturned(
        recordId,
        const LendingReturnBody(),
        cancelToken: _cancelToken,
      );
      // D-11: record stays in list with isReturned=true; no reload needed.
      // Prefer the server's returnedDate over the optimistic local clock.
      if (mounted) {
        state = state.copyWith(
          isSubmitting: false,
          records: [
            for (final r in state.records)
              r.id == recordId && saved.id == recordId && saved.isReturned
                  ? saved
                  : r,
          ],
        );
      }
      return true;
    } catch (error) {
      printError(error, null, '[LendingTabController] markReturned failed');
      if (mounted && !_cancelToken.isCancelled) {
        final reverted = [
          for (final r in state.records) r.id == recordId ? original : r,
        ];
        state = state.copyWith(
          isSubmitting: false,
          records: reverted,
          mutationError: error,
        );
      }
      return false;
    }
  }

  /// Returns false (and restores the record) when the server rejected it.
  Future<bool> deleteRecord(String recordId) async {
    final index = state.records.indexWhere((r) => r.id == recordId);
    if (index == -1) return false;
    final removed = state.records[index];
    final optimistic = state.records
        .where((r) => r.id != recordId)
        .toList(growable: false);
    state = state.copyWith(
      isSubmitting: true,
      clearMutationError: true,
      records: optimistic,
    );

    try {
      await _repository.deleteLendingRecord(
        recordId,
        cancelToken: _cancelToken,
      );
      if (mounted) state = state.copyWith(isSubmitting: false);
      return true;
    } catch (error) {
      printError(error, null, '[LendingTabController] deleteRecord failed');
      if (mounted && !_cancelToken.isCancelled) {
        final restored = List<LendingRecord>.from(state.records);
        final insertAt = index.clamp(0, restored.length);
        restored.insert(insertAt, removed);
        state = state.copyWith(
          isSubmitting: false,
          records: restored,
          mutationError: error,
        );
      }
      return false;
    }
  }
}
