import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/recipes/data/recipe_list_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/recipes_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/screen_matrix.dart';

RecipeOutSummary _recipe({required String id, required String name}) =>
    RecipeOutSummary(id: id, name: name);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  List<Override> buildOverrides() {
    final controller = RecipeListController(
      repository: RecipesRepository(Dio()),
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: RecipeListStatus.loaded,
      recipes: [
        _recipe(id: 'r1', name: 'Tomato Soup'),
        _recipe(id: 'r2', name: 'Grilled Cheese'),
      ],
    );

    return [recipeListControllerProvider.overrideWith((ref) => controller)];
  }

  testWidgets(
    'RecipesScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const RecipesScreen(showAppBar: true),
        overrides: buildOverrides(),
      );
    },
  );

  testWidgets(
    'RecipesScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const RecipesScreen(showAppBar: true),
        overrides: buildOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
