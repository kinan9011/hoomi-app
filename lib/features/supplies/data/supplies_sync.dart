import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';

/// One supplies write made on this device.
///
/// [source] is the controller that made the write (null when unknown) so that
/// controller can skip the reload it already did itself.
class SuppliesDataChange {
  const SuppliesDataChange(this.revision, [this.source]);

  final int revision;
  final Object? source;
}

/// Bumped after every successful supplies item/batch/category write on this
/// device. Every supplies read provider (list, detail, categories) reloads
/// when it changes, so a write on one screen keeps the others current
/// without waiting for the `supplies.mutation` WebSocket event (absent
/// while the socket is down).
class SuppliesDataRevision extends Notifier<SuppliesDataChange> {
  @override
  SuppliesDataChange build() => const SuppliesDataChange(0);

  void bump({Object? source}) {
    state = SuppliesDataChange(state.revision + 1, source);
  }
}

final suppliesDataRevisionProvider =
    NotifierProvider<SuppliesDataRevision, SuppliesDataChange>(
      SuppliesDataRevision.new,
    );

/// Reports a supplies write to every supplies read provider.
void notifySuppliesDataChanged(Ref ref, {Object? source}) {
  ref.read(suppliesDataRevisionProvider.notifier).bump(source: source);
}

/// Wires a supplies read provider to everything that makes its data stale:
///
/// - a collection (group) switch → the provider is rebuilt from scratch;
/// - a local write ([suppliesDataRevisionProvider]) not made by [owner];
/// - a `supplies.mutation` WebSocket event (writes from other devices).
///
/// [onChange] defaults to `ref.invalidateSelf()`. Stateful controllers pass a
/// silent refresh so the user's search/filters/sort survive.
void watchSuppliesDataChanges(
  Ref ref, {
  void Function()? onChange,
  Object? Function()? owner,
}) {
  ref.watch(activeGroupIdProvider.select((id) => id));
  final reload = onChange ?? ref.invalidateSelf;
  ref.listen<SuppliesDataChange>(suppliesDataRevisionProvider, (_, next) {
    final self = owner?.call();
    if (self != null && identical(next.source, self)) return;
    reload();
  });
  ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
    next.whenData((event) {
      event.mapOrNull(suppliesMutated: (_) => reload());
    });
  });
}
