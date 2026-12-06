import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/recipe_tags_screen.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/screen_matrix.dart';

class _MockRecipesRepository extends Mock implements RecipesRepository {}

TagOut _tag(String id, String name, {int count = 0}) =>
    TagOut(id: id, name: name, recipeCount: count);

void main() {
  late _MockRecipesRepository repo;

  setUpAll(() {
    registerFallbackValue(const TagCreate(name: 'x'));
    registerFallbackValue(const TagUpdate(name: 'x'));
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repo = _MockRecipesRepository();
  });

  Future<void> pump(WidgetTester tester, {double width = 390}) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const RecipeTagsScreen(showAppBar: true),
      overrides: [recipesRepositoryProvider.overrideWithValue(repo)],
      width: width,
    );
  }

  void stubTags(List<TagOut> tags) {
    when(
      () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => tags);
  }

  testWidgets('screen has a title and tags are listed alphabetically', (
    tester,
  ) async {
    stubTags([
      _tag('1', 'weeknight'),
      _tag('2', 'Breakfast'),
      _tag('3', 'dessert'),
    ]);

    await pump(tester);

    // Finder-only: the BigTitle replaced the AppBar title, HRow the ListTile.
    expect(find.text('Recipe Tags'), findsOneWidget);
    final names = tester
        .widgetList<HRow>(find.byType(HRow))
        .map((row) => (row.title as Text).data)
        .toList();
    expect(names, ['Breakfast', 'dessert', 'weeknight']);
  });

  testWidgets('failed create keeps the editor open with an error', (
    tester,
  ) async {
    // Regression: mutation failures were read from `status` instead of
    // `mutationStatus`, so a failed create reported success.
    stubTags([_tag('1', 'Breakfast')]);
    when(
      () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('server down'));

    await pump(tester);
    await tester.tap(find.text('Add tag').first);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'Dinner');
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(find.text('Could not create the tag. Try again.'), findsOneWidget);
    expect(find.text('“Dinner” created.'), findsNothing);
    expect(find.byType(TextFormField), findsOneWidget);
  });

  testWidgets('duplicate tag names are rejected before hitting the server', (
    tester,
  ) async {
    stubTags([_tag('1', 'Breakfast')]);

    await pump(tester);
    await tester.tap(find.text('Add tag').first);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), ' breakfast ');
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(find.text('A tag with this name already exists.'), findsOneWidget);
    verifyNever(
      () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('a server 409 (tag_name_taken) shows the duplicate message', (
    tester,
  ) async {
    stubTags([_tag('1', 'Breakfast')]);
    when(
      () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(
      const ConflictException(message: 'taken', code: 'tag_name_taken'),
    );

    await pump(tester);
    await tester.tap(find.text('Add tag').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Dinner');
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(find.text('A tag with this name already exists.'), findsOneWidget);
    expect(find.text('Could not create the tag. Try again.'), findsNothing);
  });

  testWidgets('successful create closes the editor and confirms', (
    tester,
  ) async {
    var tags = [_tag('1', 'Breakfast')];
    when(
      () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => tags);
    when(
      () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {
      tags = [...tags, _tag('2', 'Dinner')];
      return tags.last;
    });

    await pump(tester);
    await tester.tap(find.text('Add tag').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Dinner');
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(find.byType(TextFormField), findsNothing);
    expect(find.text('“Dinner” created.'), findsOneWidget);
    expect(find.text('Dinner'), findsOneWidget);
  });

  testWidgets('delete asks for confirmation and reports failure', (
    tester,
  ) async {
    stubTags([_tag('1', 'Breakfast', count: 2)]);
    when(
      () => repo.deleteTag(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('nope'));

    await pump(tester);
    await tester.tap(find.byTooltip('More actions for Breakfast'));
    await tester.pumpAndSettle();
    expect(find.text('Show recipes'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Delete “Breakfast”?'), findsOneWidget);
    verifyNever(
      () => repo.deleteTag(any(), cancelToken: any(named: 'cancelToken')),
    );

    await tester.tap(find.text('Delete tag'));
    await tester.pumpAndSettle();

    verify(
      () => repo.deleteTag('1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.text('Could not delete the tag. Try again.'), findsOneWidget);
  });

  testWidgets('empty state at wide widths offers an Add tag action', (
    tester,
  ) async {
    stubTags(const []);

    await pump(tester, width: 1024);

    expect(find.text('No recipe tags'), findsOneWidget);
    // One in the overview pane, one in the empty state.
    expect(find.text('Add tag'), findsNWidgets(2));
  });

  testWidgets('closing the tag editor disposes its dismissible notifier', (
    tester,
  ) async {
    stubTags([_tag('1', 'Breakfast')]);
    await pump(tester);
    await tester.tap(find.text('Add tag').first);
    await tester.pumpAndSettle();

    // The sheet header listens to the editor's `dismissible` notifier.
    final dismissible =
        tester
                .widget<ValueListenableBuilder<bool>>(
                  find
                      .descendant(
                        of: find.byType(BottomSheet),
                        matching: find.byType(ValueListenableBuilder<bool>),
                      )
                      .first,
                )
                .valueListenable
            as ChangeNotifier;
    ChangeNotifier.debugAssertNotDisposed(dismissible);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(find.byType(TextFormField), findsNothing);
    expect(tester.takeException(), isNull);
    expect(
      () => ChangeNotifier.debugAssertNotDisposed(dismissible),
      throwsFlutterError,
    );
  });
}
