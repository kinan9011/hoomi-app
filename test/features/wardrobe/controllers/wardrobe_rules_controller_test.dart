import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_rules_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements WardrobePlanningRepository {}

const _rule = WardrobeRule(
  id: 'rule-1',
  groupId: 'g',
  kind: 'clashes_with',
  subjectKind: 'category',
  subjectValue: 'formal',
  targetKind: 'category',
  targetValue: 'activewear',
  severity: 'block',
  reason: "Don't mix",
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeRuleWriteRequest(
        kind: 'excludes',
        subjectKind: 'item',
        subjectValue: 'x',
        targetKind: 'item',
        targetValue: 'y',
        severity: 'warning',
        reason: 'r',
      ),
    );
  });

  late _MockRepository repository;
  late CancelToken cancelToken;
  late WardrobeRulesController controller;

  setUp(() {
    repository = _MockRepository();
    cancelToken = CancelToken();
    when(
      () => repository.fetchRules(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeRulesListResponse(rules: [_rule]));
    controller = WardrobeRulesController(
      repository: repository,
      cancelToken: cancelToken,
    );
  });

  tearDown(() => controller.dispose());

  test('load populates the rules list', () async {
    await controller.load();
    expect(controller.state.status, WardrobeRulesListStatus.loaded);
    expect(controller.state.rules, [_rule]);
  });

  test('createRule appends the new rule on success', () async {
    await controller.load();
    final created = _rule.copyWith(id: 'rule-2');
    when(
      () =>
          repository.createRule(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => created);

    final ok = await controller.createRule(
      const WardrobeRuleWriteRequest(
        kind: 'excludes',
        subjectKind: 'item',
        subjectValue: 'x',
        targetKind: 'item',
        targetValue: 'y',
        severity: 'warning',
        reason: 'r',
      ),
    );

    expect(ok, isTrue);
    expect(controller.state.rules, [_rule, created]);
  });

  test('a forbidden (member) createRule surfaces failure', () async {
    await controller.load();
    when(
      () =>
          repository.createRule(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const ForbiddenException(message: 'forbidden'));

    final ok = await controller.createRule(
      const WardrobeRuleWriteRequest(
        kind: 'excludes',
        subjectKind: 'item',
        subjectValue: 'x',
        targetKind: 'item',
        targetValue: 'y',
        severity: 'warning',
        reason: 'r',
      ),
    );

    expect(ok, isFalse);
    expect(controller.state.writeStatus, WardrobeMutationStatus.failure);
    expect(controller.state.rules, [_rule]);
  });

  test('updateRule replaces the matching row in place', () async {
    await controller.load();
    final updated = _rule.copyWith(enabled: false);
    when(
      () => repository.updateRule(
        'rule-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => updated);

    final ok = await controller.updateRule(
      'rule-1',
      const WardrobeRuleWriteRequest(
        kind: 'clashes_with',
        subjectKind: 'category',
        subjectValue: 'formal',
        targetKind: 'category',
        targetValue: 'activewear',
        severity: 'block',
        reason: "Don't mix",
        enabled: false,
      ),
    );

    expect(ok, isTrue);
    expect(controller.state.rules.single.enabled, isFalse);
  });

  test('deleteRule removes it from the list on success', () async {
    await controller.load();
    when(
      () =>
          repository.deleteRule(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async =>
          const WardrobeRuleDeleteResponse(deleted: true, id: 'rule-1'),
    );

    final ok = await controller.deleteRule('rule-1');

    expect(ok, isTrue);
    expect(controller.state.rules, isEmpty);
    expect(controller.state.status, WardrobeRulesListStatus.empty);
  });

  test('a forbidden (member) deleteRule keeps the row', () async {
    await controller.load();
    when(
      () =>
          repository.deleteRule(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const ForbiddenException(message: 'forbidden'));

    final ok = await controller.deleteRule('rule-1');

    expect(ok, isFalse);
    expect(controller.state.rules, [_rule]);
  });

  group('setEnabled', () {
    test('resends the whole rule with the new enabled flag', () async {
      await controller.load();
      when(
        () => repository.updateRule(
          'rule-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _rule.copyWith(enabled: true));

      final ok = await controller.setEnabled(_rule, true);

      expect(ok, isTrue);
      expect(controller.state.rules.single.enabled, isTrue);
      final sent =
          verify(
                () => repository.updateRule(
                  'rule-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeRuleWriteRequest;
      expect(sent.toJson(), {
        'kind': 'clashes_with',
        'subject_kind': 'category',
        'subject_value': 'formal',
        'target_kind': 'category',
        'target_value': 'activewear',
        'severity': 'block',
        'reason': "Don't mix",
        'enabled': true,
      });
    });

    test('rolls the switch back when the update fails', () async {
      await controller.load();
      when(
        () => repository.updateRule(
          'rule-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ForbiddenException(message: 'forbidden'));

      final ok = await controller.setEnabled(_rule, true);

      expect(ok, isFalse);
      expect(controller.state.rules.single.enabled, isFalse);
    });
  });
}
