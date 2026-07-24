import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'pending_sync_guard.dart';
import 'pending_sync_registry_provider.dart';

/// Production guard used by the QR / print / deep-link blockers.
final pendingSyncGuardProvider = Provider<PendingSyncGuard>((ref) {
  return PendingSyncGuard(ref.watch(pendingSyncRegistryProvider));
});
