import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/network/connectivity_service.dart';
import '../../../core/offline/offline_database_provider.dart';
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
/// string group id).
final cachedItemsRepositoryProvider = Provider<ItemsRepository>((ref) {
  final decorator = CachedItemsRepository(
    inner: ItemsRepository(ref.watch(dioProvider)),
    db: ref.watch(appDatabaseProvider),
    activeGroupId: () {
      final id = ref.read(activeGroupIdProvider);
      return id == null ? null : groupIdHash(id);
    },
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
