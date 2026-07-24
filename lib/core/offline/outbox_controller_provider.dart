import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'offline_database_provider.dart';
import 'outbox_controller.dart';

/// Holds the active group id (already hashed to int) for the
/// [OutboxController]. The application sets this in `main.dart` by
/// bridging from `activeGroupIdProvider` (String) via `groupIdHash`.
///
/// Phase 159 leaves the bridging wiring to Plan 03 — the controller
/// itself is testable without this layer.
final outboxActiveGroupIdProvider = StateProvider<int?>((ref) => null);

/// Holds the auth session id captured at enqueue time. Phase 159 stores
/// the snapshot as-is and Phase 160 will use it on replay.
final outboxSessionIdProvider = StateProvider<String?>((ref) => null);

final outboxControllerProvider = Provider<OutboxController>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return OutboxController(
    db: db,
    activeGroupId: () => ref.read(outboxActiveGroupIdProvider),
    sessionIdProvider: () => ref.read(outboxSessionIdProvider),
  );
});
