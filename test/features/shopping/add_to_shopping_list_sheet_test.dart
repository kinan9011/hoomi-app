import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Lists extends ShoppingListsController {
  _Lists() : super(repository: _Shopping(), cancelToken: CancelToken()) {
    state = const ShoppingListsState(
      query: ShoppingListQuery(),
      items: [
        ShoppingListOut(
          id: 'list-1',
          name: 'Weekly shop',
          status: ShoppingListStatus.active,
        ),
        ShoppingListOut(
          id: 'list-2',
          name: 'Party',
          status: ShoppingListStatus.active,
        ),
      ],
      status: ShoppingListsStatus.loaded,
      isRefreshing: false,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _AddedItem extends Fake implements ShoppingItemOut {}

class _Shopping extends ShoppingRepository {
  _Shopping() : super(Dio());

  final added = <(String, ShoppingItemCreate)>[];

  @override
  Future<ShoppingItemOut> addItem(
    String listId,
    ShoppingItemCreate request, {
    CancelToken? cancelToken,
  }) async {
    added.add((listId, request));
    return _AddedItem();
  }
}

const _nestedKey = GlobalObjectKey<NavigatorState>('nested');

/// A shell-like nested navigator inside the app's root navigator; the button
/// opens the sheet from inside it.
Future<_Shopping> _pump(
  WidgetTester tester, {
  required bool useRootNavigator,
  required ValueChanged<bool?> onResult,
}) async {
  final shopping = _Shopping();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        shoppingRepositoryProvider.overrideWithValue(shopping),
        shoppingListsControllerProvider.overrideWith((ref) => _Lists()),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Navigator(
            key: _nestedKey,
            onGenerateRoute: (_) => MaterialPageRoute<void>(
              builder: (context) => Center(
                child: TextButton(
                  onPressed: () async => onResult(
                    await AddToShoppingListSheet.show(
                      context,
                      name: 'Milk',
                      unit: 'piece',
                      foodItemId: 'food-1',
                      useRootNavigator: useRootNavigator,
                    ),
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return shopping;
}

NavigatorState _sheetNavigator(WidgetTester tester) =>
    Navigator.of(tester.element(find.byType(AddToShoppingListSheet)));

void main() {
  testWidgets('useRootNavigator: the sheet attaches to the root navigator', (
    tester,
  ) async {
    bool? result;
    final shopping = await _pump(
      tester,
      useRootNavigator: true,
      onResult: (r) => result = r,
    );

    expect(find.byType(AddToShoppingListSheet), findsOneWidget);
    expect(find.text('Add to a shopping list'), findsOneWidget);
    expect(_sheetNavigator(tester), isNot(_nestedKey.currentState));
    expect(
      _sheetNavigator(tester),
      Navigator.of(tester.element(find.byType(Scaffold).first)),
    );

    // Glass chips pick the list; the sheet pops true once added.
    await tester.tap(find.widgetWithText(HChip, 'Party'));
    await tester.pump();
    await tester.tap(find.widgetWithText(HButton, 'Add to list'));
    await tester.pumpAndSettle();
    expect(shopping.added.single.$1, 'list-2');
    expect(shopping.added.single.$2.foodItemId, 'food-1');
    expect(result, isTrue);
    expect(find.byType(AddToShoppingListSheet), findsNothing);
  });

  testWidgets('without useRootNavigator it stays in the nested navigator', (
    tester,
  ) async {
    await _pump(tester, useRootNavigator: false, onResult: (_) {});

    expect(_sheetNavigator(tester), _nestedKey.currentState);
  });
}
