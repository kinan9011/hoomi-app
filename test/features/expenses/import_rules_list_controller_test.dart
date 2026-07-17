import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/import_rules_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  ImportRuleOut makeRule({String id = 'r1', String pattern = '*amazon*'}) {
    return ImportRuleOut(
      id: id,
      payeePattern: pattern,
      categoryId: 'c1',
      priority: 10,
    );
  }

  group('ImportRulesListState', () {
    test('initial has empty list + initial status', () {
      const s = ImportRulesListState.initial();
      expect(s.status, ImportRulesListStatus.initial);
      expect(s.rules, isEmpty);
      expect(s.error, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = ImportRulesListState.initial();
      final next = s.copyWith(status: ImportRulesListStatus.loading);
      expect(next.status, ImportRulesListStatus.loading);
      expect(next.rules, s.rules);
    });
  });

  group('ImportRulesListController', () {
    test('load() populates rules from repo', () async {
      final repo = _FakeRepo(seedRules: [makeRule(id: 'r1')]);
      final controller = ImportRulesListController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load();
      expect(controller.state.status, ImportRulesListStatus.loaded);
      expect(controller.state.rules, hasLength(1));
    });

    test('create() appends new rule to state', () async {
      final repo = _FakeRepo(seedRules: const <ImportRuleOut>[]);
      final controller = ImportRulesListController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load();
      await controller.create(
        const ImportRuleCreate(
          payeePattern: '*spotify*',
          categoryId: 'c2',
          priority: 5,
        ),
      );
      expect(controller.state.rules, hasLength(1));
      expect(controller.state.rules.first.payeePattern, '*spotify*');
    });

    test('update() replaces matching rule in state', () async {
      final repo = _FakeRepo(seedRules: [makeRule(id: 'r1')]);
      final controller = ImportRulesListController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load();
      await controller.update(
        'r1',
        const ImportRuleCreate(
          payeePattern: '*hulu*',
          categoryId: null,
          priority: 7,
        ),
      );
      expect(controller.state.rules, hasLength(1));
      expect(controller.state.rules.first.payeePattern, '*hulu*');
      expect(controller.state.rules.first.priority, 7);
    });

    test('delete() removes matching rule from state', () async {
      final repo = _FakeRepo(seedRules: [makeRule(id: 'r1')]);
      final controller = ImportRulesListController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load();
      await controller.delete('r1');
      expect(controller.state.rules, isEmpty);
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo({List<ImportRuleOut> seedRules = const []}) : super(Dio()) {
    _seed.addAll(seedRules);
  }

  final List<ImportRuleOut> _seed = <ImportRuleOut>[];
  int _nextId = 100;

  @override
  Future<List<ImportRuleOut>> fetchImportRules({
    CancelToken? cancelToken,
  }) async {
    return List<ImportRuleOut>.unmodifiable(_seed);
  }

  @override
  Future<ImportRuleCreated> createImportRule(
    ImportRuleCreate request, {
    CancelToken? cancelToken,
  }) async {
    final created = ImportRuleOut(
      id: 'r$_nextId',
      payeePattern: request.payeePattern,
      categoryId: request.categoryId,
      priority: request.priority,
    );
    _nextId++;
    _seed.add(created);
    return ImportRuleCreated(id: created.id);
  }

  @override
  Future<ImportRuleCreated> updateImportRule(
    String id,
    ImportRuleCreate request, {
    CancelToken? cancelToken,
  }) async {
    final idx = _seed.indexWhere((r) => r.id == id);
    if (idx >= 0) {
      _seed[idx] = ImportRuleOut(
        id: id,
        payeePattern: request.payeePattern,
        categoryId: request.categoryId,
        priority: request.priority,
      );
    }
    return ImportRuleCreated(id: id);
  }

  @override
  Future<void> deleteImportRule(String id, {CancelToken? cancelToken}) async {
    _seed.removeWhere((r) => r.id == id);
  }
}
