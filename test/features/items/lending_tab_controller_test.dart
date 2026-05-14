import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/lending_tab_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;
  late LendingTabController controller;

  const itemId = 'item-99';

  final activeRecord = LendingRecord(
    id: 'lend-1',
    itemId: itemId,
    borrowerName: 'Alice',
    createdAt: DateTime(2026),
  );

  final returnedRecord = LendingRecord(
    id: 'lend-1',
    itemId: itemId,
    borrowerName: 'Alice',
    returnedDate: DateTime(2026, 1, 5),
    createdAt: DateTime(2026),
  );

  setUpAll(() {
    registerFallbackValue(
      const LendingRecordCreate(borrowerName: 'fallback'),
    );
    registerFallbackValue(LendingReturnBody());
  });

  setUp(() {
    repository = _MockItemsRepository();
    controller = LendingTabController(
      itemId: itemId,
      repository: repository,
    );
  });

  group('initial state', () {
    test('starts with status=initial, empty records, isSubmitting=false', () {
      expect(controller.state.status, LendingTabStatus.initial);
      expect(controller.state.records, isEmpty);
      expect(controller.state.isSubmitting, false);
      expect(controller.state.error, isNull);
      expect(controller.state.mutationError, isNull);
    });
  });

  group('lendingTabControllerProvider factory does NOT call load()', () {
    test('provider state is initial (no network call on construction)', () {
      final container = ProviderContainer(
        overrides: [
          itemsRepositoryProvider.overrideWithValue(repository),
        ],
      );
      addTearDown(container.dispose);

      // Never stub fetchLendingRecords — if factory calls load() this will throw
      final state = container.read(lendingTabControllerProvider(itemId));
      expect(state.status, LendingTabStatus.initial);
      verifyNever(() => repository.fetchLendingRecords(any()));
    });
  });

  group('load()', () {
    test('transitions loading -> loaded with fetched records', () async {
      when(() => repository.fetchLendingRecords(itemId))
          .thenAnswer((_) async => [activeRecord]);

      await controller.load();

      expect(controller.state.status, LendingTabStatus.loaded);
      expect(controller.state.records, [activeRecord]);
      expect(controller.state.error, isNull);
    });

    test('transitions to failure on repository exception', () async {
      when(() => repository.fetchLendingRecords(itemId))
          .thenThrow(Exception('network error'));

      await controller.load();

      expect(controller.state.status, LendingTabStatus.failure);
      expect(controller.state.error, isNotNull);
    });
  });

  group('createRecord()', () {
    test('calls createLendingRecord then reloads from API (D-10: no optimistic update)', () async {
      final create = const LendingRecordCreate(borrowerName: 'Bob');
      when(() => repository.createLendingRecord(itemId, any()))
          .thenAnswer((_) async => activeRecord);
      when(() => repository.fetchLendingRecords(itemId))
          .thenAnswer((_) async => [activeRecord]);

      await controller.createRecord(create);

      expect(controller.state.isSubmitting, false);
      expect(controller.state.status, LendingTabStatus.loaded);
      expect(controller.state.records, [activeRecord]);

      verify(() => repository.createLendingRecord(itemId, any())).called(1);
      // D-10: reload from API after mutation
      verify(() => repository.fetchLendingRecords(itemId)).called(1);
    });

    test('sets mutationError and clears isSubmitting on failure', () async {
      final create = const LendingRecordCreate(borrowerName: 'Bad Borrower');
      when(() => repository.createLendingRecord(itemId, any()))
          .thenThrow(Exception('create failed'));

      await controller.createRecord(create);

      expect(controller.state.isSubmitting, false);
      expect(controller.state.mutationError, isNotNull);
    });
  });

  group('markReturned()', () {
    test('calls markLendingReturned then reloads — record appears with isReturned=true (D-11)', () async {
      when(() => repository.markLendingReturned(any(), any()))
          .thenAnswer((_) async => returnedRecord);
      when(() => repository.fetchLendingRecords(itemId))
          .thenAnswer((_) async => [returnedRecord]);

      await controller.markReturned('lend-1');

      expect(controller.state.isSubmitting, false);
      // D-11: record stays in list with returnedDate non-null
      expect(controller.state.records.single.isReturned, true);

      verify(() => repository.markLendingReturned('lend-1', any())).called(1);
      // D-10: reload after mutation
      verify(() => repository.fetchLendingRecords(itemId)).called(1);
    });

    test('sets mutationError on failure', () async {
      when(() => repository.markLendingReturned(any(), any()))
          .thenThrow(Exception('return failed'));

      await controller.markReturned('lend-1');

      expect(controller.state.isSubmitting, false);
      expect(controller.state.mutationError, isNotNull);
    });
  });

  group('deleteRecord()', () {
    test('calls deleteLendingRecord then reloads from API', () async {
      when(() => repository.deleteLendingRecord(any()))
          .thenAnswer((_) async {});
      when(() => repository.fetchLendingRecords(itemId))
          .thenAnswer((_) async => []);

      await controller.deleteRecord('lend-1');

      expect(controller.state.isSubmitting, false);
      expect(controller.state.records, isEmpty);

      verify(() => repository.deleteLendingRecord('lend-1')).called(1);
      verify(() => repository.fetchLendingRecords(itemId)).called(1);
    });

    test('sets mutationError on delete failure', () async {
      when(() => repository.deleteLendingRecord(any()))
          .thenThrow(Exception('delete failed'));

      await controller.deleteRecord('lend-1');

      expect(controller.state.isSubmitting, false);
      expect(controller.state.mutationError, isNotNull);
    });
  });
}
