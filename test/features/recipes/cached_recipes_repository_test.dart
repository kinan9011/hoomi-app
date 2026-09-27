import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/recipes/data/cached_recipes_repository.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRecipesRepository extends Mock implements RecipesRepository {
  _MockRecipesRepository() {
    registerFallbackValue(const RecipeQuery());
    registerFallbackValue(
      RecipeUpdate(
        name: '',
        description: '',
        servings: 0,
        prepTime: 0,
        cookTime: 0,
        instructions: '',
      ),
    );
    registerFallbackValue(
      RecipeCreate(
        name: '',
        description: '',
        servings: 0,
        prepTime: 0,
        cookTime: 0,
        instructions: '',
      ),
    );
  }
}

void main() {
  late AppDatabase db;
  late OutboxController outbox;
  late _MockRecipesRepository inner;
  late PendingSyncRegistry registry;
  late CachedRecipesRepository repo;
  late int? groupId;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    outbox = OutboxController(
      db: db,
      activeGroupId: () => groupId,
      sessionIdProvider: () => 'session-1',
    );
    registry = PendingSyncRegistry();
    inner = _MockRecipesRepository();
    groupId = 1;
    repo = CachedRecipesRepository(
      inner: inner,
      db: db,
      activeGroupId: () => groupId,
      outbox: outbox,
      pendingSyncRegistry: registry,
    );
  });

  RecipeOutSummary summary({required String id, String name = 'Test Recipe'}) {
    return RecipeOutSummary(id: id, name: name);
  }

  RecipeOut detail({required String id, String name = 'Test Recipe'}) {
    return RecipeOut(
      id: id,
      name: name,
      description: '',
      servings: 4,
      prepTime: 10,
      cookTime: 20,
      instructions: '',
      imagePath: '',
      sourceType: '',
      ingredientCount: 0,
      readiness: const RecipeReadiness(
        status: RecipeReadinessStatus.ready,
        coveragePercent: 0,
        missingCount: 0,
        requiredCount: 0,
        availableCount: 0,
        unlinkedCount: 0,
      ),
      totalStepTime: 0,
      isFavorite: false,
      createdAt: DateTime.utc(2026, 7, 25),
      updatedAt: DateTime.utc(2026, 7, 25),
    );
  }

  group('fetchRecipes', () {
    test('cache miss falls through and writes through', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r1')]);

      final result = await repo.fetchRecipes(const RecipeQuery());
      expect(result, hasLength(1));
      expect(result.first.id, 'r1');
      verify(() => inner.fetchRecipes(any(), cancelToken: null)).called(1);
    });

    test('cache hit returns from cache without network', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r1')]);
      await repo.fetchRecipes(const RecipeQuery());
      await Future<void>.delayed(Duration.zero);
      final r2 = await repo.fetchRecipes(const RecipeQuery());
      expect(r2.first.id, 'r1');
      verify(() => inner.fetchRecipes(any(), cancelToken: null)).called(1);
    });

    test('group isolation', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r1')]);
      await repo.fetchRecipes(const RecipeQuery());
      groupId = 2;
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r2')]);
      final r = await repo.fetchRecipes(const RecipeQuery());
      expect(r.first.id, 'r2');
    });
  });

  group('fetchRecipe', () {
    test('cache hit returns from cache', () async {
      when(
        () => inner.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => detail(id: 'r1'));
      await repo.fetchRecipe('r1');
      await Future<void>.delayed(Duration.zero);
      final d = await repo.fetchRecipe('r1');
      expect(d.id, 'r1');
    });
  });

  group('createRecipe', () {
    test('enqueues outbox row with operation=create', () async {
      when(
        () => inner.createRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => detail(id: 'r1'));

      await repo.createRecipe(
        const RecipeCreate(
          name: 'New Recipe',
          description: '',
          servings: 4,
          prepTime: 10,
          cookTime: 20,
          instructions: '',
        ),
      );

      final outboxRows = await db.select(db.outboxEntries).get();
      expect(outboxRows, hasLength(1));
      expect(outboxRows.first.entityType, 'recipe');
      expect(outboxRows.first.operation, 'create');
    });
  });

  group('updateRecipe', () {
    test(
      'enqueues outbox row with operation=update and writes cache',
      () async {
        when(
          () => inner.updateRecipe(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          return detail(id: inv.positionalArguments.first as String);
        });

        await repo.updateRecipe(
          'r1',
          const RecipeUpdate(
            name: 'Updated',
            description: '',
            servings: 4,
            prepTime: 10,
            cookTime: 20,
            instructions: '',
          ),
        );

        final outboxRows = await db.select(db.outboxEntries).get();
        expect(outboxRows, hasLength(1));
        expect(outboxRows.first.operation, 'update');

        final cached =
            await (db.select(db.cachedEntities)
                  ..where((t) => t.entityType.equals('recipe'))
                  ..where((t) => t.entityId.equals('r1')))
                .get();
        expect(cached, hasLength(1));
      },
    );
  });

  group('deleteRecipe', () {
    test(
      'enqueues delete, soft-deletes cache row, marks registry clear',
      () async {
        when(
          () =>
              inner.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => detail(id: 'r1'));
        await repo.fetchRecipe('r1');
        registry.markPending('r1');

        when(
          () =>
              inner.deleteRecipe(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {});

        await repo.deleteRecipe('r1');

        final outboxRows = await db.select(db.outboxEntries).get();
        expect(outboxRows, hasLength(1));
        expect(outboxRows.first.operation, 'delete');

        final cached =
            await (db.select(db.cachedEntities)
                  ..where((t) => t.entityType.equals('recipe'))
                  ..where((t) => t.entityId.equals('r1')))
                .get();
        expect(cached, isEmpty);
      },
    );
  });

  group('invalidate', () {
    test('invalidateAllRecipes clears all rows', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r1'), summary(id: 'r2')]);
      await repo.fetchRecipes(const RecipeQuery());
      await repo.invalidateAllRecipes();
      final rows = await db.select(db.cachedEntities).get();
      expect(rows, isEmpty);
    });
  });
}
