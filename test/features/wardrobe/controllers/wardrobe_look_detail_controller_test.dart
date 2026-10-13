import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_look_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements WardrobePlanningRepository {}

const _item1 = WardrobeLookItem(itemId: 'item-1', role: 'top', position: 0);
const _item2 = WardrobeLookItem(itemId: 'item-2', role: 'bottom', position: 1);

void main() {
  setUpAll(() {
    registerFallbackValue(const WardrobeLookWriteRequest(name: 'x'));
    registerFallbackValue(const WardrobeLookItemInput(itemId: 'x'));
  });

  late _MockRepository repository;
  late CancelToken cancelToken;
  late WardrobeLookDetailController controller;

  setUp(() {
    repository = _MockRepository();
    cancelToken = CancelToken();
    when(
      () => repository.fetchLook(
        'look-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeLookDetail(
        look: {'name': 'Casual Friday', 'occasion': 'casual'},
        items: [_item1, _item2],
      ),
    );
    controller = WardrobeLookDetailController(
      lookId: 'look-1',
      repository: repository,
      cancelToken: cancelToken,
    );
  });

  tearDown(() => controller.dispose());

  test('load maps a 404 to notFound, not a generic failure', () async {
    when(
      () => repository.fetchLook(
        'look-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NotFoundException(message: 'look not found'));
    await controller.load();
    expect(controller.state.status, WardrobeLookDetailStatus.notFound);
  });

  test('load parses the snake_case look/items shape (WR34)', () async {
    await controller.load();
    expect(controller.state.status, WardrobeLookDetailStatus.loaded);
    expect(controller.state.meta!.name, 'Casual Friday');
    expect(controller.state.items, [_item1, _item2]);
  });

  test('updateMeta leaves items out of the PUT: the backend keeps the '
      "look's items (WR23)", () async {
    await controller.load();
    when(
      () => repository.updateLook(
        'look-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      final request =
          invocation.positionalArguments[1] as WardrobeLookWriteRequest;
      expect(request.items, isNull);
      expect(request.toJson().containsKey('items'), isFalse);
      return const WardrobeLookSaveResult(
        look: {'name': 'Weekend'},
        items: [_item1, _item2],
        warnings: [
          WardrobeRuleFinding(severity: 'warning', explanation: 'Too warm'),
        ],
      );
    });

    final ok = await controller.updateMeta(
      const WardrobeLookWriteRequest(name: 'Weekend', notes: 'Light'),
    );

    expect(ok, isTrue);
    expect(controller.state.meta!.name, 'Weekend');
    // ent omits empty/zero fields: what was sent fills the gaps.
    expect(controller.state.meta!.notes, 'Light');
    expect(controller.state.items, [_item1, _item2]);
    expect(controller.state.lastWarnings.single.explanation, 'Too warm');
  });

  test('a blocked updateMeta can be retried with forceSave', () async {
    await controller.load();
    final sent = <WardrobeLookWriteRequest>[];
    when(
      () => repository.updateLook(
        'look-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      final request =
          invocation.positionalArguments[1] as WardrobeLookWriteRequest;
      sent.add(request);
      if (request.forceSave != true) {
        throw const WardrobeLookBlockedException(
          blocks: [WardrobeRuleFinding(severity: 'block')],
          message: 'blocked',
        );
      }
      return const WardrobeLookSaveResult(items: [_item1, _item2]);
    });

    expect(
      await controller.updateMeta(const WardrobeLookWriteRequest(name: 'A')),
      isFalse,
    );
    expect(
      await controller.updateMeta(
        const WardrobeLookWriteRequest(name: 'A'),
        forceSave: true,
      ),
      isTrue,
    );
    expect(sent.last.forceSave, isTrue);
    expect(sent.last.items, isNull);
    expect(controller.state.saveBlocks, isNull);
  });

  test(
    'a would_be_blocked save exposes the rule findings, never a silent success',
    () async {
      await controller.load();
      when(
        () => repository.updateLook(
          'look-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        const WardrobeLookBlockedException(
          blocks: [WardrobeRuleFinding(severity: 'block', ruleId: 'rule-1')],
          message: 'blocked',
        ),
      );

      final ok = await controller.updateMeta(
        const WardrobeLookWriteRequest(name: 'Weekend'),
      );

      expect(ok, isFalse);
      expect(controller.state.saveStatus, WardrobeMutationStatus.failure);
      expect(controller.state.saveBlocks, hasLength(1));
    },
  );

  test('addItem sends the full current item list plus the new one', () async {
    await controller.load();
    when(
      () => repository.updateLook(
        'look-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      final request =
          invocation.positionalArguments[1] as WardrobeLookWriteRequest;
      expect(request.items, hasLength(3));
      expect(request.items!.last.itemId, 'item-3');
      // Placed after the last item, keeping the meta fields.
      expect(request.items!.last.position, 2);
      expect(request.name, 'Casual Friday');
      expect(request.occasion, 'casual');
      return const WardrobeLookSaveResult(
        items: [
          _item1,
          _item2,
          WardrobeLookItem(itemId: 'item-3', role: 'other'),
        ],
      );
    });

    final ok = await controller.addItem(
      const WardrobeLookItemInput(itemId: 'item-3', role: 'other'),
    );

    expect(ok, isTrue);
    expect(controller.state.items, hasLength(3));
  });

  test('swapItem reloads the detail after a successful swap', () async {
    await controller.load();
    when(
      () => repository.swapLookItem(
        'look-1',
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeLookSwapResponse(
        swapped: true,
        lookId: 'look-1',
        oldItemId: 'item-1',
        newItemId: 'item-3',
      ),
    );
    when(
      () => repository.fetchLook(
        'look-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeLookDetail(
        items: [
          WardrobeLookItem(itemId: 'item-3', role: 'top'),
          _item2,
        ],
      ),
    );

    final ok = await controller.swapItem(
      'item-1',
      const WardrobeLookItemInput(itemId: 'item-3', role: 'top'),
    );

    expect(ok, isTrue);
    expect(controller.state.items.map((i) => i.itemId), ['item-3', 'item-2']);
  });

  test(
    'a forbidden (member) swapItem surfaces failure without reloading',
    () async {
      await controller.load();
      when(
        () => repository.swapLookItem(
          'look-1',
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ForbiddenException(message: 'forbidden'));

      final ok = await controller.swapItem(
        'item-1',
        const WardrobeLookItemInput(itemId: 'item-3'),
      );

      expect(ok, isFalse);
      expect(
        controller.state.itemMutationStatus,
        WardrobeMutationStatus.failure,
      );
      expect(controller.state.items, [_item1, _item2]);
    },
  );

  test('removeItem removes the item locally on success', () async {
    await controller.load();
    when(
      () => repository.removeLookItem(
        'look-1',
        'item-2',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeLookRemoveItemResponse(
        removed: true,
        lookId: 'look-1',
        itemId: 'item-2',
      ),
    );

    final ok = await controller.removeItem('item-2');

    expect(ok, isTrue);
    expect(controller.state.items, [_item1]);
  });
}
