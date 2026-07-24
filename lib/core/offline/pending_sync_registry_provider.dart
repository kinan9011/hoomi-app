import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'pending_sync_registry.dart';

/// Production instance of [PendingSyncRegistry].
///
/// Held in-memory for the pilot. The hydrator in `main.dart` pre-fills it
/// from the outbox on app start so the QR/print blocking layer has
/// immediate visibility into queued mutations.
final pendingSyncRegistryProvider = Provider<PendingSyncRegistry>((ref) {
  final registry = PendingSyncRegistry();
  ref.onDispose(registry.dispose);
  return registry;
});
