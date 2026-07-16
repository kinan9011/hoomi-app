import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_stores_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const StoreUpdate(name: 'x'));
  });

  test('updateStore resets aisle caches for that store', () async {
    final repo = _MockRepo();
    final controller = ShoppingStoresController(
      repository: repo,
      cancelToken: CancelToken(),
    );

    final storesRef = [const StoreOut(id: 's1', name: 'Costco')];
    when(() => repo.fetchStores(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => storesRef);

    await controller.load();

    when(() => repo.updateStore(any(), any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((inv) async {
      final id = inv.positionalArguments.first as String;
      final updated = StoreOut(id: id, name: 'Costco-new');
      storesRef[0] = updated;
      return updated;
    });

    await controller.updateStore(
      's1',
      const StoreUpdate(name: 'Costco-new'),
    );

    expect(controller.state.stores.single.name, 'Costco-new');
    expect(controller.state.aislesCache.containsKey('s1'), isFalse);
  });
}
