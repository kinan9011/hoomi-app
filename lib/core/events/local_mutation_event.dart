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
  );

  int groupId;
  String entityType;
  String operation;
  String entityId;

  final _controller = StreamController<LocalMutationEvent>.broadcast();

  @override
  Stream<LocalMutationEvent> get events => _controller.stream;

  void emit() {
    if (!_controller.isClosed) _controller.add(this);
  }

  Future<void> close() async {
    if (!_controller.isClosed) await _controller.close();
  }
}
