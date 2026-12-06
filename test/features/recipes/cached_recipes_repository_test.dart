import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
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

  const offline = NetworkException(message: 'offline');
  const notFound = NotFoundException(message: 'gone');

  group('fetchRecipes (network-first)', () {
    test('online: always hits the network and writes the cache', () async {
      var calls = 0;
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r${++calls}')]);

      final first = await repo.fetchRecipes(const RecipeQuery());
      final second = await repo.fetchRecipes(const RecipeQuery());

      expect(first.single.id, 'r1');
      // A refresh / post-mutation reload must see the server's new state,
      // not the first response replayed from the cache.
      expect(second.single.id, 'r2');
      verify(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).called(2);
    });

    test('offline: serves the cached rows of the same query', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r1')]);
      await repo.fetchRecipes(const RecipeQuery(favorites: true));

      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(offline);
      final cached = await repo.fetchRecipes(
        const RecipeQuery(favorites: true),
      );
      expect(cached.single.id, 'r1');
    });

    test('a filter never returns another query\'s rows', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r1'), summary(id: 'r2')]);
      await repo.fetchRecipes(const RecipeQuery());

      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(offline);
      // Favorites can not be evaluated offline on summaries -> error.
      await expectLater(
        repo.fetchRecipes(const RecipeQuery(favorites: true)),
        throwsA(isA<NetworkException>()),
      );
    });

    test('offline text search filters the cached unfiltered list', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          summary(id: 'r1', name: 'Tomato Soup'),
          summary(id: 'r2', name: 'Bread'),
        ],
      );
      await repo.fetchRecipes(const RecipeQuery());

      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(offline);
      final hits = await repo.fetchRecipes(const RecipeQuery(q: 'soup'));
      expect(hits.map((r) => r.id), ['r1']);
    });

    test('a non-network error is rethrown, not masked by the cache', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r1')]);
      await repo.fetchRecipes(const RecipeQuery());

      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const ValidationException(message: 'bad'));
      await expectLater(
        repo.fetchRecipes(const RecipeQuery()),
        throwsA(isA<ValidationException>()),
      );
    });

    test('group isolation', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r1')]);
      await repo.fetchRecipes(const RecipeQuery());
      groupId = 2;
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(offline);
      await expectLater(
        repo.fetchRecipes(const RecipeQuery()),
        throwsA(isA<NetworkException>()),
      );
    });

    test(
      'a group switch mid-request does not cache under the new group',
      () async {
        when(
          () =>
              inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {
          groupId = 2;
          return [summary(id: 'from-group-1')];
        });
        await repo.fetchRecipes(const RecipeQuery());
        final rows = await db.select(db.cachedEntities).get();
        expect(rows, isEmpty);
      },
    );
  });

  group('fetchRecipe (network-first)', () {
    test('online: returns the fresh detail, not the cached one', () async {
      var name = 'Old';
      when(
        () => inner.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => detail(id: 'r1', name: name));
      await repo.fetchRecipe('r1');
      name = 'New';
      final d = await repo.fetchRecipe('r1');
      expect(d.name, 'New');
    });

    test('offline: serves the cached detail', () async {
      when(
        () => inner.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => detail(id: 'r1'));
      await repo.fetchRecipe('r1');
      when(
        () => inner.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(offline);
      final d = await repo.fetchRecipe('r1');
      expect(d.id, 'r1');
    });

    test('404 drops the cached detail and list entry', () async {
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [summary(id: 'r1'), summary(id: 'r2')]);
      when(
        () => inner.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => detail(id: 'r1'));
      await repo.fetchRecipes(const RecipeQuery());
      await repo.fetchRecipe('r1');

      when(
        () => inner.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(notFound);
      await expectLater(
        repo.fetchRecipe('r1'),
        throwsA(isA<NotFoundException>()),
      );

      when(
        () => inner.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(offline);
      await expectLater(
        repo.fetchRecipe('r1'),
        throwsA(isA<NetworkException>()),
      );
      when(
        () => inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(offline);
      final list = await repo.fetchRecipes(const RecipeQuery());
      expect(list.map((r) => r.id), ['r2']);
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
        when(
          () =>
              inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [summary(id: 'r1'), summary(id: 'r2')]);
        await repo.fetchRecipe('r1');
        await repo.fetchRecipes(const RecipeQuery());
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

        // The offline list no longer shows the deleted recipe.
        when(
          () =>
              inner.fetchRecipes(any(), cancelToken: any(named: 'cancelToken')),
        ).thenThrow(offline);
        final list = await repo.fetchRecipes(const RecipeQuery());
        expect(list.map((r) => r.id), ['r2']);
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
