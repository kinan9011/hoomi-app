import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../items/data/items_controller.dart';
import '../../printing/data/printing_spools_controller.dart';
import '../models/migration_models.dart';
import 'homebox_import_controller.dart';
import 'migration_repository.dart';
import 'spoolman_import_controller.dart';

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
