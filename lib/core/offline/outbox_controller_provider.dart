import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/controllers/active_group_notifier.dart';
import 'conflict_record_store_provider.dart';
import 'group_id_hash.dart';
import 'offline_database_provider.dart';
import 'outbox_controller.dart';

/// Holds the active group id (already hashed to int) for the
/// [OutboxController], derived from `activeGroupIdProvider` so every
/// module's outbox writes and the [SyncEngine] flush see the group from
/// app start — not only after a feature that used to bridge it was opened.
final outboxActiveGroupIdProvider = StateProvider<int?>((ref) {
  final id = ref.watch(activeGroupIdProvider);
  return id == null ? null : groupIdHash(id);
});

/// Holds the auth session id captured at enqueue time. Phase 159 stores
/// the snapshot as-is and Phase 160 will use it on replay.
final outboxSessionIdProvider = StateProvider<String?>((ref) => null);

final outboxControllerProvider = Provider<OutboxController>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return OutboxController(
    db: db,
    activeGroupId: () => ref.read(outboxActiveGroupIdProvider),
    sessionIdProvider: () => ref.read(outboxSessionIdProvider),
    conflictStore: ref.watch(conflictRecordStoreProvider),
  );
});
