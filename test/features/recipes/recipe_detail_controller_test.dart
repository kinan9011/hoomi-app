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
}
