import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_looks_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements WardrobePlanningRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const WardrobeLookWriteRequest(name: 'x'));
  });

  late _MockRepository repository;
  late CancelToken cancelToken;
  late WardrobeLooksController controller;

  setUp(() {
    repository = _MockRepository();
    cancelToken = CancelToken();
    when(
      () => repository.fetchLooks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeLookListResponse(
        looks: [
          {'id': 'look-1', 'name': 'Casual Friday', 'occasion': 'casual'},
        ],
      ),
    );
    controller = WardrobeLooksController(
      repository: repository,
      cancelToken: cancelToken,
    );
  });

  tearDown(() => controller.dispose());

  test('load extracts a defensive summary from each raw row', () async {
    await controller.load();
    expect(controller.state.status, WardrobeLooksListStatus.loaded);
    expect(controller.state.looks.single.id, 'look-1');
    expect(controller.state.looks.single.name, 'Casual Friday');
  });

  test('empty list surfaces the empty status, not failure', () async {
    when(
      () => repository.fetchLooks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeLookListResponse());
    await controller.load();
    expect(controller.state.status, WardrobeLooksListStatus.empty);
  });

  test('createLook success reloads the list and stores the new id', () async {
    await controller.load();
    when(
      () =>
          repository.createLook(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeLookSaveResult(look: {'id': 'look-2'}),
    );
    when(
      () => repository.fetchLooks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeLookListResponse(
        looks: [
          {'id': 'look-1', 'name': 'Casual Friday'},
          {'id': 'look-2', 'name': 'New look'},
        ],
      ),
    );

    final ok = await controller.createLook(
      const WardrobeLookWriteRequest(name: 'New look'),
    );

    expect(ok, isTrue);
    expect(controller.state.lastCreatedLookId, 'look-2');
    expect(controller.state.looks, hasLength(2));
  });

  test('a forbidden (member) createLook surfaces failure', () async {
    await controller.load();
    when(
      () =>
          repository.createLook(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const ForbiddenException(message: 'forbidden'));

    final ok = await controller.createLook(
      const WardrobeLookWriteRequest(name: 'x'),
    );

    expect(ok, isFalse);
    expect(controller.state.createStatus, WardrobeMutationStatus.failure);
  });

  test('deleteLook removes it from the list on success', () async {
    await controller.load();
    when(
      () =>
          repository.deleteLook(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async =>
          const WardrobeLookDeleteResponse(deleted: true, id: 'look-1'),
    );

    final ok = await controller.deleteLook('look-1');

    expect(ok, isTrue);
    expect(controller.state.looks, isEmpty);
  });

  test('a forbidden (member) deleteLook keeps the row', () async {
    await controller.load();
    when(
      () =>
          repository.deleteLook(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const ForbiddenException(message: 'forbidden'));

    final ok = await controller.deleteLook('look-1');

    expect(ok, isFalse);
    expect(controller.state.looks, hasLength(1));
  });

  test('cloneLook success reloads the list and returns the new id', () async {
    await controller.load();
    when(
      () => repository.cloneLook(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeLookCloneResult(newLookId: 'look-3'),
    );
    when(
      () => repository.fetchLooks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeLookListResponse(
        looks: [
          {'id': 'look-1', 'name': 'Casual Friday'},
          {'id': 'look-3', 'name': 'Casual Friday (copy)'},
        ],
      ),
    );

    final newId = await controller.cloneLook('look-1');

    expect(newId, 'look-3');
    expect(controller.state.looks, hasLength(2));
  });

  test('deleting the last look switches to the empty state', () async {
    await controller.load();
    when(
      () => repository.deleteLook(
        'look-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async =>
          const WardrobeLookDeleteResponse(deleted: true, id: 'look-1'),
    );

    expect(await controller.deleteLook('look-1'), isTrue);
    expect(controller.state.status, WardrobeLooksListStatus.empty);
  });

  test('summary reads dress_code from the ent row', () {
    final summary = WardrobeLookSummary.fromRawRow(const {
      'id': 'look-9',
      'name': 'Gala',
      'dress_code': 'black_tie',
    });
    expect(summary.dressCode, 'black_tie');
    expect(summary.coverUrl, isNull);
  });

  test('summary reads the derived cover_url', () {
    final summary = WardrobeLookSummary.fromRawRow(const {
      'id': 'look-9',
      'cover_url': '/api/v1/items/item-1/attachments/att-1',
    });
    expect(summary.coverUrl, '/api/v1/items/item-1/attachments/att-1');
  });
}
