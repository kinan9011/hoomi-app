import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/recipes/data/recipe_detail_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_gallery_manager.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/l10n/app_localizations_en.dart';
import 'package:mocktail/mocktail.dart';

class _MockRecipesRepository extends Mock implements RecipesRepository {}

RecipePhotoOut _photo({
  String id = 'p1',
  bool isCover = false,
  int position = 0,
}) => RecipePhotoOut(
  id: id,
  filePath: '/photos/$id.jpg',
  fileUrl: '/photos/$id.jpg',
  caption: null,
  position: position,
  isCover: isCover,
);

RecipeOut _stubRecipe({String id = 'r1', List<RecipePhotoOut>? photos}) =>
    RecipeOut(
      id: id,
      name: 'Test',
      description: '',
      servings: 0,
      prepTime: 0,
      cookTime: 0,
      instructions: '',
      imagePath: '',
      sourceType: 'manual',
      readiness: const RecipeReadiness(
        status: RecipeReadinessStatus.ready,
        coveragePercent: 0,
        missingCount: 0,
        requiredCount: 0,
        availableCount: 0,
        unlinkedCount: 0,
      ),
      totalStepTime: 0,
      ingredientCount: 0,
      isFavorite: false,
      photos: photos ?? const [],
    );

Widget _wrap(Widget child, _MockRecipesRepository repo) {
  return ProviderScope(
    overrides: [
      recipeDetailControllerProvider.overrideWith((ref, recipeId) {
        return RecipeDetailController(
          recipeId: recipeId,
          repository: repo,
          cancelToken: _NoopCancelToken(),
        );
      }),
    ],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

class _NoopCancelToken extends CancelToken {
  _NoopCancelToken();
}

void main() {
  late _MockRecipesRepository repo;

  setUp(() {
    repo = _MockRecipesRepository();
    when(
      () => repo.fetchRecipe(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _stubRecipe());
  });

  testWidgets('shows add button when photos list is empty', (tester) async {
    await tester.pumpWidget(
      _wrap(const RecipeGalleryManager(recipeId: 'r1', photos: []), repo),
    );
    await tester.pump();
    expect(find.byIcon(Icons.add_a_photo_outlined), findsOneWidget);
  });

  testWidgets('renders cover badge when photo is cover', (tester) async {
    final photos = [_photo(id: 'p1', isCover: true, position: 0)];
    await tester.pumpWidget(
      _wrap(RecipeGalleryManager(recipeId: 'r1', photos: photos), repo),
    );
    await tester.pump();
    expect(find.byIcon(Icons.star_rounded), findsOneWidget);
  });

  testWidgets('renders move arrows on multiple photos', (tester) async {
    final photos = [
      _photo(id: 'p1', position: 0),
      _photo(id: 'p2', position: 1),
    ];
    await tester.pumpWidget(
      _wrap(RecipeGalleryManager(recipeId: 'r1', photos: photos), repo),
    );
    await tester.pump();
    // First photo can only move later, the last only earlier. The icons
    // mirror automatically in RTL (matchTextDirection).
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });

  testWidgets('single photo has no move arrows', (tester) async {
    await tester.pumpWidget(
      _wrap(RecipeGalleryManager(recipeId: 'r1', photos: [_photo()]), repo),
    );
    await tester.pump();
    expect(find.byIcon(Icons.chevron_left), findsNothing);
    expect(find.byIcon(Icons.chevron_right), findsNothing);
  });

  testWidgets('move arrow reorders photos', (tester) async {
    when(
      () => repo.reorderPhotos(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});
    final photos = [
      _photo(id: 'p1', position: 0),
      _photo(id: 'p2', position: 1),
    ];
    await tester.pumpWidget(
      _wrap(RecipeGalleryManager(recipeId: 'r1', photos: photos), repo),
    );
    await tester.pump();

    await tester.tap(find.byIcon(Icons.chevron_right));
    // Network image placeholders animate forever; no pumpAndSettle.
    await tester.pump(const Duration(milliseconds: 100));

    verify(
      () => repo.reorderPhotos('r1', [
        'p2',
        'p1',
      ], cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  testWidgets('delete failure is reported, not swallowed', (tester) async {
    when(
      () => repo.deletePhoto(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('500'));
    final l10n = AppLocalizationsEn();
    await tester.pumpWidget(
      _wrap(RecipeGalleryManager(recipeId: 'r1', photos: [_photo()]), repo),
    );
    await tester.pump();

    Future<void> settleSheet() async {
      // Network image placeholders animate forever; no pumpAndSettle.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
    }

    await tester.tap(find.byTooltip(l10n.recipeGalleryPhotoActions));
    await settleSheet();
    await tester.tap(find.text(l10n.recipeGalleryDelete));
    await settleSheet();
    // Confirm in the delete sheet.
    await tester.tap(find.text(l10n.recipeGalleryDelete).last);
    await settleSheet();

    expect(find.text(l10n.recipeGalleryDeleteFailed), findsOneWidget);
  });
}
