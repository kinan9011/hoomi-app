import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/active_shopping_list_widget.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/features/shopping/data/shopping_list_preview_provider.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

ShoppingListOut _list({
  String id = 'l1',
  String name = 'Costco',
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

ShoppingItemOut _item({
  required String id,
  required String name,
  bool checked = false,
}) => ShoppingItemOut(
  id: id,
  name: name,
  quantity: 1,
  unit: 'pieces',
  checked: checked,
);

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
  });

  testWidgets('shows progress from itemCount/checkedCount', (tester) async {
    final repo = _MockRepo();
    final controller = ShoppingListsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: [_list()],
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          shoppingListsControllerProvider.overrideWith((ref) => controller),
          shoppingListPreviewProvider('l1').overrideWith(
            (ref) async => [
              _item(id: 'i1', name: 'Milk', checked: true),
              _item(id: 'i2', name: 'Eggs'),
              _item(id: 'i3', name: 'Bread'),
            ],
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(body: ActiveShoppingListWidget()),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Costco'), findsOneWidget);
    expect(find.text('3 / 10 items'), findsOneWidget);
    expect(find.textContaining('30%'), findsOneWidget);
  });

  testWidgets('shows empty state when no lists', (tester) async {
    final repo = _MockRepo();
    final controller = ShoppingListsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.empty,
      items: const [],
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          shoppingListsControllerProvider.overrideWith((ref) => controller),
        ],
        child: const MaterialApp(
          home: Scaffold(body: ActiveShoppingListWidget()),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('No active shopping list'), findsOneWidget);
  });
}
