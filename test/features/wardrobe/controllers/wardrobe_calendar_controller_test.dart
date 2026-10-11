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

  test(
    'updatePlan detects the known note-not-persisted backend gap honestly',
    () async {
      await controller.load();
      // The server silently ignores `note` (calendar.md blocker) — it
      // echoes back the OLD note, not the one just submitted.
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
          note: 'old note',
          createdAt: DateTime.utc(2026, 1, 20),
        ),
      );

      final ok = await controller.updatePlan(
        'plan-1',
        const WardrobePlanUpdateRequest(note: 'brand new note'),
      );

      expect(ok, isTrue);
      expect(controller.state.lastNoteNotPersisted, isTrue);
    },
  );

  test(
    'updatePlan does not flag lastNoteNotPersisted when no note was submitted',
    () async {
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
          createdAt: DateTime.utc(2026, 1, 20),
        ),
      );

      final ok = await controller.updatePlan(
        'plan-1',
        const WardrobePlanUpdateRequest(lookId: 'look-2'),
      );

      expect(ok, isTrue);
      expect(controller.state.lastNoteNotPersisted, isFalse);
    },
  );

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
