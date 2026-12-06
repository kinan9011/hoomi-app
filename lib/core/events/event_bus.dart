/// Abstract contract for a typed event bus.
///
/// [wsEventStreamProvider] in `lib/core/websocket/websocket_provider.dart`
/// is the canonical implementation of this interface for real-time server
/// events. Feature controllers subscribe via `ref.listen(wsEventStreamProvider, ...)`
/// rather than watching a centralized dispatcher in core.
abstract class EventBus<T> {
  /// The stream of events emitted by this bus.
  Stream<T> get events;
}
