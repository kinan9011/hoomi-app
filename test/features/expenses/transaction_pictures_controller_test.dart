import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_pictures_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

PictureOut _pic(String id) => PictureOut(
  id: id,
  transactionId: 'tx1',
  groupId: 'g1',
  originalFilename: '$id.jpg',
  mimeType: 'image/jpeg',
  createdAt: null,
  updatedAt: null,
);

void main() {
  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
  });

  TransactionPicturesController make() => TransactionPicturesController(
    repository: repo,
    txId: 'tx1',
    cancelToken: CancelToken(),
  );

  test('initial state is empty', () {
    const state = TransactionPicturesState.initial('tx1');
    expect(state.status, TransactionPicturesStatus.initial);
    expect(state.pictures, isEmpty);
    expect(state.txId, 'tx1');
  });

  test('load populates pictures and sets loaded status', () async {
    when(
      () => repo.fetchPictures('tx1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_pic('a'), _pic('b')]);

    final c = make();
    await c.load();

    expect(c.state.status, TransactionPicturesStatus.loaded);
    expect(c.state.pictures.map((p) => p.id), ['a', 'b']);
  });

  test('load sets error status on failure', () async {
    when(
      () => repo.fetchPictures('tx1', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));

    final c = make();
    await c.load();

    expect(c.state.status, TransactionPicturesStatus.error);
    expect(c.state.error, isNotNull);
  });

  test('upload appends the created picture', () async {
    when(
      () => repo.fetchPictures('tx1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_pic('a')]);
    when(
      () => repo.uploadPicture(
        'tx1',
        '/tmp/x.jpg',
        filename: any(named: 'filename'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _pic('b'));

    final c = make();
    await c.load();
    await c.upload('/tmp/x.jpg', filename: 'x.jpg');

    expect(c.state.pictures.map((p) => p.id), ['a', 'b']);
    expect(c.state.uploading, isFalse);
  });

  test('delete removes optimistically then confirms', () async {
    when(
      () => repo.fetchPictures('tx1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_pic('a'), _pic('b')]);
    when(
      () => repo.deletePicture(
        'tx1',
        'a',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    final c = make();
    await c.load();
    await c.delete('a');

    expect(c.state.pictures.map((p) => p.id), ['b']);
  });

  test('delete rolls back on failure', () async {
    when(
      () => repo.fetchPictures('tx1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_pic('a'), _pic('b')]);
    when(
      () => repo.deletePicture(
        'tx1',
        'a',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('boom'));

    final c = make();
    await c.load();
    await expectLater(c.delete('a'), throwsA(isA<Exception>()));

    expect(c.state.pictures.map((p) => p.id).toSet(), {'a', 'b'});
  });
}
