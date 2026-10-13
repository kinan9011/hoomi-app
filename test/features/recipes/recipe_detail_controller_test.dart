import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/recipes/data/recipe_detail_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRecipesRepository extends Mock implements RecipesRepository {}

RecipeOut _stubRecipe({String id = 'r1'}) => RecipeOut(
  id: id,
  name: 'Test',
  description: '',
  servings: 0,
  prepTime: 0,
  cookTime: 0,
  instructions: '',
  imagePath: '',
  sourceType: 'manual',
  readiness: RecipeReadiness(
    status: RecipeReadinessStatus.ready,
    coveragePercent: 0,
    missingCount: 0,
    requiredCount: 0,
    availableCount: 0,
    unlinkedCount: 0,
  ),
  totalStepTime: 0,
  ingredientCount: 0,
  isFavorite: false,
);

void main() {
  setUpAll(() {
    registerFallbackValue(const RecipePhotoUpdate(caption: null));
    registerFallbackValue(const RecipeUpdate(name: '', description: ''));
    registerFallbackValue(FormData());
    registerFallbackValue(<String>[]);
  });

  group('RecipeDetailController — link/unlink related', () {
    late _MockRecipesRepository repo;
    late RecipeDetailController controller;
    const recipeId = 'r1';

    setUp(() {
      repo = _MockRecipesRepository();
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _stubRecipe());
      when(
        () => repo.linkRelated(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => repo.unlinkRelated(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      controller = RecipeDetailController(
        recipeId: recipeId,
        repository: repo,
        cancelToken: CancelToken(),
      );
    });

    test(
      'linkRelated calls repository with recipe id + target id, refetches',
      () async {
        await controller.linkRelated('r2');
        verify(
          () => repo.linkRelated(
            recipeId,
            'r2',
            cancelToken: any(named: 'cancelToken'),
          ),
        );
        verify(
          () => repo.fetchRecipe(
            recipeId,
            cancelToken: any(named: 'cancelToken'),
          ),
        );
      },
    );

    test('unlinkRelated calls repository and refetches', () async {
      await controller.unlinkRelated('r2');
      verify(
        () => repo.unlinkRelated(
          recipeId,
          'r2',
          cancelToken: any(named: 'cancelToken'),
        ),
      );
      verify(
        () =>
            repo.fetchRecipe(recipeId, cancelToken: any(named: 'cancelToken')),
      );
    });
  });

  group('RecipeDetailController — photo reorder / caption', () {
    late _MockRecipesRepository repo;
    late RecipeDetailController controller;
    const recipeId = 'r1';

    setUp(() {
      repo = _MockRecipesRepository();
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _stubRecipe());
      when(
        () => repo.reorderPhotos(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => repo.updatePhoto(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => RecipePhotoOut(
          id: 'p1',
          filePath: '',
          fileUrl: '',
          position: 0,
          isCover: false,
        ),
      );
      controller = RecipeDetailController(
        recipeId: recipeId,
        repository: repo,
        cancelToken: CancelToken(),
      );
    });

    test('reorderPhotos calls repository with new ids and refetches', () async {
      await controller.reorderPhotos(['p1', 'p2', 'p3']);
      verify(
        () => repo.reorderPhotos(recipeId, [
          'p1',
          'p2',
          'p3',
        ], cancelToken: any(named: 'cancelToken')),
      );
      verify(
        () =>
            repo.fetchRecipe(recipeId, cancelToken: any(named: 'cancelToken')),
      );
    });

    test('updatePhotoCaption passes caption via RecipePhotoUpdate', () async {
      await controller.updatePhotoCaption('p1', 'new caption');
      verify(
        () => repo.updatePhoto(
          'p1',
          any(
            that: isA<RecipePhotoUpdate>().having(
              (u) => u.caption,
              'caption',
              'new caption',
            ),
          ),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });

  group('RecipeDetailController — divergence #10 ingredient', () {
    test(
      'RecipeIngredientOut with requiredQuantity != quantity is parsed with quantity intact',
      () {
        final ing = RecipeIngredientOut.fromJson(<String, dynamic>{
          'id': 'i1',
          'name': 'Flour',
          'quantity': 4,
          'unit': 'cup',
          'optional': false,
          'createdAt': null,
          'updatedAt': null,
          'availabilityStatus': 'ok',
          'availableQuantity': 2,
          'requiredQuantity': 4,
          'linkType': 'none',
        });
        expect(ing.quantity, 4);
        expect(ing.requiredQuantity, 4);
      },
    );
  });

  group('RecipeDetailController — error handling', () {
    test(
      'linkRelated records relatedStatus=failure when repository throws',
      () async {
        final repo = _MockRecipesRepository();
        when(
          () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => _stubRecipe());
        when(
          () => repo.linkRelated(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(const NetworkException(message: 'boom'));
        final controller = RecipeDetailController(
          recipeId: 'r1',
          repository: repo,
          cancelToken: CancelToken(),
        );
        await controller.linkRelated('r2');
        expect(controller.state.relatedStatus, RecipeMutationStatus.failure);
      },
    );
  });

  group('RecipeDetailController — audit fixes', () {
    late _MockRecipesRepository repo;
    late RecipeDetailController controller;
    late int changes;

    RecipePhotoOut photo(String id, int position, {bool cover = false}) =>
        RecipePhotoOut(
          id: id,
          filePath: '',
          fileUrl: 'https://x/$id',
          position: position,
          isCover: cover,
        );

    setUp(() {
      repo = _MockRecipesRepository();
      changes = 0;
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _stubRecipe());
      controller = RecipeDetailController(
        recipeId: 'r1',
        repository: repo,
        cancelToken: CancelToken(),
        onRecipesChanged: () => changes++,
      );
    });

    test('updateRecipe rethrows failures so the UI can report them', () async {
      when(
        () => repo.updateRecipe(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ServerException(message: 'boom'));
      await controller.load();
      await expectLater(
        controller.updateRecipe(const RecipeUpdate(name: 'X', description: '')),
        throwsA(isA<ServerException>()),
      );
      expect(changes, 0);
    });

    test('updateRecipe applies the returned recipe and notifies', () async {
      when(
        () => repo.updateRecipe(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _stubRecipe().copyWith(name: 'Renamed'));
      await controller.load();
      await controller.updateRecipe(
        const RecipeUpdate(name: 'Renamed', description: ''),
      );
      expect(controller.state.detail?.name, 'Renamed');
      expect(changes, 1);
    });

    test('toggleFavorite is optimistic and rolls back on failure', () async {
      final completer = Completer<RecipeOut>();
      when(
        () =>
            repo.toggleFavorite(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => completer.future);
      await controller.load();

      final pending = controller.toggleFavorite();
      expect(controller.state.detail?.isFavorite, isTrue);
      // A second tap while in flight is ignored (the endpoint toggles).
      await controller.toggleFavorite();
      verify(
        () =>
            repo.toggleFavorite(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);

      completer.completeError(const ServerException(message: 'boom'));
      await pending;
      expect(controller.state.detail?.isFavorite, isFalse);
      expect(controller.state.favoriteStatus, RecipeMutationStatus.failure);
      expect(changes, 0);
    });

    test('toggleFavorite uses the server result without a refetch', () async {
      when(
        () =>
            repo.toggleFavorite(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _stubRecipe().copyWith(isFavorite: true));
      await controller.load();
      await controller.toggleFavorite();
      expect(controller.state.detail?.isFavorite, isTrue);
      expect(controller.state.favoriteStatus, RecipeMutationStatus.success);
      verify(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(changes, 1);
    });

    test('a stale detail response does not overwrite a newer one', () async {
      final slow = Completer<RecipeOut>();
      var call = 0;
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) {
        call++;
        if (call == 1) return slow.future;
        return Future.value(_stubRecipe().copyWith(name: 'Fresh'));
      });
      final first = controller.load();
      await controller.refresh();
      slow.complete(_stubRecipe().copyWith(name: 'Stale'));
      await first;
      expect(controller.state.detail?.name, 'Fresh');
    });

    test('deleteRecipe after dispose does not throw', () async {
      final completer = Completer<void>();
      when(
        () => repo.deleteRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => completer.future);
      final pending = controller.deleteRecipe();
      controller.dispose();
      completer.complete();
      await expectLater(pending, completes);
    });

    test('deleting the cover photo is one call (server promotes)', () async {
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => _stubRecipe().copyWith(
          photos: [photo('p1', 0, cover: true), photo('p2', 1)],
        ),
      );
      when(
        () => repo.deletePhoto(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      when(
        () => repo.setPhotoCover(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await controller.load();
      await controller.deletePhoto('p1');
      verify(
        () => repo.deletePhoto('p1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      verifyNever(
        () => repo.setPhotoCover(any(), cancelToken: any(named: 'cancelToken')),
      );
      expect(controller.state.photoStatus, RecipeMutationStatus.success);
      expect(changes, 1);
    });

    test(
      'replacePhotoBytes keeps the cover flag and gallery position',
      () async {
        when(
          () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => _stubRecipe().copyWith(
            photos: [
              photo('p1', 0, cover: true),
              photo('p2', 1),
              photo('p3', 2),
            ],
          ),
        );
        when(
          () => repo.uploadPhoto(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => photo('new', 3));
        when(
          () => repo.deletePhoto(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {});
        when(
          () =>
              repo.setPhotoCover(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {});
        when(
          () => repo.reorderPhotos(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        await controller.load();

        final ok = await controller.replacePhotoBytes(
          'p1',
          bytes: const [1, 2, 3],
          filename: 'a.jpg',
        );

        expect(ok, isTrue);
        verify(
          () => repo.deletePhoto('p1', cancelToken: any(named: 'cancelToken')),
        ).called(1);
        verify(
          () =>
              repo.setPhotoCover('new', cancelToken: any(named: 'cancelToken')),
        ).called(1);
        verify(
          () => repo.reorderPhotos('r1', [
            'new',
            'p2',
            'p3',
          ], cancelToken: any(named: 'cancelToken')),
        ).called(1);
      },
    );

    test('ingredient mutation notifies the recipe list', () async {
      when(
        () => repo.deleteIngredient(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      await controller.load();
      await controller.deleteIngredient('i1');
      expect(changes, 1);
    });
  });
}
