import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/events/local_mutation_event.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../../core/offline/outbox_controller_provider.dart';
import '../../../core/offline/pending_sync_registry_provider.dart';
import 'cached_maintenance_repository.dart';
import 'maintenance_repository.dart';

/// Provider for the cache-aware maintenance repository.
///
/// Wired into `lib/main.dart` as a `ProviderScope` override that replaces
/// `maintenanceRepositoryProvider` so the rest of the app transparently
/// reads from the cache.
final cachedMaintenanceRepositoryProvider =
    Provider<CachedMaintenanceRepository>((ref) {
      final inner = MaintenanceRepository(ref.watch(dioProvider));
      final db = ref.read(appDatabaseProvider);
      final outbox = ref.read(outboxControllerProvider);
      final registry = ref.read(pendingSyncRegistryProvider);
      final bus = LocalMutationEvent(0, 'maintenance_entry', '', '');
      ref.onDispose(bus.close);
      return CachedMaintenanceRepository(
        inner: inner,
        db: db,
        activeGroupId: () => ref.read(outboxActiveGroupIdProvider),
        outbox: outbox,
        localMutationBus: bus,
        pendingSyncRegistry: registry,
      );
    });
