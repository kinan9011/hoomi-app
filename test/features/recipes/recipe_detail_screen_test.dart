import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/recipes/data/meal_plan_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/recipe_detail_screen.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/l10n/app_localizations_en.dart';
import 'package:mocktail/mocktail.dart';

import 'meal_plan_fakes.dart' show FakeMealPlanRepository;
import 'recipe_detail_fixtures.dart';
import '../../helpers/glass_scroll.dart';

void main() {
  late MockRecipesRepository repo;
  final l10n = AppLocalizationsEn();

  setUpAll(registerRecipeFallbacks);

  setUp(() {
    repo = MockRecipesRepository();
  });

  void stubRecipe(RecipeOut value) {
    when(
      () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => value);
  }

  group('states', () {
    testWidgets('not found shows message, keeps AppBar, leads back', (
      tester,
    ) async {
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NotFoundException(message: 'gone'));

      await pumpDetail(tester, repo: repo, deepLink: true);

      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.text(l10n.recipeDetailNotFoundTitle), findsOneWidget);
      // The generic load error is not shown for a 404.
      expect(find.text(l10n.recipeDetailError), findsNothing);

      await tester.tap(find.text(l10n.recipeDetailBackToRecipes));
      await tester.pumpAndSettle();
      expect(find.text('recipes-root'), findsOneWidget);
    });

    testWidgets('load failure shows retry inside a page with an AppBar', (
      tester,
    ) async {
      when(
        () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('offline'));

      await pumpDetail(tester, repo: repo);

      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.text(l10n.recipeDetailError), findsOneWidget);

      stubRecipe(recipe());
      await tester.tap(find.text(l10n.recipeDetailRetry));
      await tester.pumpAndSettle();
      expect(find.text('Pancakes'), findsWidgets);
    });
  });

  group('ingredients', () {
    testWidgets('servings stepper scales quantities with localized units', (
      tester,
    ) async {
      stubRecipe(recipe());
      await pumpDetail(tester, repo: repo);

      expect(find.text('2 kg'), findsOneWidget);
      expect(find.text('0.5 L'), findsOneWidget);
      expect(find.text(l10n.recipeDetailServingsCount(2)), findsOneWidget);

      await tester.ensureCentered(
        find.byTooltip(l10n.recipeDetailServingsIncrease),
      );
      await tester.pump();
      await tester.tap(find.byTooltip(l10n.recipeDetailServingsIncrease));
      await tester.pump();

      expect(find.text(l10n.recipeDetailServingsCount(3)), findsOneWidget);
      expect(find.text('3 kg'), findsOneWidget);
      expect(find.text('0.75 L'), findsOneWidget);

      await tester.tap(find.text(l10n.recipeDetailServingsReset(2)));
      await tester.pump();
      expect(find.text('2 kg'), findsOneWidget);
    });

    testWidgets('unlinked and unit-mismatch are not reported as missing', (
      tester,
    ) async {
      stubRecipe(
        recipe(
          ingredients: [
            ingredient(id: 'a', name: 'Salt', status: 'unlinked'),
            ingredient(id: 'b', name: 'Sugar', status: 'unit-mismatch'),
          ],
        ),
      );
      await pumpDetail(tester, repo: repo);

      expect(find.text(l10n.recipeDetailIngredientUnlinked), findsOneWidget);
      expect(
        find.text(l10n.recipeDetailIngredientUnitMismatch),
        findsOneWidget,
      );
      expect(find.text(l10n.recipeDetailIngredientMissing), findsNothing);
    });

    testWidgets('linked pantry item shows its stock', (tester) async {
      stubRecipe(recipe());
      await pumpDetail(tester, repo: repo);
      expect(find.text('Wheat flour · 5 kg'), findsOneWidget);
    });
  });

  testWidgets('cooking mode ticks off steps and runs a timer', (tester) async {
    stubRecipe(recipe());
    await pumpDetail(tester, repo: repo);

    await tester.tap(find.byTooltip(l10n.commonMore));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.recipeDetailTickOff));
    await tester.pumpAndSettle();
    expect(find.text(l10n.recipeDetailCookModeBanner), findsOneWidget);
    expect(find.text(l10n.recipeDetailStepsProgress(0, 2)), findsOneWidget);
    // Editing controls step aside while cooking.
    expect(find.byTooltip(l10n.recipeDetailItemActions('Flour')), findsNothing);

    await tester.ensureCentered(find.text('Mix everything'));
    await tester.pump();
    await tester.tap(find.text('Mix everything'));
    await tester.pump();
    expect(find.text(l10n.recipeDetailStepsProgress(1, 2)), findsOneWidget);

    await tester.ensureCentered(find.byTooltip(l10n.recipeDetailTimerStart(5)));
    await tester.pump();
    await tester.tap(find.byTooltip(l10n.recipeDetailTimerStart(5)));
    await tester.pump();
    expect(find.text('05:00'), findsOneWidget);

    await tester.tap(find.byTooltip(l10n.recipeDetailTimerCancel).first);
    await tester.pump();
    expect(find.text('05:00'), findsNothing);

    await tester.ensureCentered(find.text(l10n.recipeDetailCookStop));
    await tester.pump();
    await tester.tap(find.text(l10n.recipeDetailCookStop));
    await tester.pump();
    expect(find.text(l10n.recipeDetailCookModeBanner), findsNothing);
  });

  testWidgets('notes save reports failure instead of false success', (
    tester,
  ) async {
    stubRecipe(recipe());
    when(
      () => repo.updateRecipe(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('500'));
    await pumpDetail(tester, repo: repo);

    await tester.ensureCentered(find.text(l10n.recipeDetailEditNotes));
    await tester.pump();
    await tester.tap(find.text(l10n.recipeDetailEditNotes));
    await tester.pumpAndSettle();
    await tester.ensureCentered(find.text(l10n.recipeDetailSaveNotes));
    await tester.pump();
    await tester.tap(find.text(l10n.recipeDetailSaveNotes));
    await tester.pumpAndSettle();

    expect(find.text(l10n.recipeDetailNotesSaveFailed), findsOneWidget);
    expect(find.text(l10n.recipeDetailNotesSaveSuccess), findsNothing);
    // Still editing, so the draft is not lost.
    expect(find.text(l10n.recipeDetailSaveNotes), findsOneWidget);
  });

  testWidgets('delete confirms, pops back and reports success', (tester) async {
    stubRecipe(recipe());
    when(
      () => repo.deleteRecipe(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});
    await pumpDetail(tester, repo: repo);

    await tester.tap(find.byTooltip(l10n.commonMore));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.recipeDetailDelete));
    await tester.pumpAndSettle();
    // The sheet title and confirm button share the same text.
    await tester.tap(find.text(l10n.recipeDetailDeleteRecipeConfirm).last);
    await tester.pumpAndSettle();

    verify(
      () => repo.deleteRecipe('r1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.byType(RecipeDetailScreen), findsNothing);
    expect(find.text('open'), findsOneWidget);
    expect(find.text(l10n.recipeDetailDeletedSuccess), findsOneWidget);
  });

  testWidgets('favorite failure is reported', (tester) async {
    stubRecipe(recipe());
    when(
      () => repo.toggleFavorite(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('500'));
    await pumpDetail(tester, repo: repo);

    await tester.tap(find.byTooltip(l10n.recipeDetailFavoriteAdd));
    await tester.pumpAndSettle();
    expect(find.text(l10n.commonActionFailed), findsOneWidget);
  });

  testWidgets('failed meal-plan add keeps the sheet open with an error', (
    tester,
  ) async {
    stubRecipe(recipe());
    final plans = FakeMealPlanRepository()..failCreate = true;
    await pumpDetail(
      tester,
      repo: repo,
      extraOverrides: [mealPlanRepositoryProvider.overrideWithValue(plans)],
    );

    await tester.tap(find.byTooltip(l10n.recipeDetailAddToPlan));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.recipeDetailAddToPlan).last);
    await tester.pumpAndSettle();

    expect(find.text(l10n.recipeDetailAddToPlanError), findsOneWidget);
    expect(find.text(l10n.recipeDetailAddToPlanSuccess), findsNothing);
  });

  testWidgets('wide windows put ingredients and steps side by side', (
    tester,
  ) async {
    stubRecipe(recipe());
    await pumpDetail(tester, repo: repo, width: 1280, height: 1000);

    final ingredients = tester.getTopLeft(
      find.text(l10n.recipeDetailIngredients),
    );
    final steps = tester.getTopLeft(find.text(l10n.recipeDetailSteps));
    expect((ingredients.dy - steps.dy).abs(), lessThan(24));
    expect(steps.dx, greaterThan(ingredients.dx + 300));
  });

  for (final (name, locale) in [
    ('ar', const Locale('ar')),
    ('de', const Locale('de')),
  ]) {
    testWidgets('fits a phone in $name at 2x text without overflow', (
      tester,
    ) async {
      stubRecipe(recipe());
      await pumpDetail(
        tester,
        repo: repo,
        locale: locale,
        width: 360,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Pancakes'), findsWidgets);

      // Cooking mode swaps in other controls; they must fit too.
      final l10n = lookupAppLocalizations(locale);
      await tester.tap(find.byTooltip(l10n.commonMore));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.recipeDetailTickOff));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  test('share text scales quantities and lists steps', () {
    final text = buildRecipeShareText(
      recipe(sourceUrl: 'https://example.com/pancakes'),
      l10n: l10n,
      localeTag: 'en',
      servings: 4,
    );
    expect(text, contains('Pancakes'));
    expect(text, contains('• 4 kg Flour'));
    expect(text, contains('• 1 L Milk'));
    expect(text, contains('1. Mix everything'));
    expect(text, contains('https://example.com/pancakes'));
  });
}
