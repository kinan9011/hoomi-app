import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../../core/offline/outbox_controller_provider.dart';
import '../../../core/offline/pending_sync_registry_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_wardrobe_items_repository.dart';
import 'wardrobe_items_repository.dart';

/// Cache-aware `WardrobeItemsRepository` provider used in production.
///
/// Swaps in place of `wardrobeItemsRepositoryProvider` via the
/// `ProviderScope` override in `lib/main.dart` (Wave 7 / offline). Also
/// bridges the active group id into `outboxActiveGroupIdProvider` — the
/// hash `SyncEngine` reads to scope its own outbox reads — the same way
/// `cachedItemsRepositoryProvider` does. Only one feature needs to own this
/// bridge; Wardrobe reuses the items pilot's rather than writing a second,
/// competing listener onto the same provider.
final cachedWardrobeItemsRepositoryProvider =
    Provider<WardrobeItemsRepository>((ref) {
      ref.listen<String?>(
        activeGroupIdProvider,
        (_, next) {
          ref.read(outboxActiveGroupIdProvider.notifier).state = next == null
              ? null
              : groupIdHash(next);
        },
        fireImmediately: true,
      );

      final dio = ref.watch(dioProvider);
      return CachedWardrobeItemsRepository(
        inner: WardrobeItemsRepository(dio),
        dio: dio,
        db: ref.watch(appDatabaseProvider),
        activeGroupId: () {
          final id = ref.read(activeGroupIdProvider);
          return id == null ? null : groupIdHash(id);
        },
        outbox: ref.watch(outboxControllerProvider),
        pendingSyncRegistry: ref.watch(pendingSyncRegistryProvider),
      );
    });
