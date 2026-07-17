import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_scrape_preview.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRecipesRepository extends Mock implements RecipesRepository {}

RecipeScrapeResponse _scrape({
  bool partial = false,
  List<String>? tags,
  String name = 'Pancakes',
}) => RecipeScrapeResponse(
  recipe: ScrapedRecipeData(
    name: name,
    description: 'Light and fluffy',
    ingredients: const [],
    steps: const [],
  ),
  imageUrl: 'https://example.com/img.jpg',
  partial: partial,
  tags: tags,
);

void main() {
  late _MockRecipesRepository repo;
  setUpAll(() {
    registerFallbackValue(const RecipeQuery());
    repo = _MockRecipesRepository();
  });

  Widget wrap(Widget child) {
    return ProviderScope(
      overrides: [recipesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
  }

  testWidgets('partial=true shows warning banner', (tester) async {
    await tester.pumpWidget(
      wrap(RecipeScrapePreview(scrapeResult: _scrape(partial: true))),
    );
    await tester.pump();
    expect(find.textContaining('Partial extraction'), findsOneWidget);
    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
  });

  testWidgets('partial=false does not show warning banner', (tester) async {
    await tester.pumpWidget(
      wrap(RecipeScrapePreview(scrapeResult: _scrape(partial: false))),
    );
    await tester.pump();
    expect(find.textContaining('Partial extraction'), findsNothing);
  });

  testWidgets('tags=null renders no chips', (tester) async {
    await tester.pumpWidget(
      wrap(RecipeScrapePreview(scrapeResult: _scrape(tags: null))),
    );
    await tester.pump();
    expect(find.text('breakfast'), findsNothing);
  });

  testWidgets('tags=empty renders no chips', (tester) async {
    await tester.pumpWidget(
      wrap(RecipeScrapePreview(scrapeResult: _scrape(tags: const []))),
    );
    await tester.pump();
    expect(find.text('breakfast'), findsNothing);
  });

  testWidgets('tags non-empty renders chips', (tester) async {
    await tester.pumpWidget(
      wrap(
        RecipeScrapePreview(
          scrapeResult: _scrape(tags: const ['breakfast', 'quick']),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('breakfast'), findsOneWidget);
    expect(find.text('quick'), findsOneWidget);
  });
}
