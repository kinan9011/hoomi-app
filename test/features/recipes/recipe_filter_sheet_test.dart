import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_filter_sheet.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/screen_matrix.dart';

class _MockRecipesRepository extends Mock implements RecipesRepository {}

void main() {
  late _MockRecipesRepository repo;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repo = _MockRecipesRepository();
    when(
      () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => <FoodCategoryOut>[]);
    when(
      () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        TagOut(id: 'tag-uuid-2', name: 'Weeknight', recipeCount: 3),
        TagOut(id: 'tag-uuid-1', name: 'Breakfast', recipeCount: 1),
      ],
    );
  });

  Future<List<(RecipeQuery, String, String)>> pump(
    WidgetTester tester, {
    RecipeQuery query = const RecipeQuery(),
    String sort = 'name',
  }) async {
    final applied = <(RecipeQuery, String, String)>[];
    await pumpScreenAt(
      tester,
      height: 1000,
      // The sheet pops itself on apply, so host it in a real modal route.
      screenBuilder: () => Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => RecipeFilterSheet(
                currentQuery: query,
                currentReadiness: 'all',
                currentSort: sort,
                onApply: (q, readiness, s) async =>
                    applied.add((q, readiness, s)),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
      overrides: [recipesRepositoryProvider.overrideWithValue(repo)],
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return applied;
  }

  // The tag section sits below the fold of the sheet's lazy ListView.
  Future<void> scrollToTags(WidgetTester tester) async {
    await tester.scrollUntilVisible(
      find.text('Weeknight'),
      200,
      scrollable: find
          .descendant(
            of: find.byType(RecipeFilterSheet),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
  }

  testWidgets('selected tags are sent by name, not id', (tester) async {
    // Regression: the backend filters `tag` by tag name; ids never matched.
    final applied = await pump(tester);
    await scrollToTags(tester);

    await tester.tap(find.text('Weeknight'));
    await tester.pump();
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();

    expect(applied, hasLength(1));
    expect(applied.single.$1.tag, ['Weeknight']);
  });

  testWidgets('tags are listed alphabetically and preselected by name', (
    tester,
  ) async {
    await pump(tester, query: const RecipeQuery(tag: ['Weeknight']));
    await scrollToTags(tester);

    final chips = tester
        .widgetList<FilterChip>(find.byType(FilterChip))
        .toList();
    expect(chips.map((c) => (c.label as Text).data), [
      'Breakfast',
      'Weeknight',
    ]);
    expect(chips.map((c) => c.selected), [false, true]);
  });

  testWidgets('"Most Recent" is a server sort (sort=updated)', (tester) async {
    final applied = await pump(tester, sort: RecipeSort.recent);

    final recentChip = tester.widget<ChoiceChip>(
      find.widgetWithText(ChoiceChip, 'Most Recent'),
    );
    expect(recentChip.selected, isTrue);

    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();

    final (query, _, sort) = applied.single;
    expect(sort, RecipeSort.recent);
    expect(query.sort, RecipeQuery.sortUpdated);
  });

  testWidgets('an unknown sort falls back to name', (tester) async {
    final applied = await pump(tester, sort: 'cookTime');

    final nameChip = tester.widget<ChoiceChip>(
      find.widgetWithText(ChoiceChip, 'Name (A–Z)'),
    );
    expect(nameChip.selected, isTrue);

    await tester.ensureVisible(find.text('Best Stocked'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Best Stocked'));
    await tester.pump();
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();

    expect(applied.single.$3, RecipeSort.stocked);
    expect(applied.single.$1.sort, isNull);
  });

  testWidgets('reset clears tags, favorites and sort', (tester) async {
    final applied = await pump(
      tester,
      query: const RecipeQuery(tag: ['Breakfast'], favorites: true),
      sort: RecipeSort.stocked,
    );

    await tester.tap(find.text('Reset'));
    await tester.pump();
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();

    final (query, readiness, sort) = applied.single;
    expect(query.tag, isNull);
    expect(query.favorites, isNull);
    expect(readiness, 'all');
    expect(sort, RecipeSort.name);
  });
}
