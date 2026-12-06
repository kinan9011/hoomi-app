import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Sets the logical test view size and resets it after the test.
void setRecipeTestSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// The primary (filled) glass button, e.g. a modal's Save.
Finder primaryHButton() => find.byWidgetPredicate(
  (w) => w is HButton && w.kind == HButtonKind.primary,
);

/// Wraps [home] in the app theme, localizations and a [ProviderScope].
Widget recipeTestApp({
  required Widget home,
  Locale locale = const Locale('en'),
  Brightness brightness = Brightness.light,
  List<Override> overrides = const [],
}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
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
      home: home,
    ),
  );
}

/// A scaffold with a single "open" button that runs [onOpen].
class RecipeModalLauncher extends StatelessWidget {
  const RecipeModalLauncher({super.key, required this.onOpen});

  final Future<void> Function(BuildContext context) onOpen;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Builder(
          builder: (context) => TextButton(
            onPressed: () => onOpen(context),
            child: const Text('open'),
          ),
        ),
      ),
    );
  }
}

RecipeReadiness testReadiness() => const RecipeReadiness(
  status: RecipeReadinessStatus.ready,
  coveragePercent: 100,
  missingCount: 0,
  requiredCount: 0,
  availableCount: 0,
  unlinkedCount: 0,
);

RecipeIngredientOut testIngredient({
  String id = 'ing-1',
  String name = 'Milk',
  num quantity = 0.5,
  String unit = 'liters',
  bool optional = false,
}) => RecipeIngredientOut(
  id: id,
  name: name,
  quantity: quantity,
  unit: unit,
  optional: optional,
  availabilityStatus: 'unlinked',
  availableQuantity: 0,
  requiredQuantity: quantity,
  linkType: 'none',
);

RecipeOut testRecipe({
  String id = 'recipe-1',
  String name = 'Pancakes',
  String description = 'Fluffy',
  int servings = 4,
  int prepTime = 10,
  int cookTime = 15,
  String instructions = '<p>Mix and fry.</p>',
  String? notes,
  NutritionInfo? nutrition,
  List<RecipeIngredientOut> ingredients = const [],
  List<RecipeStepOut> steps = const [],
}) => RecipeOut(
  id: id,
  name: name,
  description: description,
  servings: servings,
  prepTime: prepTime,
  cookTime: cookTime,
  instructions: instructions,
  imagePath: '',
  sourceType: 'manual',
  notes: notes,
  nutrition: nutrition,
  ingredientCount: ingredients.length,
  ingredients: ingredients,
  steps: steps,
  readiness: testReadiness(),
  totalStepTime: 0,
  isFavorite: false,
);
