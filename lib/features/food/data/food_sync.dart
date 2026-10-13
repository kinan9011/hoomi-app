import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';

/// One food write made on this device.
///
/// [source] is the controller that made the write (null when the write came
/// from elsewhere, e.g. a screen calling the repository directly) so that
/// controller can skip the reload it already did itself.
class FoodDataChange {
  const FoodDataChange(this.revision, [this.source]);

  final int revision;
  final Object? source;
}

/// Bumped after every successful food/category/batch write on this device.
///
/// Every food read provider (list, detail, batches, categories, stats,
/// expiry stats, by-location, audit log) reloads when it changes, so a write
/// on one screen keeps the others in sync without waiting for the
/// `food.mutation` WebSocket event (absent while the socket is down).
///
/// Screens that write through `foodRepositoryProvider` directly must call
/// `ref.read(foodDataRevisionProvider.notifier).bump()` afterwards.
class FoodDataRevision extends Notifier<FoodDataChange> {
  @override
  FoodDataChange build() => const FoodDataChange(0);

  void bump({Object? source}) {
    state = FoodDataChange(state.revision + 1, source);
  }
}

final foodDataRevisionProvider =
    NotifierProvider<FoodDataRevision, FoodDataChange>(FoodDataRevision.new);

/// Reports a food write to every food read provider.
void notifyFoodDataChanged(Ref ref, {Object? source}) {
  ref.read(foodDataRevisionProvider.notifier).bump(source: source);
}

/// Wires a food read provider to everything that makes its data stale:
///
/// - a collection (group) switch → the provider is rebuilt from scratch;
/// - a local write ([foodDataRevisionProvider]) not made by [owner];
/// - a `food.mutation` WebSocket event (writes from other devices).
///
/// [onChange] defaults to `ref.invalidateSelf()`. Stateful controllers pass a
/// silent refresh instead so the user's search/filters/sort survive.
void watchFoodDataChanges(
  Ref ref, {
  void Function()? onChange,
  Object? Function()? owner,
}) {
  ref.watch(activeGroupIdProvider.select((id) => id));
  final reload = onChange ?? ref.invalidateSelf;
  ref.listen<FoodDataChange>(foodDataRevisionProvider, (_, next) {
    final self = owner?.call();
    if (self != null && identical(next.source, self)) return;
    reload();
  });
  ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
    next.whenData((event) {
      event.mapOrNull(foodMutated: (_) => reload());
    });
  });
}
