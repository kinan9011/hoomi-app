import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_ingredient_edit_dialog.dart';

import 'recipe_form_test_harness.dart';

void main() {
  Future<void> open(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    Size size = const Size(1000, 900),
    RecipeIngredientOut? initial,
    Future<bool> Function(RecipeIngredientCreate payload)? onCreate,
    Future<bool> Function(RecipeIngredientUpdate payload)? onUpdate,
    void Function(Object? result)? onResult,
  }) async {
    setRecipeTestSize(tester, size);
    await tester.pumpWidget(
      recipeTestApp(
        locale: locale,
        home: RecipeModalLauncher(
          onOpen: (context) async {
            final result = await showRecipeIngredientEditDialog(
              context,
              initial: initial,
              onCreate: onCreate,
              onUpdate: onUpdate,
            );
            onResult?.call(result);
          },
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  testWidgets('edit in German pre-fills 0.5 as "0,5" and saves 0.5', (
    tester,
  ) async {
    RecipeIngredientUpdate? saved;
    await open(
      tester,
      locale: const Locale('de'),
      initial: testIngredient(quantity: 0.5, unit: 'liters'),
      onUpdate: (payload) async {
        saved = payload;
        return true;
      },
    );

    expect(find.text('0,5'), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.quantity, 0.5);
    expect(saved!.unit, 'liters');
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('add without picking a unit sends "pieces", parses 1,5', (
    tester,
  ) async {
    RecipeIngredientCreate? saved;
    await open(
      tester,
      locale: const Locale('de'),
      onCreate: (payload) async {
        saved = payload;
        return true;
      },
    );

    await tester.enterText(field('Name'), 'Mehl');
    await tester.enterText(field('Menge'), '1,5');
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.unit, 'pieces');
    expect(saved!.quantity, 1.5);
    expect(saved!.name, 'Mehl');
  });

  testWidgets('fractions are accepted as quantities', (tester) async {
    RecipeIngredientCreate? saved;
    await open(
      tester,
      onCreate: (payload) async {
        saved = payload;
        return true;
      },
    );
    await tester.enterText(field('Name'), 'Sugar');
    await tester.enterText(field('Quantity'), '1 1/2');
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(saved?.quantity, 1.5);
  });

  testWidgets('empty name blocks saving with an inline error', (tester) async {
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

    expect(find.text('Enter an ingredient name.'), findsOneWidget);
    expect(calls, 0);
  });

  testWidgets('failed save keeps the modal open with an error', (tester) async {
    await open(tester, onCreate: (_) async => false);
    await tester.enterText(field('Name'), 'Eggs');
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(
      find.text('Could not save the ingredient. Try again.'),
      findsOneWidget,
    );
    expect(find.byType(AlertDialog), findsOneWidget);
  });

  testWidgets('save & add another resets the form for the next item', (
    tester,
  ) async {
    final saved = <RecipeIngredientCreate>[];
    await open(
      tester,
      onCreate: (payload) async {
        saved.add(payload);
        return true;
      },
    );
    await tester.enterText(field('Name'), 'Eggs');
    await tester.enterText(field('Quantity'), '3');
    await tester.tap(find.text('Save & add another'));
    await tester.pumpAndSettle();

    expect(saved.single.name, 'Eggs');
    expect(saved.single.quantity, 3);
    final name = tester.widget<TextFormField>(field('Name'));
    expect(name.controller!.text, isEmpty);
    expect(find.text('1'), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget);
  });

  testWidgets('cancel with unsaved input asks before discarding', (
    tester,
  ) async {
    await open(tester, onCreate: (_) async => true);
    await tester.enterText(field('Name'), 'Butter');
    await tester.pump();

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Discard changes?'), findsOneWidget);

    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('Butter'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('Butter'), findsNothing);
    expect(find.text('Add ingredient'), findsNothing);
  });

  testWidgets('phone width opens a bottom sheet instead of a dialog', (
    tester,
  ) async {
    await open(tester, size: const Size(390, 844), onCreate: (_) async => true);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('legacy edit without callback pops with the update payload', (
    tester,
  ) async {
    Object? result;
    await open(
      tester,
      initial: testIngredient(quantity: 2, unit: 'cup'),
      onResult: (value) => result = value,
    );
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(result, isA<RecipeIngredientUpdate>());
    expect((result! as RecipeIngredientUpdate).unit, 'cup');
  });
}
