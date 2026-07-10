import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/utilities/data/utilities_prepayment_list_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

class MockRepo extends Mock implements UtilitiesRepository {}

class _FakePrepaymentCreate extends Fake
    implements PrepaymentAdjustmentCreate {}

class _FakePrepaymentUpdate extends Fake
    implements PrepaymentAdjustmentUpdate {}

void main() {
  late MockRepo repo;
  late ContractPrepaymentListController controller;

  setUpAll(() {
    registerFallbackValue(_FakePrepaymentCreate());
    registerFallbackValue(_FakePrepaymentUpdate());
  });

  PrepaymentAdjustmentOut item(String id, double amount) {
    return PrepaymentAdjustmentOut(
      id: id,
      groupId: 'g1',
      contractId: 'c1',
      amount: amount,
      effectiveFrom: DateTime.utc(2026, 1, 1),
      note: '',
    );
  }

  setUp(() {
    repo = MockRepo();
    controller = ContractPrepaymentListController(
      repository: repo,
      contractId: 'c1',
      cancelToken: CancelToken(),
    );
  });

  group('ContractPrepaymentListController', () {
    test('PR-01: load() puts controller in loaded with items', () async {
      when(
        () => repo.fetchPrepayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [item('p1', 50), item('p2', 25)]);

      await controller.load();

      expect(controller.state.status, PrepaymentListStatus.loaded);
      expect(controller.state.items.length, 2);
      expect(controller.state.backgroundError, isFalse);
    });

    test('PR-02: load() with empty list sets empty state', () async {
      when(
        () => repo.fetchPrepayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <PrepaymentAdjustmentOut>[]);

      await controller.load();

      expect(controller.state.status, PrepaymentListStatus.empty);
      expect(controller.state.items, isEmpty);
    });

    test('PR-03: add() prepends the created item optimistically', () async {
      when(
        () => repo.fetchPrepayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [item('p1', 50)]);
      when(
        () => repo.createPrepayment(
          'c1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => item('p2', 25));

      await controller.load();
      await controller.add(
        PrepaymentAdjustmentCreate(
          amount: 25,
          effectiveFrom: DateTime.utc(2026, 2, 1),
        ),
      );

      expect(controller.state.items.map((i) => i.id), ['p2', 'p1']);
    });

    test('PR-04: delete() removes the item and returns empty when last', () async {
      when(
        () => repo.fetchPrepayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [item('p1', 50)]);
      when(
        () => repo.deletePrepayment(
          'p1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      await controller.load();
      await controller.delete('p1');

      expect(controller.state.items, isEmpty);
      expect(controller.state.status, PrepaymentListStatus.empty);
    });

    test('PR-05: patch() replaces the matching item by id', () async {
      when(
        () => repo.fetchPrepayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [item('p1', 50)]);
      when(
        () => repo.patchPrepayment(
          'p1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => item('p1', 99));

      await controller.load();
      await controller.patch(
        'p1',
        const PrepaymentAdjustmentUpdate(amount: 99),
      );

      expect(controller.state.items.first.amount, 99);
    });
  });
}
