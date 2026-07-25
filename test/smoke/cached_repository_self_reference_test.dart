import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:hoomi_app/features/calendar/data/cached_calendar_repository_provider.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/maintenance/data/cached_maintenance_repository_provider.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/recipes/data/cached_recipes_repository_provider.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/templates/data/cached_templates_repository_provider.dart';
import 'package:hoomi_app/features/templates/data/templates_repository.dart';

void main() {
  test(
    'production-style overrides resolve cached repositories without '
    'self-referencing',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);

      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          dioProvider.overrideWith((ref) => Dio()),
          // Mirror the production ProviderScope wiring from main.dart so the
          // override chain matches reality. Cached* classes implement their
          // respective inner repository interfaces; overrideWith returns
          // the cached instance to satisfy the original's static type.
          recipesRepositoryProvider.overrideWith(
            (ref) => ref.watch(cachedRecipesRepositoryProvider),
          ),
          maintenanceRepositoryProvider.overrideWith(
            (ref) => ref.watch(cachedMaintenanceRepositoryProvider),
          ),
          templatesRepositoryProvider.overrideWith(
            (ref) => ref.watch(cachedTemplatesRepositoryProvider),
          ),
          calendarRepositoryProvider.overrideWith(
            (ref) => ref.watch(cachedCalendarRepositoryProvider),
          ),
        ],
      );
      addTearDown(container.dispose);

      // Reading the four cached providers + the controllers downstream must
      // not throw "A provider cannot depend on itself". If the bug regresses,
      // the assertion fires synchronously here.
      expect(container.read(cachedRecipesRepositoryProvider), isNotNull);
      expect(
        container.read(cachedMaintenanceRepositoryProvider),
        isNotNull,
      );
      expect(container.read(cachedTemplatesRepositoryProvider), isNotNull);
      expect(container.read(cachedCalendarRepositoryProvider), isNotNull);
    },
  );
}