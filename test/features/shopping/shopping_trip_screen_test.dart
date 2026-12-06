import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/shopping/data/shopping_detail_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/data/shopping_trip_groups.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_trip_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
  });

  test(
    'groups items by selected store aisle and keeps unmapped items in Other',
    () async {
      final repo = _MockRepo();
      final store = StoreOut(
        id: 'store-1',
        name: 'Market',
        aisles: const [StoreAisle(id: 'aisle-1', name: 'Produce', position: 1)],
        aisleCategoryMap: const {
          'aisle-1': ['category-produce'],
        },
      );
      when(
        () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const ShoppingListOut(
          id: 'list-1',
          name: 'Trip',
          status: ShoppingListStatus.active,
        ),
      );
      when(
        () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          ShoppingItemOut(
            id: 'item-1',
            name: 'Apples',
            quantity: 2,
            unit: PantryUnit.piece.toJson(),
            checked: false,
            stores: [store],
            foodItem: const ShoppingFoodItemSummary(
              id: 'food-1',
              name: 'Apples',
              quantity: 2,
              unit: 'pieces',
              categoryId: 'category-produce',
            ),
          ),
          ShoppingItemOut(
            id: 'item-2',
            name: 'Soap',
            quantity: 1,
            unit: PantryUnit.piece.toJson(),
            checked: false,
            stores: [store],
          ),
        ],
      );

      final controller = ShoppingDetailController(
        listId: 'list-1',
        repository: repo,
        cancelToken: CancelToken(),
      );
      addTearDown(controller.dispose);

      await controller.load();
      controller.setTripStore(store);

      expect(controller.groups, hasLength(2));
      expect(controller.groups.first.aisleName, 'Produce');
      expect(controller.groups.first.items.single.name, 'Apples');
      expect(controller.groups.last.kind, TripGroupKind.other);
      expect(controller.groups.last.items.single.name, 'Soap');
    },
  );

  testWidgets('trip screen renders store picker when no storeId', (
    tester,
  ) async {
    final repo = _MockRepo();
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const ShoppingListOut(
        id: 'list-1',
        name: 'Trip',
        status: ShoppingListStatus.active,
      ),
    );
    when(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <ShoppingItemOut>[]);
    when(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <StoreOut>[]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          shoppingRepositoryProvider.overrideWithValue(repo),
          shoppingSSEProvider(
            'list-1',
          ).overrideWith((ref) => const Stream.empty()),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ShoppingTripScreen(listId: 'list-1', showAppBar: true),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(ShoppingTripScreen), findsOneWidget);
    expect(find.text('Choose a store'), findsOneWidget);
  });
}
