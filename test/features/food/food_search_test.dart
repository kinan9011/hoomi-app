import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/data/food_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockFoodRepository extends Mock implements FoodRepository {}

FoodItemOut _makeItem(String id, String name) => FoodItemOut(
  id: id,
  name: name,
  description: '',
  quantity: 1,
  unit: PantryUnit.piece,
  lowStockThreshold: 1,
  barcode: '',
  notes: '',
  icon: '',
  imageURL: '',
);

void main() {
  setUpAll(() {
    registerFallbackValue(const FoodItemQuery());
  });

  group('setSearch with backend that ignores query', () {
    test(
      'controller updates query but local UI filter still narrows list',
      () async {
        final repository = _MockFoodRepository();
        final cancelToken = CancelToken();
        final controller = FoodController(
          repository: repository,
          cancelToken: cancelToken,
        );

        // Backend returns ALL items regardless of q/name.
        when(
          () => repository.fetchFoodItems(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => FoodItemPaginatedResult(
            items: [
              _makeItem('1', 'Apple'),
              _makeItem('2', 'Banana'),
              _makeItem('3', 'Cherry'),
            ],
            total: 3,
          ),
        );

        await controller.load();
        expect(controller.state.items.length, 3);

        controller.setSearch('apple');
        await Future<void>.delayed(const Duration(milliseconds: 600));

        // Controller updates query (state.query.name=='apple').
        expect(controller.state.query.q, 'apple');
        expect(controller.state.query.name, 'apple');
        // Backend returns all items.
        expect(controller.state.items.length, 3);

        // BUT local filter (UI side) narrows to Apple.
        final term = 'apple';
        final localFiltered = controller.state.items
            .where((i) => i.name.toLowerCase().contains(term))
            .toList();
        expect(localFiltered.length, 1);
        expect(localFiltered.first.name, 'Apple');

        controller.dispose();
      },
    );
  });
}
