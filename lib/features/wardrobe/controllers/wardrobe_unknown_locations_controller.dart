// Wardrobe unknown-location queue (Phase 3, task 6). `GET /locations/unknown`
// returns bare `wardrobe_profile_id`s with no item-card hydration — the UI
// must do its own hydration (see location.md / the Phase 0 blockers
// ledger). This controller resolves those profile ids against the already-
// fetched item list by calling `GET /items/{id}/location` per item — a
// bounded, disclosed hydration cost proportional to the wardrobe's total
// item count, not a per-search-hit N+1 (that anti-pattern guard is about
// search hits specifically).
//
// Deliberately on-demand (triggered when the user opens the queue), not
// run automatically on every dashboard load.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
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
      unplacedItems = const <WardrobeItem>[],
      error = null;

  final WardrobeUnknownQueueStatus status;
  final List<WardrobeItem> unplacedItems;
  final Object? error;

  WardrobeUnknownQueueState copyWith({
    WardrobeUnknownQueueStatus? status,
    List<WardrobeItem>? unplacedItems,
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

/// Cheap banner signal — just the unknown-profile-id count, no hydration.
/// The full [WardrobeUnknownLocationsController] hydration only runs when
/// the user actually opens the queue sheet.
final wardrobeUnknownLocationCountProvider = FutureProvider.autoDispose<int>((
  ref,
) async {
  final repository = ref.watch(wardrobeItemsRepositoryProvider);
  final result = await repository.fetchUnknownLocations();
  return result.profileIds.length;
});

final wardrobeUnknownLocationsControllerProvider =
    StateNotifierProvider.autoDispose<
      WardrobeUnknownLocationsController,
      WardrobeUnknownQueueState
    >((ref) {
      return WardrobeUnknownLocationsController(
        ref.watch(wardrobeItemsRepositoryProvider),
      );
    });

class WardrobeUnknownLocationsController
    extends StateNotifier<WardrobeUnknownQueueState> {
  WardrobeUnknownLocationsController(this._repository)
    : super(const WardrobeUnknownQueueState.initial());

  final WardrobeItemsRepository _repository;

  Future<void> load(List<WardrobeItem> allItems) async {
    state = state.copyWith(
      status: WardrobeUnknownQueueStatus.loading,
      clearError: true,
    );
    try {
      final unknown = await _repository.fetchUnknownLocations();
      if (!mounted) return;
      final unknownIds = unknown.profileIds.toSet();
      if (unknownIds.isEmpty || allItems.isEmpty) {
        state = state.copyWith(
          status: WardrobeUnknownQueueStatus.loaded,
          unplacedItems: const <WardrobeItem>[],
        );
        return;
      }

      final resolved = await Future.wait(
        allItems.map((item) async {
          try {
            final location = await _repository.fetchItemLocation(item.id);
            return (item, location);
          } catch (error) {
            printError(
              error,
              null,
              '[WardrobeUnknownLocationsController] location hydration failed for ${item.id}',
            );
            return (item, null);
          }
        }),
      );
      if (!mounted) return;

      final unplaced = [
        for (final entry in resolved)
          if (entry.$2 != null &&
              unknownIds.contains(entry.$2!.wardrobeProfileId))
            entry.$1,
      ];
      state = state.copyWith(
        status: WardrobeUnknownQueueStatus.loaded,
        unplacedItems: unplaced,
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
