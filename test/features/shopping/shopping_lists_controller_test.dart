import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

ShoppingListOut _list({
  String id = 'l1',
  String name = 'List',
  bool isTemplate = false,
  ShoppingListStatus status = ShoppingListStatus.active,
  int budget = 0,
}) => ShoppingListOut(
  id: id,
  name: name,
  status: status,
  isTemplate: isTemplate,
  budget: budget,
  estimatedTotal: 0,
  actualTotal: 0,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
    registerFallbackValue(const ShoppingListCreate(name: 'x'));
  });

  group('ShoppingListsState', () {
    test('initial status is initial', () {
      const state = ShoppingListsState.initial();
      expect(state.status, ShoppingListsStatus.initial);
    });

    test('initial isRefreshing is false', () {
      const state = ShoppingListsState.initial();
      expect(state.isRefreshing, isFalse);
    });

    test('initial items is empty', () {
      const state = ShoppingListsState.initial();
      expect(state.items, isEmpty);
    });

    test('initial search is null', () {
      const state = ShoppingListsState.initial();
      expect(state.search, isNull);
    });

    test('createStatus starts idle', () {
      const state = ShoppingListsState.initial();
      expect(state.createStatus, ShoppingMutationStatus.idle);
    });

    test('completeStatus starts idle (separate from delete)', () {
      const state = ShoppingListsState.initial();
      expect(state.completeStatus, ShoppingMutationStatus.idle);
      expect(state.completeError, isNull);
    });

    test('archiveStatus starts idle', () {
      const state = ShoppingListsState.initial();
      expect(state.archiveStatus, ShoppingMutationStatus.idle);
      expect(state.archiveError, isNull);
    });

    test('deleteStatus starts idle', () {
      const state = ShoppingListsState.initial();
      expect(state.deleteStatus, ShoppingMutationStatus.idle);
      expect(state.deleteError, isNull);
    });
  });

  group('ShoppingListsController', () {
    late _MockShoppingRepository repository;
    late CancelToken cancelToken;
    late ShoppingListsController controller;

    setUp(() {
      cancelToken = CancelToken();
      repository = _MockShoppingRepository();
      controller = ShoppingListsController(
        repository: repository,
        cancelToken: cancelToken,
      );
    });

    tearDown(() => controller.dispose());

    test('initial state is initial', () {
      expect(controller.state.status, ShoppingListsStatus.initial);
    });

    test('isRefreshing starts false', () {
      expect(controller.state.isRefreshing, isFalse);
    });

    test('load sets empty state when no items', () async {
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <ShoppingListOut>[]);
      await controller.load();
      expect(controller.state.status, ShoppingListsStatus.empty);
    });

    test('load sets failure state on error', () async {
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('network error'));
      await controller.load();
      expect(controller.state.status, ShoppingListsStatus.failure);
    });

    test('applySearch stores search term and reloads', () async {
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [_list(id: 'a'), _list(id: 'b')]);
      await controller.load();

      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [_list(id: 'b')]);

      await controller.applySearch(search: 'b');
      expect(controller.state.search, 'b');
      expect(controller.state.items.single.id, 'b');
    });

    test('applySearch pushes isTemplate to query', () async {
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <ShoppingListOut>[]);

      await controller.applySearch(isTemplate: true);
      expect(controller.state.query.isTemplate, isTrue);
    });

    test('completeList flips completeStatus, not deleteStatus', () async {
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <ShoppingListOut>[]);
      when(
        () => repository.completeList(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _list(id: 'l1', status: ShoppingListStatus.completed),
      );

      await controller.completeList('l1');

      expect(controller.state.completeStatus, ShoppingMutationStatus.success);
      expect(controller.state.deleteStatus, ShoppingMutationStatus.idle);
      verify(
        () => repository.completeList(
          'l1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('completeList failure stores completeError', () async {
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <ShoppingListOut>[]);
      when(
        () => repository.completeList(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));

      await controller.completeList('l1');

      expect(controller.state.completeStatus, ShoppingMutationStatus.failure);
      expect(controller.state.completeError, isNotNull);
    });

    test('archive moves the list to archived at once and keeps the '
        'server copy', () async {
      final completer = Completer<ShoppingListOut>();
      when(
        () => repository.archiveList(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => completer.future);
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.loaded,
        items: [_list(id: 'l1')],
      );

      final pending = controller.archive('l1');
      expect(controller.state.items.single.status, ShoppingListStatus.archived);

      completer.complete(
        _list(id: 'l1', status: ShoppingListStatus.archived),
      );
      expect(await pending, isTrue);
      expect(controller.state.archiveStatus, ShoppingMutationStatus.success);
      verifyNever(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('archive failure restores the previous status', () async {
      when(
        () => repository.archiveList(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.loaded,
        items: [_list(id: 'l1')],
      );

      expect(await controller.archive('l1'), isFalse);
      expect(controller.state.items.single.status, ShoppingListStatus.active);
      expect(controller.state.archiveStatus, ShoppingMutationStatus.failure);
    });

    test('unarchive applies the status the server restored', () async {
      when(
        () => repository.unarchiveList(
          'l1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _list(id: 'l1', status: ShoppingListStatus.completed),
      );
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.loaded,
        items: [_list(id: 'l1', status: ShoppingListStatus.archived)],
      );

      expect(await controller.unarchive('l1'), isTrue);
      expect(
        controller.state.items.single.status,
        ShoppingListStatus.completed,
      );
    });

    test('saveAsTemplate flips archiveStatus', () async {
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <ShoppingListOut>[]);
      when(
        () => repository.saveAsTemplate(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _list(id: 'l1', isTemplate: true));

      await controller.saveAsTemplate('l1');

      expect(controller.state.archiveStatus, ShoppingMutationStatus.success);
      verify(
        () => repository.saveAsTemplate(
          'l1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test(
      'createFromTemplate flips createStatus and calls repository',
      () async {
        when(
          () => repository.fetchLists(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const <ShoppingListOut>[]);
        when(
          () => repository.createFromTemplate(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _list(id: 'l1'));

        await controller.createFromTemplate('t1');

        expect(controller.state.createStatus, ShoppingMutationStatus.success);
        verify(
          () => repository.createFromTemplate(
            't1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'deleteList removes the list at once and restores it on failure',
      () async {
        when(
          () => repository.fetchLists(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [_list(id: 'a'), _list(id: 'b')]);
        await controller.load();

        final gate = Completer<void>();
        when(
          () => repository.deleteList(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {
          await gate.future;
          throw Exception('boom');
        });

        final pending = controller.deleteList('a');
        expect(controller.state.items.map((l) => l.id), ['b']);

        gate.complete();
        await pending;
        expect(controller.state.items.map((l) => l.id), ['a', 'b']);
        expect(controller.state.deleteStatus, ShoppingMutationStatus.failure);
      },
    );

    test('a response landing after dispose does not throw', () async {
      final gate = Completer<List<ShoppingListOut>>();
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => gate.future);
      final local = ShoppingListsController(
        repository: repository,
        cancelToken: CancelToken(),
      );

      final pending = local.load();
      local.dispose();
      gate.complete([_list()]);

      await expectLater(pending, completes);
    });

    test('a mutation finishing after dispose does not throw', () async {
      final gate = Completer<ShoppingListOut>();
      when(
        () => repository.completeList(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => gate.future);
      final local = ShoppingListsController(
        repository: repository,
        cancelToken: CancelToken(),
      );

      final pending = local.completeList('l1');
      local.dispose();
      gate.complete(_list(status: ShoppingListStatus.completed));

      await expectLater(pending, completes);
    });
  });

  group('shoppingListsControllerProvider', () {
    late _MockShoppingRepository repository;
    late StreamController<WsEvent> ws;
    late ProviderContainer container;

    setUp(() {
      repository = _MockShoppingRepository();
      ws = StreamController<WsEvent>.broadcast();
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [_list()]);
      container = ProviderContainer(
        overrides: [
          shoppingRepositoryProvider.overrideWithValue(repository),
          wsEventStreamProvider.overrideWith((ref) => ws.stream),
        ],
      );
    });

    tearDown(() async {
      container.dispose();
      await ws.close();
    });

    test(
      'a remote shopping change refreshes in place, keeping the filter',
      () async {
        container.listen(shoppingListsControllerProvider, (_, _) {});
        final controller = container.read(
          shoppingListsControllerProvider.notifier,
        );
        await controller.applySearch(isTemplate: true);

        ws.add(const WsEvent.shoppingMutated());
        await Future<void>.delayed(Duration.zero);
        await Future<void>.delayed(Duration.zero);

        expect(
          container.read(shoppingListsControllerProvider.notifier),
          same(controller),
        );
        expect(
          container.read(shoppingListsControllerProvider).query.isTemplate,
          isTrue,
        );
      },
    );

    test('switching collection rebuilds the controller', () async {
      container.listen(shoppingListsControllerProvider, (_, _) {});
      final before = container.read(shoppingListsControllerProvider.notifier);

      container.read(activeGroupIdProvider.notifier).state = 'group-2';
      await Future<void>.delayed(Duration.zero);

      expect(
        container.read(shoppingListsControllerProvider.notifier),
        isNot(same(before)),
      );
    });
  });
}
