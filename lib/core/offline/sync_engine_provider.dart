import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/items/data/items_repository.dart';
import '../../features/locations/data/locations_repository.dart';
import '../../features/maintenance/data/maintenance_repository.dart';
import '../../features/recipes/data/recipes_repository.dart';
import '../../features/shopping/data/shopping_repository.dart';
import '../../features/supplies/data/supplies_repository.dart';
import '../../features/templates/data/templates_repository.dart';
import '../../features/wardrobe/data/wardrobe_items_repository.dart';
import '../api/dio_provider.dart';
import '../network/connectivity_service.dart';
import 'conflict_record_store.dart';
import 'conflict_record_store_provider.dart';
import 'conflict_resolver.dart';
import 'offline_database_provider.dart';
import 'outbox_controller_provider.dart';
import 'sync_engine.dart';

/// Provides the app-lifetime [SyncEngine] instance for the `items` pilot
/// module, wired to [onlineStatusProvider] so an offline->online
/// transition automatically triggers `flushThenPull()` with no manual user
/// action.
///
/// Deliberately a plain, non-auto-disposing `Provider` — per
/// `160-CONTEXT.md`'s "keeps the engine alive for the app's lifetime"
/// decision, unlike `webSocketServiceProvider`.
///
/// Phase 161 wires the [ConflictResolver] and [ConflictRecordStore] so
/// every dispatched outbox entry goes through the LWW / delete-vs-edit /
/// additive-merge verdicts. The spool and utilities repositories are
/// optional — tests that don't exercise additive-merge can pass `null`.
///
/// Phase 163 generalizes the engine to also dispatch the four Tier 2
/// entity types (`maintenance_entry`, `recipe`, `template`). The
/// corresponding inner repositories are wired here.
final syncEngineProvider = Provider<SyncEngine>((ref) {
  final engine = SyncEngine(
    itemsRepository: ItemsRepository(ref.watch(dioProvider)),
    outbox: ref.watch(outboxControllerProvider),
    activeGroupId: () => ref.read(outboxActiveGroupIdProvider),
    db: ref.watch(appDatabaseProvider),
    resolver: ConflictResolver(),
    conflictStore: ref.watch(conflictRecordStoreProvider),
    maintenanceRepository: MaintenanceRepository(ref.watch(dioProvider)),
    recipesRepository: RecipesRepository(ref.watch(dioProvider)),
    templatesRepository: TemplatesRepository(ref.watch(dioProvider)),
    // Wave 7: raw (never cached) repository, so replaying an outbox entry
    // can never re-trigger another outbox enqueue.
    wardrobeItemsRepository: WardrobeItemsRepository(ref.watch(dioProvider)),
    locationsRepository: LocationsRepository(ref.watch(dioProvider)),
    suppliesRepository: SuppliesRepository(ref.watch(dioProvider)),
    shoppingRepository: ShoppingRepository(ref.watch(dioProvider)),
  );

  ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
    engine.handleConnectivityChange(
      wasOnline: prev?.valueOrNull ?? false,
      isOnline: next.valueOrNull ?? false,
    );
  });

  // Switching group exposes that group's pending rows (the outbox is
  // group-scoped) — push them right away instead of on the next flip.
  ref.listen<int?>(outboxActiveGroupIdProvider, (prev, next) {
    if (next != null &&
        next != prev &&
        ref.read(onlineStatusProvider).valueOrNull == true) {
      unawaited(engine.flushOutbox());
    }
  });

  // A fresh app launch that is already online still needs to flush any
  // stale pending entries left over from a previous session — mirrors
  // `webSocketServiceProvider`'s immediate `service.connect()` when a
  // token is already present.
  if (ref.read(onlineStatusProvider).valueOrNull == true) {
    engine.handleConnectivityChange(wasOnline: false, isOnline: true);
  }

  ref.onDispose(engine.dispose);

  return engine;
});
