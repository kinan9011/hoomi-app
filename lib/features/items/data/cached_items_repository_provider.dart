import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/events/local_mutation_event_bus_provider.dart';
import '../../../core/network/connectivity_service.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../../core/offline/outbox_controller_provider.dart';
import '../../../core/offline/pending_sync_guard_provider.dart';
import '../../../core/offline/pending_sync_registry_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_items_repository.dart';
import 'group_id_hash.dart';
import 'items_repository.dart';

/// Cache-aware repository that should be used in production.
///
/// Swaps in place of the raw `itemsRepositoryProvider` via the
/// `ProviderScope` override in `lib/main.dart`. The decorator caches
/// list / detail / path / lending / condition / maintenance / asset /
/// trash / active-lending reads and writes them through to the
/// `CachedEntities` table keyed by `group_id` (hashed from the active
/// string group id). Mutations (Phase 159) enqueue to the outbox and
/// block QR / print / deep-link operations against client- ids via
/// the [PendingSyncGuard].
final cachedItemsRepositoryProvider = Provider<ItemsRepository>((ref) {
  // Bridge the active group id into the outbox controller so mutations
  // use the same group hash that the cache writes use.
  ref.listen<String?>(activeGroupIdProvider, (_, next) {
    ref.read(outboxActiveGroupIdProvider.notifier).state =
        next == null ? null : groupIdHash(next);
  }, fireImmediately: true);

  final decorator = CachedItemsRepository(
    inner: ItemsRepository(ref.watch(dioProvider)),
    db: ref.watch(appDatabaseProvider),
    activeGroupId: () {
      final id = ref.read(activeGroupIdProvider);
      return id == null ? null : groupIdHash(id);
    },
    outbox: ref.watch(outboxControllerProvider),
    localMutationBus: ref.watch(localMutationEventBusProvider),
    pendingSyncRegistry: ref.watch(pendingSyncRegistryProvider),
    pendingSyncGuard: ref.watch(pendingSyncGuardProvider),
  );

  // Background refresh on offline → online transitions.
  ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
    final wasOnline = prev?.valueOrNull ?? false;
    final isOnline = next.valueOrNull ?? false;
    if (isOnline && !wasOnline) {
      Future.microtask(decorator.refreshTrackedKeys);
    }
  });

  return decorator;
});
