import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/utilities/data/utilities_payment_list_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

class MockRepo extends Mock implements UtilitiesRepository {}

class _FakePaymentCreate extends Fake implements MeterPaymentCreate {}

class _FakePaymentUpdate extends Fake implements MeterPaymentUpdate {}

void main() {
  late MockRepo repo;
  late ContractPaymentListController controller;

  MeterPaymentOut item(String id, double amount) {
    return MeterPaymentOut(
      id: id,
      groupId: 'g1',
      contractId: 'c1',
      amount: amount,
      paidAt: DateTime.utc(2026, 1, 1),
      note: '',
    );
  }

  setUpAll(() {
    registerFallbackValue(_FakePaymentCreate());
    registerFallbackValue(_FakePaymentUpdate());
  });

  setUp(() {
    repo = MockRepo();
    controller = ContractPaymentListController(
      repository: repo,
      contractId: 'c1',
      cancelToken: CancelToken(),
    );
  });

  group('ContractPaymentListController', () {
    test('PAY-01: load() sets loaded state with items', () async {
      when(
        () => repo.fetchPayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [item('pay1', 100)]);

      await controller.load();

      expect(controller.state.status, PaymentListStatus.loaded);
      expect(controller.state.items.first.amount, 100);
    });

    test('PAY-02: empty result sets empty state', () async {
      when(
        () => repo.fetchPayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <MeterPaymentOut>[]);

      await controller.load();

      expect(controller.state.status, PaymentListStatus.empty);
    });

    test('PAY-03: add() prepends new payment', () async {
      when(
        () => repo.fetchPayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [item('pay1', 100)]);
      when(
        () => repo.createPayment(
          'c1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => item('pay2', 50));

      await controller.load();
      await controller.add(
        MeterPaymentCreate(
          amount: 50,
          paidAt: DateTime.utc(2026, 2, 1),
        ),
      );

      expect(controller.state.items.map((i) => i.id), ['pay2', 'pay1']);
    });

    test('PAY-04: delete() removes payment and toggles to empty', () async {
      when(
        () => repo.fetchPayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [item('pay1', 100)]);
      when(
        () => repo.deletePayment(
          'pay1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      await controller.load();
      await controller.delete('pay1');

      expect(controller.state.items, isEmpty);
      expect(controller.state.status, PaymentListStatus.empty);
    });

    test('PAY-05: patch() replaces by id', () async {
      when(
        () => repo.fetchPayments(
          'c1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [item('pay1', 100)]);
      when(
        () => repo.patchPayment(
          'pay1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => item('pay1', 175));

      await controller.load();
      await controller.patch(
        'pay1',
        const MeterPaymentUpdate(amount: 175),
      );

      expect(controller.state.items.first.amount, 175);
    });
  });
}
