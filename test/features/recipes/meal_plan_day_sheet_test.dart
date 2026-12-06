import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/meal_plan_day_sheet.dart';

import '../../helpers/screen_matrix.dart';
import 'meal_plan_fakes.dart';

const _rangeKey = '2026-03-01,2026-03-31';
final _day = DateTime(2026, 3, 14);

Future<void> _pumpSheet(
  WidgetTester tester,
  FakeMealPlanRepository repo, {
  ValueChanged<String>? onOpenRecipe,
}) async {
  usePhoneSurface(tester);
  await tester.pumpWidget(
    wrapMealPlan(
      Scaffold(
        body: MealPlanDaySheet(
          selectedDate: _day,
          rangeKey: _rangeKey,
          onOpenRecipe: onOpenRecipe,
        ),
      ),
      overrides: mealPlanOverrides(mealPlans: repo),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _pickRecipe(WidgetTester tester, String name) async {
  await tester.tap(find.text('Recipe'));
  await tester.pumpAndSettle();
  await tester.tap(find.text(name).last);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('assigning sends the day key, chosen slot and notes', (
    tester,
  ) async {
    final repo = FakeMealPlanRepository(recipeNames: {'r2': 'Lentil soup'});
    await _pumpSheet(tester, repo);

    expect(find.text('No meals are planned for this day.'), findsOneWidget);
    await _pickRecipe(tester, 'Lentil soup');
    await tester.tap(find.widgetWithText(HChip, 'Dinner'));
    await tester.enterText(find.byType(TextFormField), '  Use leftovers ');
    await tester.tap(find.text('Assign'));
    await tester.pumpAndSettle();

    final request = repo.created.single;
    expect(request.recipeId, 'r2');
    expect(request.plannedDate, '2026-03-14');
    expect(request.mealSlot, MealSlot.dinner);
    expect(request.notes, 'Use leftovers');
    expect(find.text('Meal added to the plan.'), findsOneWidget);
    // The new meal shows in the day list right away.
    expect(find.text('Use leftovers'), findsOneWidget);
  });

  testWidgets('a failed create reports failure, not success (regression)', (
    tester,
  ) async {
    // The controller swallows errors into `mutationStatus`; the sheet used
    // to check `status` and always showed "Meal added".
    final repo = FakeMealPlanRepository()..failCreate = true;
    await _pumpSheet(tester, repo);

    await _pickRecipe(tester, 'Pancakes');
    await tester.tap(find.text('Assign'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't add the meal. Try again."), findsOneWidget);
    expect(find.text('Meal added to the plan.'), findsNothing);
  });

  testWidgets('suggests the first free main meal slot', (tester) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: '2026-03-14')],
    );
    await _pumpSheet(tester, repo);

    final lunch = tester.widget<HChip>(find.widgetWithText(HChip, 'Lunch'));
    expect(lunch.selected, isTrue);
  });

  testWidgets('blocks a duplicate recipe in the same slot', (tester) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: '2026-03-14')],
    );
    await _pumpSheet(tester, repo);

    await _pickRecipe(tester, 'Pancakes');
    await tester.tap(find.widgetWithText(HChip, 'Breakfast'));
    await tester.tap(find.text('Assign'));
    await tester.pumpAndSettle();

    expect(
      find.text('This recipe is already planned for this meal.'),
      findsOneWidget,
    );
    expect(repo.created, isEmpty);
  });

  testWidgets('remove shows Undo, and Undo re-creates the same meal', (
    tester,
  ) async {
    final repo = FakeMealPlanRepository(
      entries: [
        mealPlanEntry(
          id: 'a',
          date: '2026-03-14',
          slot: MealSlot.lunch,
          notes: 'Kids',
        ),
      ],
    );
    await _pumpSheet(tester, repo);

    await tester.tap(find.byTooltip('More actions for Pancakes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove meal'));
    await tester.pumpAndSettle();

    expect(repo.deleted, ['a']);
    expect(find.text('Pancakes removed.'), findsOneWidget);
    expect(find.text('No meals are planned for this day.'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    final restored = repo.created.single;
    expect(restored.recipeId, 'r1');
    expect(restored.plannedDate, '2026-03-14');
    expect(restored.mealSlot, MealSlot.lunch);
    expect(restored.notes, 'Kids');
    expect(find.text('Pancakes'), findsOneWidget);
  });

  testWidgets('a failed remove keeps the meal and says so', (tester) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: '2026-03-14')],
    )..failDelete = true;
    await _pumpSheet(tester, repo);

    await tester.tap(find.byTooltip('More actions for Pancakes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove meal'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't remove the meal. Try again."), findsOneWidget);
    expect(find.text('Undo'), findsNothing);
    expect(find.text('Pancakes'), findsOneWidget);
  });

  testWidgets('edit moves the meal to another slot in place (PUT)', (
    tester,
  ) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: '2026-03-14')],
    );
    await _pumpSheet(tester, repo);

    await tester.tap(find.byTooltip('More actions for Pancakes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit meal'));
    await tester.pumpAndSettle();

    final dialog = find.byType(AlertDialog);
    await tester.tap(
      find.descendant(
        of: dialog,
        matching: find.widgetWithText(HChip, 'Snack'),
      ),
    );
    await tester.tap(find.descendant(of: dialog, matching: find.text('Save')));
    await tester.pumpAndSettle();

    final (id, update) = repo.updated.single;
    expect(id, 'a');
    expect(update.mealSlot, MealSlot.snack);
    expect(update.plannedDate, '2026-03-14');
    expect(repo.created, isEmpty);
    expect(repo.deleted, isEmpty);
    expect(find.text('Meal updated.'), findsOneWidget);
  });

  testWidgets('tapping a planned meal opens the recipe', (tester) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: '2026-03-14')],
    );
    String? opened;
    await _pumpSheet(tester, repo, onOpenRecipe: (id) => opened = id);

    await tester.tap(find.text('Pancakes'));
    await tester.pumpAndSettle();

    expect(opened, 'r1');
  });

  testWidgets('entry actions meet the tap target', (tester) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: '2026-03-14')],
    );
    await _pumpSheet(tester, repo);
    await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });
}
