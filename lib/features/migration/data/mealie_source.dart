import '../../../core/api/migration_api_paths.dart';
import '../models/migration_models.dart';
import 'concurrency.dart';
import 'live_source.dart';
import 'migration_repository.dart';
import 'recipe_import.dart';
import 'source_error.dart';

/// Recipes read from a Mealie server.
class RecipesData {
  const RecipesData(this.recipes, {this.warnings = const []});

  final List<RecipeDraft> recipes;

  /// Recipes whose detail could not be read.
  final List<String> warnings;
}

/// Mealie: recipes with ingredients, steps, tags and photos
/// (`Authorization: Bearer`, an API token from the user profile).
class MealieSource implements LiveSource {
  const MealieSource();

  static const int _pageSize = 50;

  @override
  Future<Object> read(SourceCtx ctx) async {
    final headers = {'Authorization': bearerHeader(ctx.key)};
    final slugs = <String>[];
    var pages = 1;
    for (var page = 1; page <= pages && page <= 500; page++) {
      final reply = await sourceGet(
        ctx,
        MigrationApiPaths.mealieRecipes,
        query: {'page': page, 'perPage': _pageSize},
        headers: headers,
      );
      if (reply is! Map || reply['items'] is! List) {
        throw const SourceException(SourceErrorKind.notRecognised);
      }
      for (final r in reply['items'] as List) {
        if (r is Map && '${r['slug'] ?? ''}'.isNotEmpty) {
          slugs.add('${r['slug']}');
        }
      }
      final total = reply['total_pages'];
      if (total is num && total > pages) pages = total.toInt();
    }
    final warnings = <String>[];
    var done = 0;
    ctx.progress?.call(0, slugs.length);
    final drafts = await mapConcurrent(slugs, 4, (slug, _) async {
      try {
        final detail = await sourceGet(
          ctx,
          MigrationApiPaths.mealieRecipe(slug),
          headers: headers,
        );
        return detail is Map ? mealieDraft(detail, ctx.base) : null;
      } on SourceException catch (e) {
        if (e.kind == SourceErrorKind.unauthorized ||
            e.kind == SourceErrorKind.unreachable) {
          rethrow;
        }
        warnings.add(slug);
        return null;
      } finally {
        ctx.progress?.call(++done, slugs.length);
      }
    });
    return RecipesData(
      [for (final d in drafts) ?d],
      warnings: [for (final w in warnings) '$w: could not be read'],
    );
  }

  @override
  Map<LiveKind, int> counts(Object data) => {
    LiveKind.recipes: (data as RecipesData).recipes.length,
  };

  @override
  Future<ImportSummary> write(
    Object data,
    MigrationRepository repo,
    SourceCtx ctx,
  ) async {
    final d = data as RecipesData;
    final res = await writeRecipes(
      d.recipes,
      repo,
      ctx,
      imageHeaders: {'Authorization': bearerHeader(ctx.key)},
    );
    return res.copyWith(errors: [...d.warnings, ...res.errors]);
  }
}

/// A Mealie recipe (`GET /api/recipes/{slug}`) as a [RecipeDraft].
RecipeDraft mealieDraft(Map<dynamic, dynamic> r, String base) {
  String s(Object? v) => '${v ?? ''}'.trim();
  List<Map<dynamic, dynamic>> maps(Object? v) => [
    if (v is List)
      for (final e in v)
        if (e is Map) e,
  ];

  final ingredients = <IngredientDraft>[];
  for (final i in maps(r['recipeIngredient'])) {
    final food = i['food'] is Map ? s((i['food'] as Map)['name']) : '';
    final note = s(i['note']);
    final text = food.isNotEmpty
        ? (note.isEmpty ? food : '$food, $note')
        : (note.isNotEmpty ? note : s(i['display'] ?? i['originalText']));
    if (text.isEmpty) continue;
    final unit = i['unit'] is Map ? i['unit'] as Map : const {};
    final q = i['quantity'];
    ingredients.add(
      IngredientDraft(
        name: text,
        quantity: q is num && q > 0 ? q : 0,
        unit: s(unit['abbreviation']).isNotEmpty
            ? s(unit['abbreviation'])
            : s(unit['name']),
      ),
    );
  }

  final steps = [
    for (final i in maps(r['recipeInstructions']))
      if (s(i['text']).isNotEmpty)
        s(i['title']).isEmpty
            ? s(i['text'])
            : '${s(i['title'])}: ${s(i['text'])}',
  ];

  int? minutes(String seconds, String text) {
    final sec = r[seconds];
    if (sec is num && sec > 0) return (sec / 60).round();
    return parseDurationMinutes(r[text]);
  }

  final servings =
      r['recipeServings'] is num && (r['recipeServings'] as num) > 0
      ? (r['recipeServings'] as num).round()
      : firstInt(r['recipeYield']) ?? 2;
  final id = s(r['id']);
  final nutrition = r['nutrition'] is Map ? r['nutrition'] as Map : const {};
  final id0 = s(r['image']);

  return RecipeDraft(
    name: s(r['name']),
    description: s(r['description']),
    servings: servings,
    prepTime: minutes('prepTimeSeconds', 'prepTime'),
    cookTime:
        minutes('performTimeSeconds', 'performTime') ??
        parseDurationMinutes(r['cookTime']),
    calories: firstInt(nutrition['calories']),
    notes: [
      for (final n in maps(r['notes']))
        if (s(n['text']).isNotEmpty)
          s(n['title']).isEmpty
              ? s(n['text'])
              : '${s(n['title'])}: ${s(n['text'])}',
    ].join('\n\n'),
    ingredients: ingredients,
    steps: steps,
    tags: {
      for (final t in [...maps(r['tags']), ...maps(r['recipeCategory'])])
        if (s(t['name']).isNotEmpty) s(t['name']),
    }.toList(),
    sourceName: 'Mealie',
    sourceUrl: s(r['orgURL']),
    imageUrl: id.isNotEmpty && id0.isNotEmpty
        ? '$base${MigrationApiPaths.mealieImage(id)}'
        : null,
  );
}
