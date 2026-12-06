import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'websocket_event.dart';
import 'websocket_service.dart';

/// Exposes the [WebSocketService.events] stream as a Riverpod
/// [StreamProvider] so that feature controllers can react to incoming
/// real-time events via `ref.listen(wsEventStreamProvider, ...)`.
final wsEventStreamProvider = StreamProvider.autoDispose<WsEvent>((ref) {
  final service = ref.watch(webSocketServiceProvider);
  return service.events;
});
