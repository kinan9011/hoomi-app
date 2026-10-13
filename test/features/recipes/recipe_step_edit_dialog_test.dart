import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_step_edit_dialog.dart';

import 'recipe_form_test_harness.dart';

void main() {
  Future<void> open(
    WidgetTester tester, {
    RecipeStepOut? initial,
    Future<bool> Function(RecipeStepCreate payload)? onCreate,
    Future<bool> Function(RecipeStepUpdate payload)? onUpdate,
  }) async {
    setRecipeTestSize(tester, const Size(1000, 900));
    await tester.pumpWidget(
      recipeTestApp(
        home: RecipeModalLauncher(
          onOpen: (context) => showRecipeStepEditDialog(
            context: context,
            recipeId: 'recipe-1',
            initial: initial,
            onCreate: onCreate,
            onUpdate: onUpdate,
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('editing keeps sub-step durations set elsewhere', (tester) async {
    RecipeStepUpdate? saved;
    await open(
      tester,
      initial: const RecipeStepOut(
        id: 'step-1',
        title: 'Dough',
        body: '',
        position: 0,
        durationMinutes: 0,
        imagePath: '',
        subSteps: [
          SubStepData(text: 'Knead', durationMinutes: 10, position: 0),
          SubStepData(text: 'Rest', durationMinutes: 30, position: 1),
        ],
      ),
      onUpdate: (payload) async {
        saved = payload;
        return true;
      },
    );

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Sub-step 1'),
      'Knead well',
    );
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.subSteps!.map((s) => s.text), ['Knead well', 'Rest']);
    expect(saved!.subSteps!.map((s) => s.durationMinutes), [10, 30]);
    expect(saved!.title, 'Dough');
  });

  testWidgets('requires instructions or a sub-step', (tester) async {
    var calls = 0;
    await open(
      tester,
      onCreate: (_) async {
        calls++;
        return true;
      },
    );
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.text('Provide instructions or sub-steps'), findsOneWidget);
    expect(calls, 0);
  });

  testWidgets('sub-steps heading is readable (not onPrimary on surface)', (
    tester,
  ) async {
    await open(tester, onCreate: (_) async => true);
    final heading = tester.widget<Text>(find.text('Sub-steps'));
    final context = tester.element(find.text('Sub-steps'));
    expect(
      heading.style?.color,
      isNot(Theme.of(context).colorScheme.onPrimary),
    );
  });

  testWidgets('duration accepts digits only and saves minutes', (tester) async {
    RecipeStepCreate? saved;
    await open(
      tester,
      onCreate: (payload) async {
        saved = payload;
        return true;
      },
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Instructions'),
      'Boil water',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Duration (minutes)'),
      '-12a',
    );
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(saved?.durationMinutes, 12);
    expect(saved?.body, 'Boil water');
  });
}
