import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_lending_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_lifecycle_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements WardrobeLifecycleRepository {}

final _lending = WardrobeLendingDetail(
  id: 'l1',
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  groupId: 'g',
  itemId: 'item-1',
  hostLendingRecordId: 'h1',
);

final _borrowing = WardrobeBorrowingRecord(
  id: 'b1',
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  groupId: 'g',
  lenderName: 'Alex',
  borrowedAt: DateTime.utc(2026),
  dueBackAt: DateTime.utc(2026, 2),
  description: 'Jacket',
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeLendReturnRequest(
        lendingDetailId: 'l1',
        hostRecordId: 'h1',
      ),
    );
    registerFallbackValue(const WardrobeBorrowReturnRequest());
    registerFallbackValue(
      WardrobeBorrowRequest(
        lenderName: 'x',
        dueBackAt: DateTime.utc(2026),
        description: 'x',
      ),
    );
  });

  late _MockRepository repository;
  late CancelToken cancelToken;
  late WardrobeLendingController controller;

  setUp(() {
    repository = _MockRepository();
    cancelToken = CancelToken();
    when(
      () => repository.fetchActiveLendings(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeActiveLendingsResponse(lendings: [_lending]),
    );
    when(
      () => repository.fetchActiveBorrowing(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeActiveBorrowingResponse(borrowed: [_borrowing]),
    );
    controller = WardrobeLendingController(
      repository: repository,
      cancelToken: cancelToken,
    );
  });

  tearDown(() => controller.dispose());

  test('load populates both active lists', () async {
    await controller.load();
    expect(controller.state.status, WardrobeLendingListStatus.loaded);
    expect(controller.state.lendings, [_lending]);
    expect(controller.state.borrowed, [_borrowing]);
  });

  test('returnLending removes it from the active list on success', () async {
    await controller.load();
    when(
      () => repository.returnLent(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _lending.copyWith(conditionAfter: 'good'));

    final ok = await controller.returnLending(_lending);

    expect(ok, isTrue);
    expect(controller.state.lendings, isEmpty);
  });

  test('returnLending sends only the return note: the backend keeps the '
      'lend-time note and stores this one as return_notes (WR28)', () async {
    final lending = _lending.copyWith(conditionNotes: 'Lent for a wedding');
    when(
      () => repository.fetchActiveLendings(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeActiveLendingsResponse(lendings: [lending]),
    );
    await controller.load();
    when(
      () => repository.returnLent(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => lending);

    await controller.returnLending(
      lending,
      conditionAfter: 'fair',
      notes: 'Small stain',
    );

    final sent =
        verify(
              () => repository.returnLent(
                'item-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeLendReturnRequest;
    expect(sent.lendingDetailId, 'l1');
    expect(sent.hostRecordId, 'h1');
    expect(sent.conditionAfter, 'fair');
    expect(sent.notes, 'Small stain');
  });

  test(
    'a forbidden (member) returnLending keeps the row and surfaces failure',
    () async {
      await controller.load();
      when(
        () => repository.returnLent(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ForbiddenException(message: 'forbidden'));

      final ok = await controller.returnLending(_lending);

      expect(ok, isFalse);
      expect(controller.state.lendings, [_lending]);
      expect(controller.state.returnStatus, WardrobeMutationStatus.failure);
    },
  );

  test('a lending already returned elsewhere (409) is treated as done '
      '(WR29)', () async {
    await controller.load();
    when(
      () => repository.returnLent(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const ConflictException(message: 'already returned'));

    final ok = await controller.returnLending(_lending);

    expect(ok, isTrue);
    expect(controller.state.lendings, isEmpty);
  });

  test('returnBorrowing removes it from the active list on success', () async {
    await controller.load();
    when(
      () => repository.returnBorrowing(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => _borrowing.copyWith(returnedAt: DateTime.utc(2026, 3)),
    );

    final ok = await controller.returnBorrowing(_borrowing.id);

    expect(ok, isTrue);
    expect(controller.state.borrowed, isEmpty);
  });

  test('createBorrowing appends the new record on success', () async {
    await controller.load();
    final created = _borrowing.copyWith(id: 'b2');
    when(
      () => repository.createBorrowing(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => created);

    final ok = await controller.createBorrowing(
      WardrobeBorrowRequest(
        lenderName: 'Sam',
        dueBackAt: DateTime.utc(2026, 4),
        description: 'Bag',
      ),
    );

    expect(ok, isTrue);
    expect(controller.state.borrowed, [_borrowing, created]);
  });

  test('createBorrowing keeps the list sorted by due date', () async {
    await controller.load();
    final earlier = _borrowing.copyWith(
      id: 'b0',
      dueBackAt: DateTime.utc(2026, 1, 15),
    );
    when(
      () => repository.createBorrowing(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => earlier);

    await controller.createBorrowing(
      WardrobeBorrowRequest(
        lenderName: 'Sam',
        dueBackAt: DateTime.utc(2026, 1, 15),
        description: 'Umbrella',
      ),
    );

    expect(controller.state.borrowed.map((b) => b.id), ['b0', 'b1']);
  });

  test('a forbidden (member) createBorrowing surfaces failure', () async {
    await controller.load();
    when(
      () => repository.createBorrowing(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const ForbiddenException(message: 'forbidden'));

    final ok = await controller.createBorrowing(
      WardrobeBorrowRequest(
        lenderName: 'Sam',
        dueBackAt: DateTime.utc(2026, 4),
        description: 'Bag',
      ),
    );

    expect(ok, isFalse);
    expect(controller.state.createBorrowStatus, WardrobeMutationStatus.failure);
  });
}
