import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_shopping_repository.dart';
import 'shopping_repository.dart';

/// Cache-aware `ShoppingRepository` provider used in production.
///
/// Phase 162 / OFFREAD-05. Reads are network-first with a cached fallback
/// when offline; mutations still hit the network synchronously.
final cachedShoppingRepositoryProvider = Provider<ShoppingRepository>((ref) {
  return CachedShoppingRepository(
    inner: ShoppingRepository(ref.watch(dioProvider)),
    db: ref.watch(appDatabaseProvider),
    activeGroupId: () {
      final id = ref.read(activeGroupIdProvider);
      return id == null ? null : groupIdHash(id);
    },
  );
});
