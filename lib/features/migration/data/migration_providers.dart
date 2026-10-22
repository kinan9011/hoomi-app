import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../_shared/providers.dart';
import '../../expenses/data/account_list_controller.dart';
import '../../expenses/data/import_batches_list_controller.dart';
import '../../expenses/data/transaction_list_controller.dart';
import '../../food/data/food_sync.dart';
import '../../items/data/items_controller.dart';
import '../../printing/data/printing_spools_controller.dart';
import '../../recipes/data/recipes_changed_provider.dart';
import '../../shopping/data/shopping_lists_controller.dart';
import '../../subscription_tracker/data/subscription_tracker_sync.dart';
import '../models/migration_models.dart';
import 'firefly_source.dart';
import 'grocy_source.dart';
import 'homebox_import_controller.dart';
import 'live_import_controller.dart';
import 'live_source.dart';
import 'mealie_source.dart';
import 'migration_repository.dart';
import 'spoolman_import_controller.dart';
import 'tandoor_source.dart';
import 'wallos_source.dart';

/// A plain Dio for the user's own Homebox / Spoolman server: no Hoomi auth,
/// group header, cache or certificate pinning, so Hoomi credentials and
/// pinning rules never touch a third-party server. Overridable in tests.
final sourceDioFactoryProvider = Provider<Dio Function()>(
  (ref) =>
      () => Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 90),
          headers: const {'Accept': 'application/json'},
        ),
      ),
);

final homeboxImportControllerProvider =
    StateNotifierProvider.autoDispose<
      HomeboxImportController,
      HomeboxImportState
    >((ref) {
      return HomeboxImportController(
        repository: ref.watch(migrationRepositoryProvider),
        sourceDio: ref.watch(sourceDioFactoryProvider),
        // The import changes what the item list shows.
        onItemsChanged: () {
          ref.invalidate(itemsControllerProvider);
        },
      );
    });

final spoolmanImportControllerProvider =
    StateNotifierProvider.autoDispose<
      SpoolmanImportController,
      SpoolmanImportState
    >((ref) {
      return SpoolmanImportController(
        repository: ref.watch(migrationRepositoryProvider),
        sourceDio: ref.watch(sourceDioFactoryProvider),
        onSpoolsChanged: () {
          ref.invalidate(printingSpoolsControllerProvider);
        },
      );
    });

/// The reader/writer of each live service.
LiveSource liveSourceFor(LiveSourceId id) => switch (id) {
  LiveSourceId.wallos => const WallosSource(),
  LiveSourceId.firefly => const FireflySource(),
  LiveSourceId.mealie => const MealieSource(),
  LiveSourceId.tandoor => const TandoorSource(),
  LiveSourceId.grocy => const GrocySource(),
};

final liveImportControllerProvider = StateNotifierProvider.autoDispose
    .family<LiveImportController, LiveImportState, LiveSourceId>((ref, id) {
      return LiveImportController(
        source: liveSourceFor(id),
        repository: ref.watch(migrationRepositoryProvider),
        sourceDio: ref.watch(sourceDioFactoryProvider),
        modules: () => ref.read(usableModulesProvider),
        onChanged: () {
          // Lists of the target module refetch.
          switch (id) {
            case LiveSourceId.wallos:
              ref.read(subscriptionTrackerDataRevisionProvider.notifier).bump();
            case LiveSourceId.firefly:
              ref.invalidate(importBatchesListControllerProvider);
              ref.invalidate(transactionListControllerProvider);
              ref.invalidate(accountListControllerProvider);
            case LiveSourceId.mealie || LiveSourceId.tandoor:
              notifyRecipesChanged(ref);
            case LiveSourceId.grocy:
              notifyFoodDataChanged(ref);
              ref.invalidate(shoppingListsControllerProvider);
              notifyRecipesChanged(ref);
          }
        },
      );
    });
