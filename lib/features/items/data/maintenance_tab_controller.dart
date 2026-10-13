import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

enum MaintenanceTabStatus { initial, loading, loaded, failure }

enum MaintenanceMutationStatus { idle, submitting, success, failure }

class MaintenanceTabState {
  const MaintenanceTabState({
    required this.itemId,
    required this.status,
    required this.entries,
    required this.isSubmitting,
    this.error,
    this.mutationError,
    this.queuedOffline = false,
  });

  const MaintenanceTabState.initial(this.itemId)
    : status = MaintenanceTabStatus.initial,
      entries = const <MaintenanceEntrySummary>[],
      isSubmitting = false,
      error = null,
      mutationError = null,
      queuedOffline = false;

  final String itemId;
  final MaintenanceTabStatus status;
  final List<MaintenanceEntrySummary> entries;
  final bool isSubmitting;
  final Object? error;
  final Object? mutationError;

  /// The last save or delete is waiting in the offline outbox.
  final bool queuedOffline;

  MaintenanceTabState copyWith({
    MaintenanceTabStatus? status,
    List<MaintenanceEntrySummary>? entries,
    bool? isSubmitting,
    Object? error,
    bool clearError = false,
    Object? mutationError,
    bool clearMutationError = false,
    bool? queuedOffline,
  }) {
    return MaintenanceTabState(
      itemId: itemId,
      status: status ?? this.status,
      entries: entries ?? this.entries,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: clearError ? null : (error ?? this.error),
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
      queuedOffline: queuedOffline ?? this.queuedOffline,
    );
  }
}

// CRITICAL: No ..load() — widget initState triggers load via addPostFrameCallback
final maintenanceTabControllerProvider = StateNotifierProvider.autoDispose
    .family<MaintenanceTabController, MaintenanceTabState, String>((
      ref,
      itemId,
    ) {
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return MaintenanceTabController(
        itemId: itemId,
        repository: ref.read(itemsRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

class MaintenanceTabController extends StateNotifier<MaintenanceTabState> {
  MaintenanceTabController({
    required String itemId,
    required ItemsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(MaintenanceTabState.initial(itemId));

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  /// The last save or delete is waiting in the offline outbox.
  bool get lastSaveQueued => state.queuedOffline;

  Future<void> load() async {
    state = state.copyWith(
      status: state.entries.isEmpty
          ? MaintenanceTabStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final entries = await _repository.fetchItemMaintenance(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: MaintenanceTabStatus.loaded,
        entries: entries,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[MaintenanceTabController] load failed');
      state = state.copyWith(status: MaintenanceTabStatus.failure, error: e);
    } catch (error) {
      printError(error, null, '[MaintenanceTabController] load failed');
      if (!mounted) return;
      state = state.copyWith(
        status: MaintenanceTabStatus.failure,
        error: error,
      );
    }
  }

  /// Returns true when the server accepted the entry, or it was saved
  /// offline ([MaintenanceTabState.queuedOffline]).
  Future<bool> createEntry(MaintenanceEntryCreate request) {
    return _mutateThenReload(
      'createEntry',
      () => _repository.createMaintenanceEntry(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      ),
    );
  }

  /// Returns true when the server accepted the update, or it was saved
  /// offline ([MaintenanceTabState.queuedOffline]).
  Future<bool> updateEntry(String entryId, MaintenanceEntryUpdate request) {
    return _mutateThenReload(
      'updateEntry',
      () => _repository.updateMaintenanceEntry(
        entryId,
        request,
        cancelToken: _cancelToken,
      ),
    );
  }

  Future<bool> _mutateThenReload(
    String label,
    Future<Object?> Function() mutation,
  ) async {
    state = state.copyWith(
      isSubmitting: true,
      clearMutationError: true,
      queuedOffline: false,
    );
    try {
      await mutation();
    } on QueuedOfflineException {
      if (mounted) state = state.copyWith(queuedOffline: true);
    } catch (error) {
      printError(error, null, '[MaintenanceTabController] $label failed');
      if (mounted) {
        state = state.copyWith(isSubmitting: false, mutationError: error);
      }
      return false;
    }
    if (!mounted) return true;
    // A failed reload must not be reported as a failed save.
    await load();
    if (mounted) state = state.copyWith(isSubmitting: false);
    return true;
  }

  // Optimistic mutation: updates state synchronously so the dismissed
  // Dismissible's key disappears from the tree before the next frame,
  // avoiding the "dismissed Dismissible is still part of the tree" assertion.
  /// Returns false (and restores the entry) when the server rejected it.
  Future<bool> deleteEntry(String entryId) async {
    final index = state.entries.indexWhere((e) => e.id == entryId);
    if (index == -1) return false;
    final removed = state.entries[index];
    final optimistic = state.entries
        .where((e) => e.id != entryId)
        .toList(growable: false);
    state = state.copyWith(
      isSubmitting: true,
      clearMutationError: true,
      queuedOffline: false,
      entries: optimistic,
    );

    try {
      await _repository.deleteMaintenanceEntry(
        entryId,
        cancelToken: _cancelToken,
      );
      if (mounted) state = state.copyWith(isSubmitting: false);
      return true;
    } on QueuedOfflineException {
      if (mounted) {
        state = state.copyWith(isSubmitting: false, queuedOffline: true);
      }
      return true;
    } catch (error) {
      printError(error, null, '[MaintenanceTabController] deleteEntry failed');
      if (mounted && !_cancelToken.isCancelled) {
        final restored = List<MaintenanceEntrySummary>.from(state.entries);
        final insertAt = index.clamp(0, restored.length);
        restored.insert(insertAt, removed);
        state = state.copyWith(
          isSubmitting: false,
          entries: restored,
          mutationError: error,
        );
      }
      return false;
    }
  }

  /// PUT replaces every field, so everything not being changed is echoed back
  /// (dropping `recurringIntervalDays` here used to reset it to 0).
  Future<bool> markComplete(MaintenanceEntrySummary entry) {
    return updateEntry(
      entry.id,
      MaintenanceEntryUpdate(
        name: entry.name,
        completedDate: DateTime.now(),
        cost: entry.cost,
        scheduledDate: entry.scheduledDate,
        description: entry.description,
        recurringIntervalDays: entry.recurringIntervalDays,
      ),
    );
  }
}
