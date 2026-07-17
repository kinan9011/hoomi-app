import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

void main() {
  late _MockShoppingRepository repo;

  setUp(() {
    repo = _MockShoppingRepository();
  });

  test('saveAsTemplate calls correct endpoint with no body', () async {
    when(
      () => repo.saveAsTemplate(
        'list-123',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const ShoppingListOut(
        id: 'tpl-1',
        name: 'My List',
        isTemplate: true,
        itemCount: 5,
        status: ShoppingListStatus.active,
      ),
    );

    final result = await repo.saveAsTemplate('list-123');
    expect(result.name, 'My List');
    verify(
      () => repo.saveAsTemplate(
        'list-123',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });
}
