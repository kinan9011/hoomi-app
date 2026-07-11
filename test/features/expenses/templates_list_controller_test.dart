import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/templates_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  TemplateOut makeTpl({
    required String id,
    required String name,
    String templateType = 'recurring',
  }) {
    return TemplateOut(
      id: id,
      groupId: 'g1',
      templateType: templateType,
      name: name,
      transactionType: TransactionType.expense,
      amount: '100',
      relatedAccountAmount: '0',
      comment: '',
      scheduleType: ScheduleType.monthly,
      scheduleInterval: 1,
      scheduleNextTime: '1700000000000',
      autoExecute: false,
      isActive: true,
      createdAt: null,
      updatedAt: null,
    );
  }

  group('TemplatesListState', () {
    test('initial has empty list + initial status', () {
      const s = TemplatesListState.initial();
      expect(s.status, TemplatesListStatus.initial);
      expect(s.templates, isEmpty);
      expect(s.error, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = TemplatesListState.initial();
      final next = s.copyWith(status: TemplatesListStatus.loading);
      expect(next.status, TemplatesListStatus.loading);
      expect(next.templates, s.templates);
    });

    test('copyWith clearError wipes error', () {
      final s = const TemplatesListState.initial().copyWith(
        status: TemplatesListStatus.error,
        error: 'boom',
      );
      expect(s.error, 'boom');
      final cleared = s.copyWith(clearError: true);
      expect(cleared.error, isNull);
    });
  });

  group('TemplatesListController.create delegates to repository', () {
    test('appends returned template to state on success', () async {
      final fake = _FakeRepo();
      final controller = TemplatesListController(
        repository: fake,
        cancelToken: CancelToken(),
      );
      await controller.create(
        const TemplateCreate(
          name: 'Rent',
          scheduleType: ScheduleType.monthly,
          scheduleInterval: 1,
          scheduleNextTime: '1700000000000',
        ),
      );
      expect(fake.lastCreate, isNotNull);
      expect(fake.lastCreate!.name, 'Rent');
      expect(controller.state.templates, hasLength(1));
      expect(controller.state.templates.first.name, 'Rent');
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());

  TemplateCreate? lastCreate;

  @override
  Future<TemplateOut> createTemplate(
    TemplateCreate request, {
    CancelToken? cancelToken,
  }) async {
    lastCreate = request;
    return TemplateOut(
      id: 'tpl1',
      groupId: 'g1',
      templateType: '',
      name: request.name,
      transactionType: request.transactionType,
      amount: request.amount,
      relatedAccountAmount: request.relatedAccountAmount,
      comment: request.comment,
      scheduleType: request.scheduleType,
      scheduleInterval: request.scheduleInterval,
      scheduleNextTime: request.scheduleNextTime,
      autoExecute: request.autoExecute,
      isActive: request.isActive,
      createdAt: null,
      updatedAt: null,
    );
  }
}
