import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/events/local_mutation_event.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../../core/offline/outbox_controller_provider.dart';
import '../../../core/offline/pending_sync_registry_provider.dart';
import 'cached_recipes_repository.dart';
import 'recipes_repository.dart';

final cachedRecipesRepositoryProvider = Provider<CachedRecipesRepository>((
  ref,
) {
  final inner = RecipesRepository(ref.watch(dioProvider));
  final db = ref.read(appDatabaseProvider);
  final outbox = ref.read(outboxControllerProvider);
  final registry = ref.read(pendingSyncRegistryProvider);
  final bus = LocalMutationEvent(0, 'recipe', '', '');
  ref.onDispose(bus.close);
  return CachedRecipesRepository(
    inner: inner,
    db: db,
    activeGroupId: () => ref.read(outboxActiveGroupIdProvider),
    outbox: outbox,
    localMutationBus: bus,
    pendingSyncRegistry: registry,
  );
});
