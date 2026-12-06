import '../../../core/api/migration_api_paths.dart';
import '../models/migration_models.dart';
import 'concurrency.dart';
import 'live_source.dart';
import 'mealie_source.dart' show RecipesData;
import 'migration_repository.dart';
import 'recipe_import.dart';
import 'source_error.dart';

/// Tandoor Recipes: recipes with ingredients, steps, keywords and photos
/// (`Authorization: Bearer tda_…`, an API token with read access).
class TandoorSource implements LiveSource {
  const TandoorSource();

  static const int _pageSize = 100;

  @override
  Future<Object> read(SourceCtx ctx) async {
    final headers = {'Authorization': bearerHeader(ctx.key)};
    final ids = <int>[];
    for (var page = 1; page <= 500; page++) {
      final reply = await sourceGet(
        ctx,
        MigrationApiPaths.tandoorRecipes,
        query: {'page': page, 'page_size': _pageSize},
        headers: headers,
      );
      if (reply is! Map || reply['results'] is! List) {
        throw const SourceException(SourceErrorKind.notRecognised);
      }
      for (final r in reply['results'] as List) {
        if (r is Map && r['id'] is num) ids.add((r['id'] as num).toInt());
      }
      if (reply['next'] == null) break;
    }
    final warnings = <String>[];
    var done = 0;
    ctx.progress?.call(0, ids.length);
    final drafts = await mapConcurrent(ids, 4, (id, _) async {
      try {
        final detail = await sourceGet(
          ctx,
          MigrationApiPaths.tandoorRecipe(id),
          headers: headers,
        );
        return detail is Map ? tandoorDraft(detail, ctx.base) : null;
      } on SourceException catch (e) {
        if (e.kind == SourceErrorKind.unauthorized ||
            e.kind == SourceErrorKind.unreachable) {
          rethrow;
        }
        warnings.add('#$id: could not be read');
        return null;
      } finally {
        ctx.progress?.call(++done, ids.length);
      }
    });
    return RecipesData([for (final d in drafts) ?d], warnings: warnings);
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

/// A Tandoor recipe (`GET /api/recipe/{id}/`) as a [RecipeDraft].
RecipeDraft tandoorDraft(Map<dynamic, dynamic> r, String base) {
  String s(Object? v) => '${v ?? ''}'.trim();
  List<Map<dynamic, dynamic>> maps(Object? v) => [
    if (v is List)
      for (final e in v)
        if (e is Map) e,
  ];

  final ingredients = <IngredientDraft>[];
  final steps = <String>[];
  for (final step in maps(r['steps'])) {
    final text = s(step['instruction']);
    final name = s(step['name']);
    if (text.isNotEmpty) steps.add(name.isEmpty ? text : '$name: $text');
    for (final i in maps(step['ingredients'])) {
      if (i['is_header'] == true) continue;
      final food = i['food'] is Map ? s((i['food'] as Map)['name']) : '';
      final note = s(i['note']);
      final text = food.isNotEmpty
          ? (note.isEmpty ? food : '$food, $note')
          : (note.isNotEmpty ? note : s(i['original_text']));
      if (text.isEmpty) continue;
      final unit = i['unit'] is Map ? s((i['unit'] as Map)['name']) : '';
      final amount = i['amount'];
      ingredients.add(
        IngredientDraft(
          name: text,
          quantity: i['no_amount'] != true && amount is num && amount > 0
              ? amount
              : 0,
          unit: unit,
        ),
      );
    }
  }

  final nutrition = r['nutrition'] is Map ? r['nutrition'] as Map : const {};
  final image = s(r['image']);
  return RecipeDraft(
    name: s(r['name']),
    description: s(r['description']),
    servings: firstInt(r['servings']) ?? 2,
    prepTime: parseDurationMinutes(r['working_time']),
    cookTime: parseDurationMinutes(r['waiting_time']),
    calories: firstInt(nutrition['calories']),
    ingredients: ingredients,
    steps: steps,
    tags: {
      for (final k in maps(r['keywords']))
        if (s(k['name']).isNotEmpty) s(k['name']),
    }.toList(),
    sourceName: 'Tandoor',
    sourceUrl: s(r['source_url']),
    imageUrl: image.isEmpty ? null : Uri.parse(base).resolve(image).toString(),
  );
}
