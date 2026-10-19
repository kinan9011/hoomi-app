// Reloads a wardrobe provider when another device or member writes (WR2,
// WR47). Events are refresh-only and arrive in bursts (one per pack-list
// row, plus the echo of our own writes), so the reload is debounced.

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';

void wardrobeReloadOnEvents(
  Ref ref,
  bool Function(WsEvent event) matches,
  void Function() reload, {
  Duration delay = const Duration(milliseconds: 500),
}) {
  Timer? timer;
  ref.onDispose(() => timer?.cancel());
  ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
    next.whenData((event) {
      if (!matches(event)) return;
      timer?.cancel();
      timer = Timer(delay, reload);
    });
  });
}

/// True for `event`s about the entity [id] (or about no particular one, e.g.
/// the payload-less resync after a reconnect).
bool wardrobeEventIsFor(String? eventId, String id) =>
    eventId == null || eventId == id;

/// True for a `wardrobe.mutation` about one of [entities] (and, when [id] is
/// given, about that entity id). The payload-less reconnect resync matches
/// everything.
bool wardrobeMutationOf(WsEvent event, Set<String> entities, {String? id}) =>
    event is WsEventWardrobeMutation &&
    (event.entity == null || entities.contains(event.entity)) &&
    (id == null || wardrobeEventIsFor(event.id, id));
