// Wardrobe unknown-location queue (Phase 3, task 6). `GET /locations/unknown`
// returns card-ready rows `{items: [{item_id, name, wardrobe_type}], ...}`,
// ordered by name — one request, no per-item hydration.
//
// Deliberately on-demand (triggered when the user opens the queue), not
// run automatically on every dashboard load.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_items_repository.dart';
import '../models/wardrobe_core_models.dart';

enum WardrobeUnknownQueueStatus { initial, loading, loaded, failure }

class WardrobeUnknownQueueState {
  const WardrobeUnknownQueueState({
    required this.status,
    required this.unplacedItems,
    this.error,
  });

  const WardrobeUnknownQueueState.initial()
    : status = WardrobeUnknownQueueStatus.initial,
      unplacedItems = const <WardrobeUnknownLocationItem>[],
      error = null;

  final WardrobeUnknownQueueStatus status;
  final List<WardrobeUnknownLocationItem> unplacedItems;
  final Object? error;

  WardrobeUnknownQueueState copyWith({
    WardrobeUnknownQueueStatus? status,
    List<WardrobeUnknownLocationItem>? unplacedItems,
    Object? error,
    bool clearError = false,
  }) {
    return WardrobeUnknownQueueState(
      status: status ?? this.status,
      unplacedItems: unplacedItems ?? this.unplacedItems,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Banner signal — the number of items with no known location.
final wardrobeUnknownLocationCountProvider = FutureProvider.autoDispose<int>((
  ref,
) async {
  ref.watch(activeGroupIdProvider.select((id) => id));
  final repository = ref.watch(wardrobeItemsRepositoryProvider);
  final result = await repository.fetchUnknownLocations();
  return result.items.length;
});

final wardrobeUnknownLocationsControllerProvider =
    StateNotifierProvider.autoDispose<
      WardrobeUnknownLocationsController,
      WardrobeUnknownQueueState
    >((ref) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      return WardrobeUnknownLocationsController(
        ref.watch(wardrobeItemsRepositoryProvider),
      );
    });

class WardrobeUnknownLocationsController
    extends StateNotifier<WardrobeUnknownQueueState> {
  WardrobeUnknownLocationsController(this._repository)
    : super(const WardrobeUnknownQueueState.initial());

  final WardrobeItemsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(
      status: WardrobeUnknownQueueStatus.loading,
      clearError: true,
    );
    try {
      final unknown = await _repository.fetchUnknownLocations();
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeUnknownQueueStatus.loaded,
        unplacedItems: unknown.items,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[WardrobeUnknownLocationsController] load failed',
      );
      state = state.copyWith(
        status: WardrobeUnknownQueueStatus.failure,
        error: error,
      );
    }
  }
}
