import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/recipe_create_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

import 'recipe_form_test_harness.dart';

class _MockRecipesRepository extends Mock implements RecipesRepository {}

void main() {
  late _MockRecipesRepository repo;

  setUpAll(() {
    registerFallbackValue(const RecipeCreate(name: ''));
    registerFallbackValue(const RecipeUpdate(name: '', description: ''));
    registerFallbackValue(
      const RecipeImportRequest(
        sourceType: 'url',
        recipe: RecipeCreate(name: ''),
      ),
    );
  });

  setUp(() {
    repo = _MockRecipesRepository();
    when(
      () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);
  });

  Future<void> pumpScreen(
    WidgetTester tester, {
    required String location,
    Locale locale = const Locale('en'),
    Size size = const Size(800, 1000),
    Brightness brightness = Brightness.light,
    double textScale = 1,
  }) async {
    setRecipeTestSize(tester, size);
    final router = GoRouter(
      initialLocation: '/start',
      routes: [
        GoRoute(
          path: '/start',
          builder: (context, state) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => context.push(location),
                child: const Text('go'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/recipes',
          builder: (context, state) => const Text('recipes root'),
        ),
        GoRoute(
          path: '/recipes/new',
          builder: (context, state) =>
              const RecipeCreateScreen(showAppBar: true),
        ),
        GoRoute(
          path: '/recipes/:id',
          builder: (context, state) =>
              Text('detail ${state.pathParameters['id']}'),
        ),
        GoRoute(
          path: '/recipes/:id/edit',
          builder: (context, state) => RecipeCreateScreen(
            recipeId: state.pathParameters['id'],
            showAppBar: true,
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [recipesRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp.router(
          locale: locale,
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: brightness,
          ),
          localizationsDelegates: const [
            ...AppLocalizations.localizationsDelegates,
            FlutterQuillLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          routerConfig: router,
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
  }

  Finder nameField() => find.byType(TextFormField).first;

  Finder labeled(String label) => find.widgetWithText(TextFormField, label);

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  group('create', () {
    testWidgets('empty name shows an inline error and does not save', (
      tester,
    ) async {
      await pumpScreen(tester, location: '/recipes/new');
      await tester.tap(find.text('Save Recipe'));
      await tester.pumpAndSettle();

      expect(find.text('Required'), findsOneWidget);
      verifyNever(() => repo.createRecipe(any()));
    });

    testWidgets(
      'German decimals are parsed and servings default to the backend default',
      (tester) async {
        final l10n = lookupAppLocalizations(const Locale('de'));
        RecipeCreate? sent;
        when(
          () =>
              repo.createRecipe(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((invocation) async {
          sent = invocation.positionalArguments.first as RecipeCreate;
          return testRecipe(id: 'new-1', name: sent!.name);
        });

        await pumpScreen(
          tester,
          location: '/recipes/new',
          locale: const Locale('de'),
        );
        await tester.enterText(nameField(), 'Pfannkuchen');
        await tapVisible(tester, find.text(l10n.recipeCreateFieldNutrition));
        await tester.enterText(labeled(l10n.recipeCreateFieldProtein), '12,5');
        await tester.enterText(labeled(l10n.recipeCreateFieldSugar), '0.5');
        await tester.tap(find.text(l10n.recipeCreateSave));
        await tester.pumpAndSettle();

        expect(sent, isNotNull);
        expect(sent!.name, 'Pfannkuchen');
        expect(sent!.servings, RecipesRepository.defaultServings);
        expect(sent!.nutrition?.protein, 12.5);
        expect(sent!.nutrition?.sugar, 0.5);
        // Instructions are optional (backend does not require them).
        expect(sent!.instructions, isNull);
        expect(find.text('detail new-1'), findsOneWidget);
      },
    );

    testWidgets('a second tap while saving does not submit twice', (
      tester,
    ) async {
      final pending = Completer<RecipeOut>();
      when(
        () => repo.createRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => pending.future);

      await pumpScreen(tester, location: '/recipes/new');
      await tester.enterText(nameField(), 'Soup');
      await tester.tap(find.text('Save Recipe'));
      await tester.pump();
      await tester.tap(find.text('Saving…'));
      await tester.pump();

      verify(
        () => repo.createRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);
      pending.complete(testRecipe(id: 'soup'));
      await tester.pumpAndSettle();
      expect(find.text('detail soup'), findsOneWidget);
    });

    testWidgets('typed values survive switching tabs', (tester) async {
      await pumpScreen(tester, location: '/recipes/new');
      await tester.enterText(nameField(), 'Curry');
      await tester.tap(find.text('Import URL'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Manual'));
      await tester.pumpAndSettle();
      expect(find.text('Curry'), findsOneWidget);
    });

    testWidgets('closing with changes asks before discarding', (tester) async {
      await pumpScreen(tester, location: '/recipes/new');
      await tester.enterText(nameField(), 'Draft');
      await tester.pump();

      await tester.tap(find.byTooltip('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);
      await tester.tap(find.text('Keep editing'));
      await tester.pumpAndSettle();
      expect(find.text('Draft'), findsOneWidget);

      // System back goes through the same guard.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.text('go'), findsOneWidget);
    });

    testWidgets('closing an untouched form leaves without a prompt', (
      tester,
    ) async {
      await pumpScreen(tester, location: '/recipes/new');
      await tester.tap(find.byTooltip('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsNothing);
      expect(find.text('go'), findsOneWidget);
    });
  });

  group('import from URL', () {
    testWidgets('normalizes the URL and units, drops nothing valid', (
      tester,
    ) async {
      when(
        () => repo.scrapeRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const RecipeScrapeResponse(
          recipe: ScrapedRecipeData(
            name: 'Pancakes',
            ingredients: [
              ScrapedIngredient(quantity: 2, unit: 'cups', name: ' Flour '),
              ScrapedIngredient(quantity: 1, unit: 'tbsp', name: 'Sugar'),
            ],
            steps: ['Mix', '  ', 'Fry'],
          ),
          imageUrl: '',
          partial: false,
          tags: ['breakfast'],
        ),
      );
      RecipeImportRequest? sent;
      when(
        () => repo.importRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((invocation) async {
        sent = invocation.positionalArguments.first as RecipeImportRequest;
        return testRecipe(id: 'imported');
      });

      await pumpScreen(tester, location: '/recipes/new');
      await tester.tap(find.text('Import URL'));
      await tester.pumpAndSettle();
      await tester.enterText(labeled('Recipe URL'), 'example.com/pancakes');
      await tester.tap(find.text('Preview'));
      await tester.pumpAndSettle();

      verify(
        () => repo.scrapeRecipe(
          'https://example.com/pancakes',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(find.text('Pancakes'), findsOneWidget);

      await tester.tap(find.text('Import Recipe'));
      await tester.pumpAndSettle();

      expect(sent, isNotNull);
      expect(sent!.sourceUrl, 'https://example.com/pancakes');
      expect(sent!.imageUrl, isNull);
      expect(sent!.ingredients!.map((i) => i.unit), ['pieces', 'tbsp']);
      expect(sent!.ingredients!.first.name, 'Flour');
      expect(sent!.steps, ['Mix', 'Fry']);
      expect(sent!.tags, ['breakfast']);
      expect(find.text('detail imported'), findsOneWidget);
    });

    testWidgets('an ingredient without a name blocks the import', (
      tester,
    ) async {
      when(
        () => repo.scrapeRecipe(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const RecipeScrapeResponse(
          recipe: ScrapedRecipeData(name: 'Toast', ingredients: []),
          imageUrl: '',
          partial: true,
        ),
      );

      await pumpScreen(tester, location: '/recipes/new');
      await tester.tap(find.text('Import URL'));
      await tester.pumpAndSettle();
      await tester.enterText(labeled('Recipe URL'), 'https://example.com/t');
      await tester.tap(find.text('Preview'));
      await tester.pumpAndSettle();
      await tapVisible(tester, find.text('Add ingredient'));
      await tester.tap(find.text('Import Recipe'));
      await tester.pumpAndSettle();

      expect(find.text('Enter an ingredient name.'), findsOneWidget);
      verifyNever(
        () => repo.importRecipe(any(), cancelToken: any(named: 'cancelToken')),
      );
    });
  });

  group('edit', () {
    RecipeOut existing() => testRecipe(
      id: 'r1',
      name: 'Pancakes',
      description: 'Fluffy',
      servings: 4,
      instructions: '<p>Mix and fry.</p>',
      nutrition: const NutritionInfo(protein: 0.5),
    );

    setUp(() {
      when(
        () => repo.fetchRecipe('r1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => existing());
    });

    testWidgets('pre-fills every field with locale-formatted numbers', (
      tester,
    ) async {
      await pumpScreen(
        tester,
        location: '/recipes/r1/edit',
        locale: const Locale('de'),
      );
      expect(find.text('Pancakes'), findsWidgets);
      expect(find.text('Fluffy'), findsOneWidget);
      expect(find.text('4'), findsOneWidget);
      expect(find.text('10'), findsOneWidget);
      expect(find.text('15'), findsOneWidget);
      expect(find.text('0,5'), findsOneWidget);
    });

    testWidgets('saving without changes sends nothing and leaves', (
      tester,
    ) async {
      await pumpScreen(tester, location: '/recipes/r1/edit');
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      verifyNever(
        () => repo.updateRecipe(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
      expect(find.text('go'), findsOneWidget);
    });

    testWidgets('a failed save keeps the form and re-enables saving', (
      tester,
    ) async {
      when(
        () => repo.updateRecipe(
          'r1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));

      await pumpScreen(tester, location: '/recipes/r1/edit');
      await tester.enterText(nameField(), 'Renamed');
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();

      expect(find.text('Could not save changes. Try again.'), findsOneWidget);
      expect(find.text('Renamed'), findsOneWidget);
      final save = tester.widget<HButton>(
        find.ancestor(
          of: find.text('Save changes'),
          matching: find.byType(HButton),
        ),
      );
      expect(save.onPressed, isNotNull);
    });

    testWidgets('saves the full record and keeps untouched instructions', (
      tester,
    ) async {
      RecipeUpdate? sent;
      when(
        () => repo.updateRecipe(
          'r1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        sent = invocation.positionalArguments[1] as RecipeUpdate;
        return existing();
      });

      await pumpScreen(tester, location: '/recipes/r1/edit');
      await tester.enterText(nameField(), 'Best pancakes');
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();

      expect(sent, isNotNull);
      expect(sent!.name, 'Best pancakes');
      expect(sent!.description, 'Fluffy');
      expect(sent!.servings, 4);
      expect(sent!.prepTime, 10);
      expect(sent!.cookTime, 15);
      expect(sent!.instructions, '<p>Mix and fry.</p>');
      expect(sent!.nutrition?.protein, 0.5);
      expect(find.text('go'), findsOneWidget);
    });
  });
  group('layout', () {
    for (final (name, locale, brightness) in [
      ('ar dark', const Locale('ar'), Brightness.dark),
      ('de light', const Locale('de'), Brightness.light),
    ]) {
      testWidgets('create tabs fit a phone at 2x text ($name)', (tester) async {
        when(
          () =>
              repo.scrapeRecipe(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => const RecipeScrapeResponse(
            recipe: ScrapedRecipeData(
              name: 'A very long recipe name that needs to wrap nicely',
              servings: 4,
              prepTime: 10,
              cookTime: 20,
              ingredients: [
                ScrapedIngredient(quantity: 1.5, unit: 'cup', name: 'Flour'),
              ],
              steps: ['Mix everything'],
            ),
            imageUrl: '',
            partial: true,
            tags: ['breakfast'],
          ),
        );
        await pumpScreen(
          tester,
          location: '/recipes/new',
          locale: locale,
          brightness: brightness,
          size: const Size(360, 780),
          textScale: 2,
        );
        expect(tester.takeException(), isNull);

        final l10n = lookupAppLocalizations(locale);
        await tapVisible(tester, find.text(l10n.recipeCreateTabImportUrl));
        await tester.enterText(
          labeled(l10n.recipeCreateImportUrl),
          'https://example.com/r',
        );
        await tester.testTextInput.receiveAction(TextInputAction.go);
        await tester.pumpAndSettle();
        expect(find.text(l10n.recipeCreateImportRecipe), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tapVisible(tester, find.text(l10n.recipeCreateTabImportJson));
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('edit screen fits a phone in RTL at 2x text', (tester) async {
      when(
        () => repo.fetchRecipe('r1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => testRecipe(
          id: 'r1',
          ingredients: [testIngredient()],
          steps: const [
            RecipeStepOut(
              id: 's1',
              title: 'Mix',
              body: 'Mix the batter until smooth.',
              position: 0,
              durationMinutes: 5,
              imagePath: '',
            ),
          ],
        ),
      );
      await pumpScreen(
        tester,
        location: '/recipes/r1/edit',
        locale: const Locale('ar'),
        brightness: Brightness.dark,
        size: const Size(360, 780),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      // Ingredients and steps both reorder by drag.
      expect(find.byType(ReorderableListView), findsNWidgets(2));
    });
  });
}
