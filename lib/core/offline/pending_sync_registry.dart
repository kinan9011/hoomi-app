import 'dart:async';

/// In-memory registry of IDs that have pending mutations in the outbox.
///
/// Listeners (items list, items detail, QR/print blocking layer) subscribe
/// to [stream] to react to enqueue / completion events without touching
/// the database directly.
///
/// Phase 159 keeps this in-memory only. A future phase can persist the
/// hydrated set across restarts if needed.
class PendingSyncRegistry {
  PendingSyncRegistry();

  final Set<String> _ids = <String>{};
  final _controller = StreamController<void>.broadcast();

  Stream<void> get stream => _controller.stream;

  bool isPending(String id) => _ids.contains(id);

  Set<String> get pendingIds => Set.unmodifiable(_ids);

  void markPending(String id) {
    if (_ids.add(id)) _controller.add(null);
  }

  void clear(String id) {
    if (_ids.remove(id)) _controller.add(null);
  }

  void hydrate(Set<String> ids) {
    var changed = false;
    for (final id in ids) {
      if (_ids.add(id)) changed = true;
    }
    if (changed) _controller.add(null);
  }

  /// Replaces the whole set with [ids] — used to resync with the outbox
  /// after rows are synced, failed or discarded.
  void replaceAll(Set<String> ids) {
    if (_ids.length == ids.length && _ids.containsAll(ids)) return;
    _ids
      ..clear()
      ..addAll(ids);
    _controller.add(null);
  }

  Future<void> dispose() async {
    await _controller.close();
  }
}
