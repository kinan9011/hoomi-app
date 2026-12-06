import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/network/connectivity_service.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../../core/offline/outbox_controller_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_locations_repository.dart';
import 'floor_plan_controller.dart' show floorPlanImageCacheDirProvider;
import 'locations_repository.dart';

/// Cache-aware `LocationsRepository` provider used in production.
///
/// Phase 162 / OFFREAD-05. Reads are network-first with a per-group cache
/// fallback when offline; mutations hit the network and update the cache.
final cachedLocationsRepositoryProvider = Provider<LocationsRepository>((ref) {
  final decorator = CachedLocationsRepository(
    inner: LocationsRepository(ref.watch(dioProvider)),
    db: ref.watch(appDatabaseProvider),
    activeGroupId: () {
      final id = ref.read(activeGroupIdProvider);
      return id == null ? null : groupIdHash(id);
    },
    isOnline: () => ref.read(onlineStatusProvider).valueOrNull ?? true,
    outbox: ref.watch(outboxControllerProvider),
    floorPlanDir: () => ref.read(floorPlanImageCacheDirProvider.future),
  );
  ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
    final wasOnline = prev?.valueOrNull ?? false;
    final isOnline = next.valueOrNull ?? false;
    if (isOnline && !wasOnline) {
      Future.microtask(decorator.refreshTrackedKeys);
    }
  });
  return decorator;
});
