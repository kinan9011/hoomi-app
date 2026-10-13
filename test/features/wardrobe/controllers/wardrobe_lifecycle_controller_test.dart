import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_lifecycle_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_lifecycle_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockLifecycleRepository extends Mock
    implements WardrobeLifecycleRepository {}

class _MockPlanningRepository extends Mock
    implements WardrobePlanningRepository {}

final _care = WardrobeCare(
  id: 'care-1',
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  groupId: 'g',
  itemId: 'item-1',
  washTemp: 'wash_30',
);

void main() {
  setUpAll(() {
    registerFallbackValue(const WardrobeCareUpdateRequest());
    registerFallbackValue(const WardrobeWashEventCreateRequest());
    registerFallbackValue(const WardrobeDamageNoteCreateRequest(note: 'x'));
    registerFallbackValue(
      WardrobeLendOutRequest(dueBack: DateTime.utc(2026, 2)),
    );
    registerFallbackValue(
      const WardrobeLendReturnRequest(
        lendingDetailId: 'l1',
        hostRecordId: 'h1',
      ),
    );
  });

  late _MockLifecycleRepository lifecycleRepository;
  late _MockPlanningRepository planningRepository;
  late CancelToken cancelToken;
  late WardrobeLifecycleController controller;

  var lendingChanged = 0;

  WardrobeLifecycleController build() => WardrobeLifecycleController(
    itemId: 'item-1',
    lifecycleRepository: lifecycleRepository,
    planningRepository: planningRepository,
    cancelToken: cancelToken,
    onLendingChanged: () => lendingChanged++,
  );

  void stubDefaults() {
    when(
      () => lifecycleRepository.fetchCare(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _care);
    when(
      () => lifecycleRepository.fetchWashEvents(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeWashEventsResponse());
    when(
      () => lifecycleRepository.fetchDamageNotes(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeDamageNotesResponse());
    when(
      () => lifecycleRepository.fetchActiveLendings(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeActiveLendingsResponse());
    when(
      () => planningRepository.fetchRulesForItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeRulesListResponse());
  }

  setUp(() {
    lifecycleRepository = _MockLifecycleRepository();
    planningRepository = _MockPlanningRepository();
    cancelToken = CancelToken();
    lendingChanged = 0;
    stubDefaults();
    controller = build();
  });

  tearDown(() => controller.dispose());

  group('care', () {
    test('load populates the care row when found', () async {
      await controller.load();
      expect(controller.state.careStatus, WardrobeCareLoadStatus.loaded);
      expect(controller.state.hasCareRow, isTrue);
      expect(controller.state.care!.washTemp, 'wash_30');
    });

    test(
      '404 (no care row yet) surfaces as notFound, not a hard failure',
      () async {
        when(
          () => lifecycleRepository.fetchCare(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(const NotFoundException(message: 'no care row'));

        await controller.load();

        expect(controller.state.careStatus, WardrobeCareLoadStatus.notFound);
        expect(controller.state.hasCareRow, isFalse);
      },
    );

    test('putCare success updates the care row', () async {
      await controller.load();
      final updated = _care.copyWith(washTemp: 'wash_40');
      when(
        () => lifecycleRepository.putCare(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => updated);

      final ok = await controller.putCare(
        const WardrobeCareUpdateRequest(washTemp: 'wash_40'),
      );

      expect(ok, isTrue);
      expect(controller.state.careWriteStatus, WardrobeMutationStatus.success);
      expect(controller.state.care!.washTemp, 'wash_40');
    });

    test(
      'a forbidden (member) putCare surfaces failure, never success',
      () async {
        await controller.load();
        when(
          () => lifecycleRepository.putCare(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(const ForbiddenException(message: 'forbidden'));

        final ok = await controller.putCare(const WardrobeCareUpdateRequest());

        expect(ok, isFalse);
        expect(
          controller.state.careWriteStatus,
          WardrobeMutationStatus.failure,
        );
        expect(controller.state.careWriteError, isA<ForbiddenException>());
      },
    );
  });

  group('wash events (append-only)', () {
    test('logWash prepends a new event and never removes prior ones', () async {
      await controller.load();
      final first = WardrobeWashEvent(
        id: 'w1',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
        groupId: 'g',
        itemId: 'item-1',
        wardrobeCareId: 'care-1',
        washedAt: DateTime.utc(2026, 1, 1),
      );
      final second = first.copyWith(
        id: 'w2',
        washedAt: DateTime.utc(2026, 1, 5),
      );
      when(
        () => lifecycleRepository.logWash(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => first);
      expect(
        await controller.logWash(const WardrobeWashEventCreateRequest()),
        isTrue,
      );
      expect(controller.state.washEvents.map((e) => e.id), ['w1']);

      when(
        () => lifecycleRepository.logWash(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => second);
      expect(
        await controller.logWash(const WardrobeWashEventCreateRequest()),
        isTrue,
      );

      // Newest-first, both events retained — no historical row is rewritten
      // or removed.
      expect(controller.state.washEvents.map((e) => e.id), ['w2', 'w1']);
    });

    test('a forbidden (member) logWash surfaces failure', () async {
      await controller.load();
      when(
        () => lifecycleRepository.logWash(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ForbiddenException(message: 'forbidden'));

      final ok = await controller.logWash(
        const WardrobeWashEventCreateRequest(),
      );

      expect(ok, isFalse);
      expect(controller.state.washLogStatus, WardrobeMutationStatus.failure);
    });
  });

  group('damage notes (append-only)', () {
    test('logDamageNote prepends a new note', () async {
      await controller.load();
      final note = WardrobeDamageNote(
        id: 'd1',
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
        groupId: 'g',
        itemId: 'item-1',
        note: 'Scratch on left sleeve',
        notedAt: DateTime.utc(2026),
      );
      when(
        () => lifecycleRepository.logDamageNote(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => note);

      final ok = await controller.logDamageNote(
        const WardrobeDamageNoteCreateRequest(note: 'Scratch on left sleeve'),
      );

      expect(ok, isTrue);
      expect(controller.state.damageNotes, [note]);
    });

    test('a forbidden (member) logDamageNote surfaces failure', () async {
      await controller.load();
      when(
        () => lifecycleRepository.logDamageNote(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ForbiddenException(message: 'forbidden'));

      final ok = await controller.logDamageNote(
        const WardrobeDamageNoteCreateRequest(note: 'x'),
      );

      expect(ok, isFalse);
      expect(controller.state.damageLogStatus, WardrobeMutationStatus.failure);
    });
  });

  group('lending (out)', () {
    test(
      'load derives isLentOut by filtering the group-wide active list by itemId',
      () async {
        final lending = WardrobeLendingDetail(
          id: 'l1',
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
          groupId: 'g',
          itemId: 'item-1',
          hostLendingRecordId: 'h1',
        );
        final other = lending.copyWith(id: 'l2', itemId: 'other-item');
        when(
          () => lifecycleRepository.fetchActiveLendings(
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async =>
              WardrobeActiveLendingsResponse(lendings: [other, lending]),
        );

        await controller.load();

        expect(controller.state.isLentOut, isTrue);
        expect(controller.state.activeLending!.id, 'l1');
      },
    );

    test(
      'lendOut success sets activeLending from the response detail',
      () async {
        await controller.load();
        final detail = WardrobeLendingDetail(
          id: 'l1',
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
          groupId: 'g',
          itemId: 'item-1',
          hostLendingRecordId: 'h1',
        );
        when(
          () => lifecycleRepository.lendOut(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async =>
              WardrobeLendOutResponse(detail: detail, hostRecordId: 'h1'),
        );

        final ok = await controller.lendOut(
          WardrobeLendOutRequest(dueBack: DateTime.utc(2026, 2)),
        );

        expect(ok, isTrue);
        expect(controller.state.isLentOut, isTrue);
        expect(controller.state.lendStatus, WardrobeMutationStatus.success);
      },
    );

    test(
      'a forbidden (member) lendOut surfaces failure, never a fake success',
      () async {
        await controller.load();
        when(
          () => lifecycleRepository.lendOut(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(const ForbiddenException(message: 'forbidden'));

        final ok = await controller.lendOut(
          WardrobeLendOutRequest(dueBack: DateTime.utc(2026, 2)),
        );

        expect(ok, isFalse);
        expect(controller.state.lendStatus, WardrobeMutationStatus.failure);
        expect(controller.state.isLentOut, isFalse);
      },
    );

    test('returnLent clears activeLending on success', () async {
      final lending = WardrobeLendingDetail(
        id: 'l1',
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
        groupId: 'g',
        itemId: 'item-1',
        hostLendingRecordId: 'h1',
      );
      when(
        () => lifecycleRepository.fetchActiveLendings(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeActiveLendingsResponse(lendings: [lending]),
      );
      await controller.load();
      expect(controller.state.isLentOut, isTrue);

      when(
        () => lifecycleRepository.returnLent(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => lending.copyWith(conditionAfter: 'good'));

      final ok = await controller.returnLent(notes: 'All good');

      expect(ok, isTrue);
      expect(controller.state.isLentOut, isFalse);
      expect(controller.state.returnStatus, WardrobeMutationStatus.success);
      // The group-wide /wardrobe/lending list is told to refresh.
      expect(lendingChanged, 1);
      final sent =
          verify(
                () => lifecycleRepository.returnLent(
                  'item-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeLendReturnRequest;
      expect(sent.notes, 'All good');
    });

    test('returnLent is a no-op when nothing is currently lent out', () async {
      await controller.load();
      final ok = await controller.returnLent();
      expect(ok, isFalse);
      verifyNever(
        () => lifecycleRepository.returnLent(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });
  });
}
