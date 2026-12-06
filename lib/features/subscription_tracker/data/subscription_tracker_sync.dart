import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';

/// One subscription-tracker write made on this device.
///
/// [source] is the controller that made the write (null when a screen wrote
/// through the repository directly) so that controller can skip the reload
/// it already did itself.
class SubscriptionTrackerDataChange {
  const SubscriptionTrackerDataChange(this.revision, [this.source]);

  final int revision;
  final Object? source;
}

/// Bumped after every successful subscription / budget / category / document
/// / import write on this device, and on the server's `subscriptions.mutation`
/// event (a write on another device, or the renewal job).
///
/// Every subscription read provider (list, detail, stats, upcoming, history,
/// categories) and the core calendar reload when it changes, so a write on
/// one screen keeps the others in sync.
///
/// Screens that write through `subscriptionTrackerRepositoryProvider`
/// directly must call [notifySubscriptionTrackerChanged] afterwards.
class SubscriptionTrackerDataRevision
    extends Notifier<SubscriptionTrackerDataChange> {
  @override
  SubscriptionTrackerDataChange build() {
    ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
      if (next.valueOrNull is WsEventSubscriptionsMutation) bump();
    });
    return const SubscriptionTrackerDataChange(0);
  }

  void bump({Object? source}) {
    state = SubscriptionTrackerDataChange(state.revision + 1, source);
  }
}

final subscriptionTrackerDataRevisionProvider =
    NotifierProvider<
      SubscriptionTrackerDataRevision,
      SubscriptionTrackerDataChange
    >(SubscriptionTrackerDataRevision.new);

/// Reports a subscription-tracker write to every subscription read provider.
///
/// From a widget: `ref.read(subscriptionTrackerDataRevisionProvider.notifier)
/// .bump()`.
void notifySubscriptionTrackerChanged(Ref ref, {Object? source}) {
  ref
      .read(subscriptionTrackerDataRevisionProvider.notifier)
      .bump(source: source);
}

/// Wires a subscription read provider to everything that makes its data
/// stale:
///
/// - an active-group switch, sign-out or sign-in (AuthController resets
///   [activeGroupIdProvider] on sign-out) → the provider is rebuilt from
///   scratch, so no data from the previous group/account leaks;
/// - a local write ([subscriptionTrackerDataRevisionProvider]) not made by
///   [owner].
///
/// [onChange] defaults to `ref.invalidateSelf()`. Stateful controllers pass a
/// silent refresh instead so the user's search/filters survive.
void watchSubscriptionTrackerChanges(
  Ref ref, {
  void Function()? onChange,
  Object? Function()? owner,
}) {
  ref.watch(activeGroupIdProvider.select((id) => id));
  final reload = onChange ?? ref.invalidateSelf;
  ref.listen<SubscriptionTrackerDataChange>(
    subscriptionTrackerDataRevisionProvider,
    (_, next) {
      final self = owner?.call();
      if (self != null && identical(next.source, self)) return;
      reload();
    },
  );
}
