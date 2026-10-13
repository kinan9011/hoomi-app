import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

enum ConditionHistoryTabStatus { initial, loading, loaded, failure }

class ConditionHistoryTabState {
  const ConditionHistoryTabState({
    required this.itemId,
    required this.status,
    required this.entries,
    this.error,
  });

  const ConditionHistoryTabState.initial(this.itemId)
    : status = ConditionHistoryTabStatus.initial,
      entries = const [],
      error = null;

  final String itemId;
  final ConditionHistoryTabStatus status;
  final List<ConditionEntry> entries;
  final Object? error;

  ConditionHistoryTabState copyWith({
    ConditionHistoryTabStatus? status,
    List<ConditionEntry>? entries,
    Object? error,
    bool clearError = false,
  }) {
    return ConditionHistoryTabState(
      itemId: itemId,
      status: status ?? this.status,
      entries: entries ?? this.entries,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Provider — does NOT call ..load().
/// Lazy load is triggered by the widget via addPostFrameCallback in initState (D-05).
final conditionHistoryTabControllerProvider = StateNotifierProvider.autoDispose
    .family<ConditionHistoryTabController, ConditionHistoryTabState, String>((
      ref,
      itemId,
    ) {
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ConditionHistoryTabController(
        itemId: itemId,
        repository: ref.read(itemsRepositoryProvider),
        cancelToken: cancelToken,
      );
      // NO ..load() — widget initState triggers load
    });

class ConditionHistoryTabController
    extends StateNotifier<ConditionHistoryTabState> {
  ConditionHistoryTabController({
    required String itemId,
    required ItemsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(ConditionHistoryTabState.initial(itemId));

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.entries.isEmpty
          ? ConditionHistoryTabStatus.loading
          : state.status,
      clearError: true,
    );
    try {
      final entries = await _repository.fetchConditionEntries(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      // Newest first regardless of server order.
      final sorted = [...entries]
        ..sort((a, b) {
          final ad = a.createdAt, bd = b.createdAt;
          if (ad == null || bd == null) return 0;
          return bd.compareTo(ad);
        });
      state = state.copyWith(
        status: ConditionHistoryTabStatus.loaded,
        entries: sorted,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[ConditionHistoryTabController] load failed');
      state = state.copyWith(
        status: ConditionHistoryTabStatus.failure,
        error: e,
      );
    } catch (error) {
      printError(error, null, '[ConditionHistoryTabController] load failed');
      if (!mounted) return;
      state = state.copyWith(
        status: ConditionHistoryTabStatus.failure,
        error: error,
      );
    }
  }
}
