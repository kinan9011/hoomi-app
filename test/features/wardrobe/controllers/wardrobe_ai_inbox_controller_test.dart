import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_ai_inbox_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_ai_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_ai_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeAiRepository extends Mock implements WardrobeAiRepository {}

WardrobeSuggestion _suggestion({String status = 'pending'}) =>
    WardrobeSuggestion(
      id: 's1',
      groupId: 'g1',
      kind: 'outfit_idea',
      payload: const {},
      reasoning: 'because',
      applyKind: 'create_look',
      status: status,
      provider: 'codex',
      modelVersion: 'v1',
      manifestVersion: 'v1',
      correlationId: 'c1',
      createdAt: DateTime.utc(2026, 9, 28),
    );

WardrobePerceptionProposal _proposal({String status = 'pending'}) =>
    WardrobePerceptionProposal(
      id: 'p1',
      itemId: 'item-1',
      source: 'vision_classify',
      fieldKey: 'category',
      value: 'jacket',
      confidence: 0.8,
      provider: 'codex',
      modelVersion: 'v1',
      aiShareableUsed: true,
      status: status,
      createdAt: DateTime.utc(2026, 9, 28),
    );

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeSuggestionCreateRequest(kind: 'outfit_idea'),
    );
  });

  late _MockWardrobeAiRepository repository;

  setUp(() {
    repository = _MockWardrobeAiRepository();
    when(
      () => repository.fetchSuggestions(
        kind: any(named: 'kind'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => [_suggestion()]);
    when(
      () => repository.fetchPerceptionProposals(
        itemId: any(named: 'itemId'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => [_proposal()]);
  });

  test('load populates both suggestions and proposals', () async {
    final controller = WardrobeAiInboxController(repository);
    await Future<void>.delayed(Duration.zero);

    expect(controller.state.suggestions, hasLength(1));
    expect(controller.state.proposals, hasLength(1));
  });

  test('accepting a suggestion updates its status locally without re-fetching '
      'the whole list — an explicit accept, nothing implicit', () async {
    final controller = WardrobeAiInboxController(repository);
    await Future<void>.delayed(Duration.zero);
    when(
      () => repository.acceptSuggestion(
        's1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    await controller.acceptSuggestion('s1');

    expect(controller.state.suggestions.single.status, 'accepted');
    verify(
      () => repository.acceptSuggestion(
        's1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('rejecting a proposal, then undo, round-trips its status', () async {
    final controller = WardrobeAiInboxController(repository);
    await Future<void>.delayed(Duration.zero);
    when(
      () => repository.rejectPerceptionProposal(
        'p1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => repository.undoPerceptionProposalRejection(
        'p1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    await controller.rejectProposal('p1');
    expect(controller.state.proposals.single.status, 'rejected');

    await controller.undoProposal('p1');
    expect(controller.state.proposals.single.status, 'pending');
  });

  test('createSuggestion maps 409 to disabledByHost and 422 to '
      'alreadyRequested, without adding a row', () async {
    final controller = WardrobeAiInboxController(repository);
    await Future<void>.delayed(Duration.zero);
    when(
      () => repository.createSuggestion(any()),
    ).thenThrow(const ConflictException(message: 'generative_disabled'));

    expect(
      await controller.createSuggestion(kind: 'outfit_idea'),
      WardrobeAiCreateFailure.disabledByHost,
    );

    when(
      () => repository.createSuggestion(any()),
    ).thenThrow(const ValidationException(message: 'duplicate'));
    expect(
      await controller.createSuggestion(kind: 'outfit_idea'),
      WardrobeAiCreateFailure.alreadyRequested,
    );
    expect(controller.state.suggestions, hasLength(1));
    expect(controller.state.creating, isFalse);
  });

  test('a successful createSuggestion reloads the list', () async {
    final controller = WardrobeAiInboxController(repository);
    await Future<void>.delayed(Duration.zero);
    when(() => repository.createSuggestion(any())).thenAnswer(
      (_) async => const WardrobeSuggestionCreateResponse(
        id: 's2',
        kind: 'outfit_idea',
        correlationId: 'c2',
        status: 'pending',
      ),
    );

    final failure = await controller.createSuggestion(kind: 'outfit_idea');

    expect(failure, isNull);
    verify(
      () => repository.fetchSuggestions(
        kind: any(named: 'kind'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(2); // construction-time load + post-create reload
  });

  test('a failed accept keeps the lists, never sets the load error, and '
      'reports failed', () async {
    final controller = WardrobeAiInboxController(repository);
    await Future<void>.delayed(Duration.zero);
    when(
      () => repository.acceptSuggestion(
        's1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const ServerException(message: 'boom'));

    final result = await controller.acceptSuggestion('s1');

    expect(result, WardrobeAiActionResult.failed);
    expect(controller.state.error, isNull);
    expect(controller.state.suggestions.single.status, 'pending');
    expect(controller.state.mutatingIds, isEmpty);
  });

  test('accept 422 (payload no longer applies) reports cannotApply', () async {
    final controller = WardrobeAiInboxController(repository);
    await Future<void>.delayed(Duration.zero);
    when(
      () => repository.acceptSuggestion(
        's1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(
      const ValidationException(message: 'synthetic id did not resolve'),
    );

    expect(
      await controller.acceptSuggestion('s1'),
      WardrobeAiActionResult.cannotApply,
    );
  });

  test(
    'a 409 (already decided elsewhere) reloads and reports conflict',
    () async {
      final controller = WardrobeAiInboxController(repository);
      await Future<void>.delayed(Duration.zero);
      when(
        () => repository.acceptPerceptionProposal(
          'p1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ConflictException(message: 'not pending'));

      final result = await controller.acceptProposal('p1');

      expect(result, WardrobeAiActionResult.conflict);
      verify(
        () => repository.fetchPerceptionProposals(
          itemId: any(named: 'itemId'),
          status: any(named: 'status'),
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(2);
    },
  );

  test('accepting a proposal notifies that the item profile changed', () async {
    final changed = <String>[];
    final controller = WardrobeAiInboxController(
      repository,
      onItemProfileChanged: changed.add,
    );
    await Future<void>.delayed(Duration.zero);
    when(
      () => repository.acceptPerceptionProposal(
        'p1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    final result = await controller.acceptProposal('p1');

    expect(result, WardrobeAiActionResult.success);
    expect(controller.state.proposals.single.status, 'accepted');
    expect(changed, ['item-1']);
  });

  test('a suggestion with a null payload (pending-runner row) decodes', () {
    final suggestion = WardrobeSuggestion.fromJson({
      'id': 's1',
      'group_id': 'g1',
      'kind': 'outfit_idea',
      'payload': null,
      'reasoning': 'pending-runner',
      'apply_kind': 'create_look',
      'status': 'pending',
      'provider': 'host_unavailable',
      'model_version': '',
      'manifest_version': '1.0.0',
      'correlation_id': 'c1',
      'created_at': '2026-09-28T10:00:00Z',
    });

    expect(suggestion.payload, isEmpty);
    expect(suggestion.promptHash, isNull);
  });

  test('a test result model without display_name decodes', () {
    final result = WardrobeAiConnectionTestResult.fromJson({
      'status': 'ready',
      'models': [
        {'id': 'gpt-5'},
      ],
      'selected_model_available': true,
      'live_prompt': 'not_run',
      'persisted': true,
    });

    expect(result.models.single.id, 'gpt-5');
    expect(result.models.single.displayName, isEmpty);
  });
}
