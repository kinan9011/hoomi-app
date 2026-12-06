import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_trip_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

const _store = StoreOut(
  id: 'store-1',
  name: 'Market',
  aisles: [StoreAisle(id: 'aisle-1', name: 'Produce', position: 1)],
  aisleCategoryMap: {
    'aisle-1': ['category-produce'],
  },
);

ShoppingItemOut _item(String id, String name, {bool checked = false}) =>
    ShoppingItemOut(
      id: id,
      name: name,
      quantity: 1,
      unit: PantryUnit.piece.toJson(),
      checked: checked,
      stores: const [_store],
    );

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
  });

  late _MockRepo repo;

  void stubItems(List<ShoppingItemOut> items) {
    when(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => items);
  }

  setUp(() {
    repo = _MockRepo();
    when(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const [_store]);
    when(
      () => repo.fetchStore('store-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _store);
    // Server counters are stale on purpose: the header must count items.
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const ShoppingListOut(
        id: 'list-1',
        name: 'Weekend',
        status: ShoppingListStatus.active,
        itemCount: 2,
      ),
    );
  });

  Future<void> pumpTrip(
    WidgetTester tester, {
    MatrixLocale locale = kMatrixLocaleEn,
    bool settle = true,
  }) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const ShoppingTripScreen(
        listId: 'list-1',
        storeId: 'store-1',
        showAppBar: true,
      ),
      overrides: [
        shoppingRepositoryProvider.overrideWithValue(repo),
        shoppingSSEProvider(
          'list-1',
        ).overrideWith((ref) => const Stream.empty()),
      ],
      locale: locale,
      settle: settle,
    );
  }

  testWidgets('synthetic aisle groups are localized', (tester) async {
    stubItems([_item('i1', 'Soap')]);
    await pumpTrip(tester, locale: const MatrixLocale(Locale('de'), 1));

    // SectionHeader renders its label as given (glass SecTitle).
    expect(find.text('Weitere Artikel'), findsOneWidget);
    expect(find.text('Other items'), findsNothing);
  });

  testWidgets('progress counts items, not the stale list counters', (
    tester,
  ) async {
    stubItems([_item('i1', 'Apples', checked: true), _item('i2', 'Soap')]);
    await pumpTrip(tester);

    expect(find.text('1 / 2 checked'), findsOneWidget);
    expect(find.text('Finish trip'), findsNothing);
  });

  testWidgets('different items can be checked while one is saving', (
    tester,
  ) async {
    stubItems([_item('i1', 'Apples'), _item('i2', 'Soap')]);
    final pending = <String, Completer<ShoppingItemOut>>{};
    when(
      () => repo.toggleItem(
        'list-1',
        any(),
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) {
      final id = invocation.positionalArguments[1] as String;
      return (pending[id] = Completer<ShoppingItemOut>()).future;
    });
    await pumpTrip(tester);

    await tester.tap(find.text('Apples'));
    await tester.pump();
    await tester.tap(find.text('Soap'));
    await tester.pump();

    expect(pending.keys, containsAll(<String>['i1', 'i2']));
    // Optimistic: both rows count as checked before the server answers.
    expect(find.text('2 / 2 checked'), findsOneWidget);

    stubItems([
      _item('i1', 'Apples', checked: true),
      _item('i2', 'Soap', checked: true),
    ]);
    pending['i1']!.complete(_item('i1', 'Apples', checked: true));
    pending['i2']!.complete(_item('i2', 'Soap', checked: true));
    await tester.pumpAndSettle();
    expect(find.text('Finish trip'), findsOneWidget);
  });
}
