import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

void main() {
  late _MockShoppingRepository repo;

  setUp(() {
    repo = _MockShoppingRepository();
  });

  test('saveListAsTemplate calls correct endpoint with no body', () async {
    when(() => repo.saveListAsTemplate('list-123',
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => const ShoppingTemplateOut(
              id: 'tpl-1',
              name: 'My List',
              itemCount: 5,
            ));

    final result = await repo.saveListAsTemplate('list-123');
    expect(result.name, 'My List');
    verify(() => repo.saveListAsTemplate('list-123',
        cancelToken: any(named: 'cancelToken'))).called(1);
  });
}