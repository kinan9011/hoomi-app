import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_tags_repository.dart';
import 'tags_repository.dart';

/// Cache-aware `TagsRepository` provider used in production.
///
/// Swaps in place of `tagsRepositoryProvider` via the `ProviderScope`
/// override in `lib/main.dart`. Reads are network-first with an offline
/// fallback; mutations hit the network directly.
final cachedTagsRepositoryProvider = Provider<TagsRepository>((ref) {
  return CachedTagsRepository(
    inner: TagsRepository(ref.watch(dioProvider)),
    db: ref.watch(appDatabaseProvider),
    activeGroupId: () {
      final id = ref.read(activeGroupIdProvider);
      return id == null ? null : groupIdHash(id);
    },
  );
});
