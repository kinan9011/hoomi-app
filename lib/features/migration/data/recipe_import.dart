import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../models/migration_models.dart';
import 'concurrency.dart';
import 'live_source.dart';
import 'migration_errors.dart';
import 'migration_repository.dart';
import 'source_error.dart';

/// One recipe read from Mealie or Tandoor, ready for `POST /recipes/import`.
class RecipeDraft {
  const RecipeDraft({
    required this.name,
    this.description = '',
    this.servings = 2,
    this.prepTime,
    this.cookTime,
    this.calories,
    this.notes = '',
    this.ingredients = const [],
    this.steps = const [],
    this.tags = const [],
    this.sourceName = '',
    this.sourceUrl = '',
    this.imageUrl,
  });

  final String name;
  final String description;
  final int servings;
  final int? prepTime;
  final int? cookTime;
  final int? calories;
  final String notes;
  final List<IngredientDraft> ingredients;
  final List<String> steps;
  final List<String> tags;
  final String sourceName;
  final String sourceUrl;

  /// Absolute URL on the source server; the phone downloads it.
  final String? imageUrl;

  Map<String, Object?> toBody() => {
    'sourceType': 'json',
    'sourceName': sourceName,
    'sourceUrl': sourceUrl,
    'recipe': {
      'name': name,
      'description': description,
      'servings': servings < 1 ? 2 : servings,
      'prepTime': ?prepTime,
      'cookTime': ?cookTime,
      'instructions': steps.join('\n\n'),
      'notes': notes,
      'calories': ?calories,
    },
    'ingredients': [for (final i in ingredients) i.toJson()],
    'steps': steps,
    'tags': tags,
  };
}

class IngredientDraft {
  IngredientDraft({
    required String name,
    required this.quantity,
    String unit = '',
    this.optional = false,
  }) {
    final mapped = recipeUnit(unit);
    // A unit Hoomi has no name for ("dl") stays readable in the name.
    this.name = mapped == null && unit.trim().isNotEmpty
        ? '${unit.trim()} $name'.trim()
        : name.trim();
    this.unit = mapped ?? 'pieces';
  }

  late final String name;
  late final String unit;
  final num quantity;
  final bool optional;

  Map<String, Object?> toJson() => {
    'name': name,
    'quantity': quantity,
    'unit': unit,
    'optional': optional,
  };
}

const _unitAliases = <String, String>{
  'g': 'grams',
  'gr': 'grams',
  'gram': 'grams',
  'grams': 'grams',
  'gramm': 'grams',
  'kg': 'kg',
  'kilogram': 'kg',
  'kilograms': 'kg',
  'mg': 'mg',
  'oz': 'oz',
  'ounce': 'oz',
  'ounces': 'oz',
  'lb': 'lbs',
  'lbs': 'lbs',
  'pound': 'lbs',
  'pounds': 'lbs',
  'l': 'liters',
  'liter': 'liters',
  'liters': 'liters',
  'litre': 'liters',
  'litres': 'liters',
  'ml': 'ml',
  'milliliter': 'ml',
  'milliliters': 'ml',
  'millilitre': 'ml',
  'millilitres': 'ml',
  'cup': 'cup',
  'cups': 'cup',
  'tbsp': 'tbsp',
  'tablespoon': 'tbsp',
  'tablespoons': 'tbsp',
  'el': 'tbsp',
  'tsp': 'tsp',
  'teaspoon': 'tsp',
  'teaspoons': 'tsp',
  'tl': 'tsp',
  'fl oz': 'fl_oz',
  'fluid ounce': 'fl_oz',
  'pinch': 'pinch',
  'dash': 'dash',
  'clove': 'clove',
  'cloves': 'clove',
  'slice': 'slice',
  'slices': 'slice',
  'can': 'can',
  'cans': 'can',
  'package': 'package',
  'packages': 'package',
  'pack': 'package',
  'bunch': 'bunch',
  'stick': 'stick',
  'sticks': 'stick',
  'handful': 'handful',
  'piece': 'pieces',
  'pieces': 'pieces',
  'pc': 'pieces',
  'pcs': 'pieces',
};

