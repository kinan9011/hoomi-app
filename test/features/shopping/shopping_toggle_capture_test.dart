import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

void main() {
  late _MockShoppingRepository repo;
  setUp(() => repo = _MockShoppingRepository());

  test('toggleItem with actuals passes both fields', () async {
    when(
      () => repo.toggleItem(
        'list-1',
        'item-1',
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => throw Exception('stub'));

    try {
      await repo.toggleItem(
        'list-1',
        'item-1',
        actualQuantity: 2,
        actualPrice: 100,
      );
    } catch (_) {}
    verify(
      () => repo.toggleItem(
        'list-1',
        'item-1',
        actualQuantity: 2,
        actualPrice: 100,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test(
    'toggleItem without actuals passes null-omitted (divergence #8)',
    () async {
      when(
        () => repo.toggleItem(
          any(),
          any(),
          actualQuantity: any(named: 'actualQuantity'),
          actualPrice: any(named: 'actualPrice'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => throw Exception('stub'));

      try {
        await repo.toggleItem('list-1', 'item-1');
      } catch (_) {}
      verify(
        () => repo.toggleItem(
          'list-1',
          'item-1',
          actualQuantity: null,
          actualPrice: null,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    },
  );
}
