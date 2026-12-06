import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_calendar_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements WardrobePlanningRepository {}

const _coverage = WardrobeCoverage();

void main() {
  setUpAll(() {
    registerFallbackValue(
      WardrobePlanCreateRequest(
        lookId: 'look-1',
        plannedOn: DateTime.utc(2026, 2, 1),
      ),
    );
    registerFallbackValue(const WardrobePlanUpdateRequest());
  });

  late _MockRepository repository;
  late CancelToken cancelToken;
  late WardrobeCalendarController controller;

  setUp(() {
    repository = _MockRepository();
    cancelToken = CancelToken();
    when(
      () => repository.fetchMonth(
        month: '2026-02',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeCalendarMonthResponse(
        month: '2026-02',
        coverage: _coverage,
      ),
    );
    controller = WardrobeCalendarController(
      month: '2026-02',
      repository: repository,
      cancelToken: cancelToken,
    );
  });

  tearDown(() => controller.dispose());

  test('load populates the month response', () async {
    await controller.load();
    expect(controller.state.status, WardrobeCalendarLoadStatus.loaded);
    expect(controller.state.response!.month, '2026-02');
  });

  test('createPlan success reloads the month', () async {
    await controller.load();
    when(
      () =>
          repository.createPlan(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => WardrobePlanEntry(
        id: 'plan-1',
        lookId: 'look-1',
        createdAt: DateTime.utc(2026, 1, 20),
      ),
    );

    final ok = await controller.createPlan(
      WardrobePlanCreateRequest(
        lookId: 'look-1',
        plannedOn: DateTime.utc(2026, 2, 1),
      ),
    );

    expect(ok, isTrue);
    expect(controller.state.planMutationStatus, WardrobeMutationStatus.success);
    verify(
      () => repository.fetchMonth(
        month: '2026-02',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(2); // initial load + post-mutation reload.
  });

  test('a forbidden (member) createPlan surfaces failure', () async {
    await controller.load();
    when(
      () =>
          repository.createPlan(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const ForbiddenException(message: 'forbidden'));

    final ok = await controller.createPlan(
      WardrobePlanCreateRequest(
        lookId: 'look-1',
        plannedOn: DateTime.utc(2026, 2, 1),
      ),
    );

    expect(ok, isFalse);
    expect(controller.state.planMutationStatus, WardrobeMutationStatus.failure);
  });

  group('editPlan', () {
    final plan = WardrobePlanEntry(
      id: 'plan-1',
      lookId: 'look-1',
      note: 'old note',
      createdAt: DateTime.utc(2026, 1, 20),
    );
    test('a look-only change uses PUT with just look_id', () async {
      await controller.load();
      when(
        () => repository.updatePlan(
          'plan-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobePlanEntry(
          id: 'plan-1',
          lookId: 'look-2',
          note: 'old note',
          createdAt: DateTime.utc(2026, 1, 20),
        ),
      );

      final ok = await controller.editPlan(
        plan,
        lookId: 'look-2',
        note: ' old note ',
      );

      expect(ok, isTrue);
      final sent =
          verify(
                () => repository.updatePlan(
                  'plan-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobePlanUpdateRequest;
      expect(sent.lookId, 'look-2');
      expect(sent.plannedOn, isNull);
      expect(sent.note, isNull);
      verifyNever(
        () => repository.createPlan(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    for (final (label, note, sentNote) in [
      ('a note change', 'new note', 'new note'),
      ('clearing the note', '  ', ''),
    ]) {
      test('$label is one PUT with just note (WR24)', () async {
        await controller.load();
        when(
          () => repository.updatePlan(
            'plan-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => WardrobePlanEntry(
            id: 'plan-1',
            lookId: 'look-1',
            note: sentNote,
            createdAt: DateTime.utc(2026, 1, 20),
          ),
        );

        final ok = await controller.editPlan(
          plan,
          lookId: 'look-1',
          note: note,
        );

        expect(ok, isTrue);
        final sent =
            verify(
                  () => repository.updatePlan(
                    'plan-1',
                    captureAny(),
                    cancelToken: any(named: 'cancelToken'),
                  ),
                ).captured.single
                as WardrobePlanUpdateRequest;
        expect(sent.toJson(), {'note': sentNote});
        verifyNever(
          () => repository.createPlan(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
        verifyNever(
          () => repository.deletePlan(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
        expect(
          controller.state.planMutationStatus,
          WardrobeMutationStatus.success,
        );
      });
    }

    test('no change makes no request', () async {
      await controller.load();
      final ok = await controller.editPlan(
        plan,
        lookId: 'look-1',
        note: 'old note',
      );
      expect(ok, isTrue);
      verifyNever(
        () => repository.updatePlan(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });
  });

  test('deletePlan success reloads the month', () async {
    await controller.load();
    when(
      () =>
          repository.deletePlan(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async =>
          const WardrobePlanDeleteResponse(deleted: true, id: 'plan-1'),
    );

    final ok = await controller.deletePlan('plan-1');

    expect(ok, isTrue);
    expect(controller.state.planMutationStatus, WardrobeMutationStatus.success);
  });

  test('a forbidden (member) deletePlan surfaces failure', () async {
    await controller.load();
    when(
      () =>
          repository.deletePlan(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const ForbiddenException(message: 'forbidden'));

    final ok = await controller.deletePlan('plan-1');

    expect(ok, isFalse);
    expect(controller.state.planMutationStatus, WardrobeMutationStatus.failure);
  });
}
