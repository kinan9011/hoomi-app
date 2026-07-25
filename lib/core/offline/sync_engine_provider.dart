import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/items/data/items_repository.dart';
import '../api/dio_provider.dart';
import '../network/connectivity_service.dart';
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
final syncEngineProvider = Provider<SyncEngine>((ref) {
  final engine = SyncEngine(
    itemsRepository: ItemsRepository(ref.watch(dioProvider)),
    outbox: ref.watch(outboxControllerProvider),
    activeGroupId: () => ref.read(outboxActiveGroupIdProvider),
    db: ref.watch(appDatabaseProvider),
  );

  ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
    engine.handleConnectivityChange(
      wasOnline: prev?.valueOrNull ?? false,
      isOnline: next.valueOrNull ?? false,
    );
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
