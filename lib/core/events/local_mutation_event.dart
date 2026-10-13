import 'dart:async';

import 'event_bus.dart';

/// One-shot fan-out event emitted when an outbox mutation is enqueued.
///
/// Listeners (items count, dashboard) use this to apply optimistic updates
/// without waiting for the round-trip the WebSocket already fans out
/// independently. The two channels coexist — neither replaces the other.
class LocalMutationEvent implements EventBus<LocalMutationEvent> {
  LocalMutationEvent(
    this.groupId,
    this.entityType,
    this.operation,
    this.entityId,
  ) : _controller = StreamController<LocalMutationEvent>.broadcast();

  LocalMutationEvent._snapshot(LocalMutationEvent bus)
    : groupId = bus.groupId,
      entityType = bus.entityType,
      operation = bus.operation,
      entityId = bus.entityId,
      _controller = bus._controller;

  int groupId;
  String entityType;
  String operation;
  String entityId;

  final StreamController<LocalMutationEvent> _controller;

  @override
  Stream<LocalMutationEvent> get events => _controller.stream;

  /// Emits a snapshot of the current fields. Delivery is asynchronous, so
  /// emitting `this` would let a later mutation of the shared bus overwrite
  /// what listeners of an earlier event see.
  void emit() {
    if (_controller.isClosed) return;
    _controller.add(LocalMutationEvent._snapshot(this));
  }

  Future<void> close() async {
    if (!_controller.isClosed) await _controller.close();
  }
}
