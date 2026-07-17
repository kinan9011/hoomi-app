import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/recipes/data/meal_plan_calendar_controller.dart';
import 'package:hoomi_app/features/recipes/data/meal_plan_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockMealPlanRepository extends Mock implements MealPlanRepository {}

void main() {
  late _MockMealPlanRepository repository;
  late MealPlanCalendarController controller;

  setUpAll(() {
    registerFallbackValue(
      const MealPlanCreate(
        recipeId: 'recipe-1',
        plannedDate: '2026-07-11',
        mealSlot: MealSlot.lunch,
      ),
    );
    registerFallbackValue(
      const MealPlanQuery(from: '2026-07-01', to: '2026-07-31'),
    );
  });

  setUp(() {
    repository = _MockMealPlanRepository();
    controller = MealPlanCalendarController(
      query: const MealPlanQuery(from: '2026-07-01', to: '2026-07-31'),
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  tearDown(() => controller.dispose());

  group('MealPlanCalendarController notes round-trip', () {
    test('createEntry forwards notes from MealPlanCreate', () async {
      when(
        () => repository.createMealPlan(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final request = invocation.positionalArguments.first as MealPlanCreate;
        return MealPlanOut(
          id: 'entry-1',
          recipeId: request.recipeId,
          recipeName: 'Test Recipe',
          plannedDate: request.plannedDate,
          mealSlot: request.mealSlot,
          coverUrl: null,
          notes: request.notes,
        );
      });
      when(
        () => repository.fetchMealPlans(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => []);

      await controller.createEntry(
        const MealPlanCreate(
          recipeId: 'recipe-1',
          plannedDate: '2026-07-11',
          mealSlot: MealSlot.lunch,
          notes: 'Bring lunchbox',
        ),
      );

      final captured =
          verify(
                () => repository.createMealPlan(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as MealPlanCreate;
      expect(captured.notes, 'Bring lunchbox');
    });

    test('createEntry handles null notes', () async {
      when(
        () => repository.createMealPlan(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final request = invocation.positionalArguments.first as MealPlanCreate;
        return MealPlanOut(
          id: 'entry-1',
          recipeId: request.recipeId,
          recipeName: 'Test Recipe',
          plannedDate: request.plannedDate,
          mealSlot: request.mealSlot,
          coverUrl: null,
          notes: request.notes,
        );
      });
      when(
        () => repository.fetchMealPlans(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => []);

      await controller.createEntry(
        const MealPlanCreate(
          recipeId: 'recipe-1',
          plannedDate: '2026-07-11',
          mealSlot: MealSlot.dinner,
        ),
      );

      final captured =
          verify(
                () => repository.createMealPlan(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as MealPlanCreate;
      expect(captured.notes, isNull);
    });
  });
}