/// Hoomi's wire unit for a spelling from another app, or null when Hoomi has
/// no such unit (an empty unit is "pieces").
String? recipeUnit(String raw) {
  final v = raw.trim().toLowerCase().replaceAll(RegExp(r'\.$'), '');
  if (v.isEmpty) return 'pieces';
  final alias = _unitAliases[v];
  if (alias != null) return alias;
  final unit = PantryUnit.fromJson(v);
  return unit == PantryUnit.piece && v != 'piece' && v != 'pieces'
      ? null
      : unit.toJson();
}

/// Minutes in "PT1H30M", "1 hour 30 minutes", "45 min" or plain "45".
int? parseDurationMinutes(Object? raw) {
  if (raw is num) return raw.round();
  final s = '${raw ?? ''}'.trim().toLowerCase();
  if (s.isEmpty) return null;
  final plain = int.tryParse(s);
  if (plain != null) return plain;
  final h = RegExp(r'(\d+)\s*(?:h|hour)').firstMatch(s);
  final m = RegExp(r'(\d+)\s*(?:m|min)').firstMatch(s);
  if (h == null && m == null) return null;
  return int.parse(h?.group(1) ?? '0') * 60 + int.parse(m?.group(1) ?? '0');
}

/// First whole number in [raw] ("4 servings"), else null.
int? firstInt(Object? raw) {
  if (raw is num) return raw.round();
  final m = RegExp(r'\d+').firstMatch('${raw ?? ''}');
  return m == null ? null : int.parse(m.group(0)!);
}

/// Writes recipes into Hoomi, skipping names it already has, with at most 4
/// uploads at a time. A recipe that fails is reported; the rest go on.
/// [imageHeaders] go to the source server when its photos are downloaded.
Future<ImportSummary> writeRecipes(
  List<RecipeDraft> drafts,
  MigrationRepository repo,
  SourceCtx ctx, {
  Map<String, String> imageHeaders = const {},
}) async {
  final have = await repo.recipeNames(cancelToken: ctx.cancel);
  final fresh = <RecipeDraft>[];
  for (final d in drafts) {
    if (have.add(d.name.trim().toLowerCase())) fresh.add(d);
  }
  var imported = 0;
  final errors = <String>[];
  var done = 0;
  ctx.progress?.call(0, fresh.length);
  await mapConcurrent(fresh, 4, (d, _) async {
    try {
      final id = await repo.importRecipe(d.toBody(), cancelToken: ctx.cancel);
      imported++;
      final url = d.imageUrl;
      if (url != null) {
        try {
          final bytes = await _download(ctx, url, imageHeaders);
          await repo.uploadRecipePhoto(
            id,
            bytes,
            _fileName(url),
            cancelToken: ctx.cancel,
          );
        } on DioException catch (e) {
          if (e.type == DioExceptionType.cancel) rethrow;
          errors.add('${d.name}: photo not copied');
        } catch (_) {
          errors.add('${d.name}: photo not copied');
        }
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) rethrow;
      errors.add(
        '${d.name}: ${classifyMigrationError(e).detail ?? e.type.name}',
      );
    } on SourceException {
      rethrow;
    } catch (e) {
      errors.add('${d.name}: ${classifyMigrationError(e).detail ?? e}');
    }
    ctx.progress?.call(++done, fresh.length);
  });
  return ImportSummary(
    imported: imported,
    skipped: drafts.length - fresh.length,
    errors: errors,
  );
}

Future<Uint8List> _download(
  SourceCtx ctx,
  String url,
  Map<String, String> headers,
) async {
  final res = await ctx.dio.get<List<int>>(
    url,
    options: Options(responseType: ResponseType.bytes, headers: headers),
    cancelToken: ctx.cancel,
  );
  return Uint8List.fromList(res.data ?? const []);
}

String _fileName(String url) {
  final last = Uri.tryParse(
    url,
  )?.pathSegments.lastWhere((s) => s.isNotEmpty, orElse: () => '');
  return last == null || !last.contains('.') ? 'photo.jpg' : last;
}
