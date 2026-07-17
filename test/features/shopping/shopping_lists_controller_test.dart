import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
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

    test('archive flips archiveStatus and reloads list', () async {
      when(
        () => repository.fetchLists(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <ShoppingListOut>[]);
      when(
        () => repository.archiveList(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _list(id: 'l1', status: ShoppingListStatus.archived),
      );

      await controller.archive('l1');

      expect(controller.state.archiveStatus, ShoppingMutationStatus.success);
      verify(
        () => repository.archiveList(
          'l1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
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
  });
}
