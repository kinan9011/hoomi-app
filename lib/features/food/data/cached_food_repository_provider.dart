import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/network/connectivity_service.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_food_repository.dart';
import 'food_repository.dart';

/// Cache-aware `FoodRepository` provider used in production.
///
/// Phase 162 / OFFREAD-05. Network-first read cache (served offline or when
/// the server is unreachable); mutations hit the network and are mirrored
/// into the cache.
final cachedFoodRepositoryProvider = Provider<FoodRepository>((ref) {
  final decorator = CachedFoodRepository(
    inner: FoodRepository(ref.watch(dioProvider)),
    db: ref.watch(appDatabaseProvider),
    activeGroupId: () {
      final id = ref.read(activeGroupIdProvider);
      return id == null ? null : groupIdHash(id);
    },
    // Unknown connectivity (still loading / errored) counts as online so the
    // first read goes to the network rather than a possibly stale cache.
    isOnline: () => ref.read(onlineStatusProvider).valueOrNull ?? true,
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
