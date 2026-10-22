import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/migration/data/live_source.dart';
import 'package:hoomi_app/features/migration/data/mealie_source.dart';
import 'package:hoomi_app/features/migration/data/migration_repository.dart';
import 'package:hoomi_app/features/migration/data/recipe_import.dart';
import 'package:hoomi_app/features/migration/data/tandoor_source.dart';

class _FakeRepo extends MigrationRepository {
  _FakeRepo({this.have = const {}, this.failOn = ''}) : super(Dio());

  final Set<String> have;
  final String failOn;
  final bodies = <Map<String, Object?>>[];
  final photos = <String>[];

  @override
  Future<Set<String>> recipeNames({CancelToken? cancelToken}) async => {
    ...have,
  };

  @override
  Future<String> importRecipe(
    Map<String, Object?> body, {
    CancelToken? cancelToken,
  }) async {
    final name = (body['recipe'] as Map)['name'];
    if (name == failOn) throw StateError('boom');
    bodies.add(body);
    return 'id-$name';
  }

  @override
  Future<void> uploadRecipePhoto(
    String recipeId,
    Uint8List bytes,
    String name, {
    CancelToken? cancelToken,
  }) async => photos.add('$recipeId:$name');
}

void main() {
  group('recipeUnit', () {
    test('maps spellings from other apps to Hoomi units', () {
      expect(recipeUnit('Tablespoon'), 'tbsp');
      expect(recipeUnit('g'), 'grams');
      expect(recipeUnit('cups'), 'cup');
      expect(recipeUnit(''), 'pieces');
      expect(recipeUnit('pinch.'), 'pinch');
      expect(recipeUnit('kg'), 'kg');
      expect(recipeUnit('dl'), isNull);
    });

    test('an unknown unit stays readable in the ingredient name', () {
      final i = IngredientDraft(name: 'milk', quantity: 2, unit: 'dl');
      expect(i.name, 'dl milk');
      expect(i.unit, 'pieces');
      final g = IngredientDraft(name: 'flour', quantity: 200, unit: 'g');
      expect((g.name, g.unit), ('flour', 'grams'));
    });
  });

  test('parseDurationMinutes reads the common spellings', () {
    expect(parseDurationMinutes('PT1H30M'), 90);
    expect(parseDurationMinutes('1 hour 15 minutes'), 75);
    expect(parseDurationMinutes('45 min'), 45);
    expect(parseDurationMinutes('20'), 20);
    expect(parseDurationMinutes(30), 30);
    expect(parseDurationMinutes(''), isNull);
    expect(parseDurationMinutes('soon'), isNull);
  });

  group('mealieDraft', () {
    final recipe = {
      'id': 'r1',
      'name': 'Pancakes',
      'description': 'Fluffy',
      'image': 'abc',
      'recipeServings': 0,
      'recipeYield': '4 servings',
      'prepTimeSeconds': 600,
      'performTime': '20 Minutes',
      'orgURL': 'https://example.com/p',
      'tags': [
        {'name': 'breakfast'},
      ],
      'recipeCategory': [
        {'name': 'breakfast'},
        {'name': 'sweet'},
      ],
      'nutrition': {'calories': '350'},
      'notes': [
        {'title': 'Tip', 'text': 'Rest the batter'},
      ],
      'recipeIngredient': [
        {
          'quantity': 200,
          'unit': {'name': 'gram', 'abbreviation': 'g'},
          'food': {'name': 'flour'},
          'note': 'sifted',
        },
        {'quantity': 0, 'note': 'salt to taste'},
        {'quantity': 1, 'unit': null, 'food': null, 'note': '', 'display': ''},
      ],
      'recipeInstructions': [
        {'title': '', 'text': 'Mix'},
        {'title': 'Cook', 'text': 'Fry'},
        {'text': ' '},
      ],
    };

    test('maps fields, tags, times and photo URL', () {
      final d = mealieDraft(recipe, 'http://mealie.lan');
      expect(d.name, 'Pancakes');
      expect(d.servings, 4);
      expect(d.prepTime, 10);
      expect(d.cookTime, 20);
      expect(d.calories, 350);
      expect(d.sourceUrl, 'https://example.com/p');
      expect(d.tags, ['breakfast', 'sweet']);
      expect(d.notes, 'Tip: Rest the batter');
      expect(d.steps, ['Mix', 'Cook: Fry']);
      expect(
        d.imageUrl,
        'http://mealie.lan/api/media/recipes/r1/images/original.webp',
      );
      expect(d.ingredients.map((i) => i.name), [
        'flour, sifted',
        'salt to taste',
      ]);
      expect(d.ingredients.first.unit, 'grams');
      expect(d.ingredients.first.quantity, 200);
    });

    test('the import body carries steps twice: text and list', () {
      final b = mealieDraft(recipe, 'http://m').toBody();
      expect((b['recipe'] as Map)['instructions'], 'Mix\n\nCook: Fry');
      expect(b['steps'], ['Mix', 'Cook: Fry']);
      expect(b['sourceType'], 'json');
    });

    test('no image means no photo', () {
      final d = mealieDraft({
        'id': 'x',
        'name': 'A',
        'image': null,
      }, 'http://m');
      expect(d.imageUrl, isNull);
    });
  });

  group('tandoorDraft', () {
    final recipe = {
      'name': 'Soup',
      'servings': 3,
      'working_time': 15,
      'waiting_time': 40,
      'source_url': 'https://example.com/s',
      'image': '/media/recipes/soup.jpg',
      'keywords': [
        {'name': 'winter'},
      ],
      'nutrition': {'calories': 210},
      'steps': [
        {
          'name': 'Prep',
          'instruction': 'Chop',
          'ingredients': [
            {'is_header': true, 'note': 'Veg'},
            {
              'amount': 2,
              'food': {'name': 'carrot'},
              'unit': {'name': 'piece'},
              'note': '',
            },
            {
              'no_amount': true,
              'amount': 1,
              'food': {'name': 'salt'},
            },
          ],
        },
        {'name': '', 'instruction': 'Boil', 'ingredients': []},
      ],
    };

    test('flattens step ingredients and resolves the image', () {
      final d = tandoorDraft(recipe, 'http://tandoor.lan:8080');
      expect(d.servings, 3);
      expect((d.prepTime, d.cookTime, d.calories), (15, 40, 210));
      expect(d.steps, ['Prep: Chop', 'Boil']);
      expect(d.tags, ['winter']);
      expect(d.ingredients.map((i) => (i.name, i.quantity)), [
        ('carrot', 2),
        ('salt', 0),
      ]);
      expect(d.imageUrl, 'http://tandoor.lan:8080/media/recipes/soup.jpg');
    });
  });

  group('writeRecipes', () {
    SourceCtx ctx() => SourceCtx(
      dio: Dio(),
      base: 'http://x',
      key: 'k',
      cancel: CancelToken(),
    );

    test('skips known names, reports failures, keeps going', () async {
      final repo = _FakeRepo(have: {'old'}, failOn: 'Bad');
      final res = await writeRecipes(
        [
          const RecipeDraft(name: 'Old'),
          const RecipeDraft(name: 'Bad'),
          const RecipeDraft(name: 'Good'),
          const RecipeDraft(name: 'good '),
        ],
        repo,
        ctx(),
      );
      expect(repo.bodies.map((b) => (b['recipe'] as Map)['name']), ['Good']);
      expect(res.imported, 1);
      expect(res.skipped, 2);
      expect(res.errors.single, startsWith('Bad:'));
    });
  });
}
