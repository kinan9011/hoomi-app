import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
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
  });

  // ignore: prefer_initializing_formals
  const MaintenanceTabState.initial(String itemId)
    : itemId = itemId,
      status = MaintenanceTabStatus.initial,
      entries = const <MaintenanceEntrySummary>[],
      isSubmitting = false,
      error = null,
      mutationError = null;

  final String itemId;
  final MaintenanceTabStatus status;
  final List<MaintenanceEntrySummary> entries;
  final bool isSubmitting;
  final Object? error;
  final Object? mutationError;

  MaintenanceTabState copyWith({
    MaintenanceTabStatus? status,
    List<MaintenanceEntrySummary>? entries,
    bool? isSubmitting,
    Object? error,
    bool clearError = false,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return MaintenanceTabState(
      itemId: itemId,
      status: status ?? this.status,
      entries: entries ?? this.entries,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: clearError ? null : (error ?? this.error),
      mutationError:
          clearMutationError ? null : (mutationError ?? this.mutationError),
    );
  }
}

// CRITICAL: No ..load() — widget initState triggers load via addPostFrameCallback
final maintenanceTabControllerProvider = StateNotifierProvider.autoDispose.family<
    MaintenanceTabController, MaintenanceTabState, String>((ref, itemId) {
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

  Future<void> load() async {
    state = state.copyWith(
      status: state.entries.isEmpty
          ? MaintenanceTabStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final entries = await _repository.fetchItemMaintenance(state.itemId, cancelToken: _cancelToken);
      state = state.copyWith(
        status: MaintenanceTabStatus.loaded,
        entries: entries,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[MaintenanceTabController] load failed');
      state = state.copyWith(
        status: MaintenanceTabStatus.failure,
        error: e,
      );
    } catch (error) {
      printError(error, null, '[MaintenanceTabController] load failed');
      state = state.copyWith(
        status: MaintenanceTabStatus.failure,
        error: error,
      );
    }
  }

  Future<void> createEntry(MaintenanceEntryCreate request) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.createMaintenanceEntry(state.itemId, request, cancelToken: _cancelToken);
      await load();
      state = state.copyWith(isSubmitting: false);
    } catch (error) {
      printError(error, null, '[MaintenanceTabController] createEntry failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  Future<void> updateEntry(String entryId, MaintenanceEntryUpdate request) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.updateMaintenanceEntry(entryId, request, cancelToken: _cancelToken);
      await load();
      state = state.copyWith(isSubmitting: false);
    } catch (error) {
      printError(error, null, '[MaintenanceTabController] updateEntry failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  Future<void> deleteEntry(String entryId) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.deleteMaintenanceEntry(entryId, cancelToken: _cancelToken);
      await load();
      state = state.copyWith(isSubmitting: false);
    } catch (error) {
      printError(error, null, '[MaintenanceTabController] deleteEntry failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  Future<void> markComplete(MaintenanceEntrySummary entry) async {
    await updateEntry(
      entry.id,
      MaintenanceEntryUpdate(
        name: entry.name,
        completedDate: DateTime.now(),
        cost: entry.cost,
        scheduledDate: entry.scheduledDate,
        description: entry.description,
      ),
    );
  }
}
