import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/recipes/data/recipes_changed_provider.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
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

  group('MealPlanCalendarController — audit fixes', () {
    MealPlanOut entry(String id) => MealPlanOut(
      id: id,
      recipeId: 'recipe-1',
      recipeName: 'Soup',
      plannedDate: '2026-07-11',
      mealSlot: MealSlot.dinner,
    );

    test(
      'deleteEntry removes optimistically and rolls back on failure',
      () async {
        when(
          () => repository.fetchMealPlans(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [entry('a'), entry('b')]);
        final completer = Completer<void>();
        when(
          () => repository.deleteMealPlan(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) => completer.future);
        await controller.load();

        final pending = controller.deleteEntry('a');
        expect(controller.state.entries.map((e) => e.id), ['b']);
        expect(controller.state.byDate['2026-07-11']!.map((e) => e.id), ['b']);

        completer.completeError(const ServerException(message: 'boom'));
        await pending;
        expect(controller.state.entries.map((e) => e.id), ['a', 'b']);
        expect(controller.state.mutationStatus, MealPlanMutationStatus.failure);
      },
    );

    test('a stale fetch does not overwrite a newer one', () async {
      final slow = Completer<List<MealPlanOut>>();
      var call = 0;
      when(
        () => repository.fetchMealPlans(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) {
        call++;
        return call == 1 ? slow.future : Future.value([entry('fresh')]);
      });
      final first = controller.load();
      await controller.refresh();
      slow.complete([entry('stale')]);
      await first;
      expect(controller.state.entries.map((e) => e.id), ['fresh']);
    });
  });

  group('mealPlanCalendarControllerProvider live refresh', () {
    test('recipe WS event and local recipe change refresh the range', () async {
      final repo = _MockMealPlanRepository();
      final queries = <MealPlanQuery>[];
      when(
        () =>
            repo.fetchMealPlans(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((inv) async {
        queries.add(inv.positionalArguments.first as MealPlanQuery);
        return const <MealPlanOut>[];
      });
      final events = StreamController<WsEvent>.broadcast();
      addTearDown(events.close);
      final container = ProviderContainer(
        overrides: [
          mealPlanRepositoryProvider.overrideWithValue(repo),
          wsEventStreamProvider.overrideWith((ref) => events.stream),
        ],
      );
      addTearDown(container.dispose);
      const key = '2026-07-01,2026-07-31';
      final sub = container.listen(
        mealPlanCalendarControllerProvider(key),
        (_, _) {},
      );
      addTearDown(sub.close);
      await Future<void>.delayed(Duration.zero);
      expect(queries, hasLength(1));

      events.add(const WsEvent.recipeMutated());
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);
      expect(queries, hasLength(2));

      container.read(recipesChangedProvider.notifier).state++;
      await Future<void>.delayed(Duration.zero);
      expect(queries, hasLength(3));
      expect(queries.last.from, '2026-07-01');
      expect(queries.last.to, '2026-07-31');
    });
  });
}
