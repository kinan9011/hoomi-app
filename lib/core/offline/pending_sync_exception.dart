/// Thrown when the caller tries to act on an item whose mutation has
/// not yet been confirmed by the server.
///
/// The check is purely a UX touch — the server is the source of truth.
class PendingSyncException implements Exception {
  PendingSyncException(this.entityId);

  final String entityId;

  @override
  String toString() =>
      'Item $entityId is pending sync to the server. Wait for confirmation '
      'before exporting, printing, or sharing.';
}
