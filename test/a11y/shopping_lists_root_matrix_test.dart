import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_lists_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/screen_matrix.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

ShoppingListOut _list({
  required String id,
  required String name,
  int itemCount = 10,
  int checkedCount = 3,
  ShoppingListStatus status = ShoppingListStatus.active,
  bool isTemplate = false,
}) => ShoppingListOut(
  id: id,
  name: name,
  status: status,
  isTemplate: isTemplate,
  itemCount: itemCount,
  checkedCount: checkedCount,
  budget: 0,
  estimatedTotal: 0,
  actualTotal: 0,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
  });

  List<Override> buildOverrides() {
    final repo = _MockRepo();
    final controller = ShoppingListsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: [
        _list(id: 'l1', name: 'Costco Run'),
        _list(
          id: 'l2',
          name: 'Weekly Groceries',
          itemCount: 20,
          checkedCount: 20,
          status: ShoppingListStatus.completed,
        ),
      ],
    );

    return [
      shoppingListsControllerProvider.overrideWith((ref) => controller),
      // Home extras stay off the network: no frequent buys, food off.
      frequencyProvider.overrideWith(
        (ref, limit) async => const FrequencyResult(),
      ),
      usableModulesProvider.overrideWithValue(const <String>{}),
    ];
  }

  testWidgets(
    'ShoppingListsScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const ShoppingListsScreen(showAppBar: true),
        overrides: buildOverrides(),
      );
    },
  );

  testWidgets(
    'ShoppingListsScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const ShoppingListsScreen(showAppBar: true),
        overrides: buildOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
