import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_detail_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

const _list = ShoppingListOut(
  id: 'list-1',
  name: 'List',
  status: ShoppingListStatus.active,
);

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
  });

  group('shoppingDetailControllerProvider SSE state', () {
    late _MockShoppingRepository repo;

    setUp(() {
      repo = _MockShoppingRepository();
      when(
        () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _list);
      when(
        () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <ShoppingItemOut>[]);
    });

    test(
      'isSseConnected flips to true when the service emits its post-handshake connectionCount sentinel',
      () async {
        // Simulates the service's post-handshake behavior (see
        // [ShoppingSSEService._doConnect]): a single
        // connectionCount(count: 1) event is pushed as soon as the SSE
        // handshake completes, so subscribers see AsyncData even when the
        // server has no mutations to push. This is the receipt the
        // controller uses to flip the connectivity flag.
        final sseController = StreamController<ShoppingSSEEvent>();
        addTearDown(sseController.close);

        final container = ProviderContainer(
          overrides: [
            shoppingRepositoryProvider.overrideWithValue(repo),
            shoppingSSEProvider('list-1').overrideWith(
              (ref) => sseController.stream,
            ),
          ],
        );
        addTearDown(container.dispose);

        // Subscribe to the controller provider so autoDispose does not tear
        // it down between event delivery and our state read.
        final controllerSub = container.listen<ShoppingDetailState>(
          shoppingDetailControllerProvider('list-1'),
          (prev, next) {},
        );
        addTearDown(controllerSub.close);

        sseController.add(
          ShoppingSSEEvent(
            type: ShoppingSSEEventType.connectionCount,
            count: 1,
          ),
        );

        for (var i = 0; i < 5; i++) {
          await Future<void>.delayed(Duration.zero);
        }

        final state = container.read(shoppingDetailControllerProvider('list-1'));
        expect(state.isSseConnected, isTrue);
      },
    );
  });
}
