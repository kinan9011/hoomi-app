import 'client_id_generator.dart';
import 'pending_sync_exception.dart';
import 'pending_sync_registry.dart';

/// UX guard that prevents QR / print / deep-link operations against
/// items whose mutations are still pending in the outbox.
///
/// Detection is two-tier:
/// 1. The id starts with `client-` (universal client-id marker).
/// 2. The id is in the [PendingSyncRegistry] (server id with a queued
///    update that has not yet been confirmed).
class PendingSyncGuard {
  PendingSyncGuard(this._registry);

  final PendingSyncRegistry _registry;

  void assertReady(String entityId) {
    if (isPending(entityId)) {
      throw PendingSyncException(entityId);
    }
  }

  bool isPending(String entityId) =>
      ClientIdGenerator.isClientId(entityId) ||
      _registry.isPending(entityId);
}
