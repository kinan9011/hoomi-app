// Expenses API path validity test.
//
// Asserts every constant in ExpensesApiPaths resolves to a route mounted in
// the live Hoomi backend expenses openapi.yaml.
//
// Strategy:
// 1. Parse the OpenAPI yaml at test time using the `yaml` package.
// 2. Extract the set of mounted paths under `paths:`.
// 3. For each ExpensesApiPaths.* constant, build the absolute path,
//    strip the `/api/v1` prefix (the spec is mounted under `/api`, with
//    `/v1` added by the router), and assert the relative path is mounted.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/expenses_api_paths.dart';
import 'package:yaml/yaml.dart';

// Resolve OpenAPI spec path. Default points at the canonical reference
// checkout; CI / other developers can override via OPENAPI_SPEC_PATH env var
// (e.g. `OPENAPI_SPEC_PATH=./openapi.yaml flutter test ...`).

const String _openApiPathDefault =
    '/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml';

String _resolveOpenApiPath() {
  final fromEnv = Platform.environment['OPENAPI_SPEC_PATH'];
  if (fromEnv != null && fromEnv.isNotEmpty) return fromEnv;
  return _openApiPathDefault;
}

const String _apiPrefix = '/api/v1';

Set<String> _parseOpenApiPaths(String content) {
  final dynamic parsed = loadYaml(content);
  if (parsed is! YamlMap) return <String>{};
  final dynamic pathsNode = parsed['paths'];
  if (pathsNode is! YamlMap) return <String>{};
  return pathsNode.keys.cast<String>().toSet();
}

String _normalize(String flutterPath) {
  // Strip /api/v1 prefix to match the openapi.yaml scope.
  if (flutterPath.startsWith(_apiPrefix)) {
    return flutterPath.substring(_apiPrefix.length);
  }
  return flutterPath;
}

String _resolveParameterized(String path, Map<String, String> args) {
  var result = path;
  args.forEach((key, value) {
    result = result.replaceAll('{$key}', value);
  });
  return result;
}

/// True if [flutterPath] matches a mounted openapi path. Parameterized
/// segments (e.g. `{id}`) on either side are accepted as wildcards.
bool _matchesAny(String flutterPath, Set<String> openApiPaths) {
  if (openApiPaths.contains(flutterPath)) return true;
  final flutterSegments = flutterPath.split('/');
  for (final candidate in openApiPaths) {
    final candidateSegments = candidate.split('/');
    if (candidateSegments.length != flutterSegments.length) continue;
    var ok = true;
    for (var i = 0; i < flutterSegments.length; i++) {
      final f = flutterSegments[i];
      final c = candidateSegments[i];
      if (f == c) continue;
      if (c.startsWith('{') && c.endsWith('}')) continue;
      ok = false;
      break;
    }
    if (ok) return true;
  }
  return false;
}

void main() {
  late Set<String> openApiPaths;
  late File openApiFile;

  setUpAll(() {
    openApiFile = File(_resolveOpenApiPath());
    if (!openApiFile.existsSync()) {
      fail(
        'OpenAPI spec not found at ${_resolveOpenApiPath()}. '
        'Path-validity test requires backend reference docs.',
      );
    }
    openApiPaths = _parseOpenApiPaths(openApiFile.readAsStringSync());
    expect(
      openApiPaths,
      isNotEmpty,
      reason: 'OpenAPI yaml parsed zero paths — parser broken?',
    );
  });

  test('OpenAPI parser sanity: more than 50 paths mounted', () {
    expect(
      openApiPaths.length,
      greaterThan(50),
      reason: 'Expected 50+ expenses routes, got ${openApiPaths.length}',
    );
  });

  group('ExpensesApiPaths — collection endpoints (static)', () {
    void check(String label, String flutterPath) {
      test(label, () {
        final p = _normalize(flutterPath);
        expect(
          openApiPaths,
          contains(p),
          reason: '$p not mounted in openapi.yaml',
        );
      });
    }

    check('accounts', ExpensesApiPaths.accounts);
    check('categories', ExpensesApiPaths.categories);
    check('categoriesResetDefaults', ExpensesApiPaths.categoriesResetDefaults);
    check('categoriesReorder', ExpensesApiPaths.categoriesReorder);
    check('transactions', ExpensesApiPaths.transactions);
    check('transactionsBatchDelete', ExpensesApiPaths.transactionsBatchDelete);
    check('transactionsCalendar', ExpensesApiPaths.transactionsCalendar);
    check('transactionsExport', ExpensesApiPaths.transactionsExport);
    check('transactionsMap', ExpensesApiPaths.transactionsMap);
    check(
      'transactionsDuplicateCheck',
      ExpensesApiPaths.transactionsDuplicateCheck,
    );
    check('tagGroups', ExpensesApiPaths.tagGroups);
    check('tagGroupsReorder', ExpensesApiPaths.tagGroupsReorder);
    check('tags', ExpensesApiPaths.tags);
    check('tagsReorder', ExpensesApiPaths.tagsReorder);
    check('templates', ExpensesApiPaths.templates);
    check('templatesMatch', ExpensesApiPaths.templatesMatch);
    check('exchangeRates', ExpensesApiPaths.exchangeRates);
    check('exchangeRatesRefresh', ExpensesApiPaths.exchangeRatesRefresh);
    check('exchangeRatesHistory', ExpensesApiPaths.exchangeRatesHistory);
    check('importPreview', ExpensesApiPaths.importPreview);
    check('importConfirm', ExpensesApiPaths.importConfirm);
    check('importBatches', ExpensesApiPaths.importBatches);
    check('importRules', ExpensesApiPaths.importRules);
    check('importTemplate', ExpensesApiPaths.importTemplate);
    check('receiptsRecognize', ExpensesApiPaths.receiptsRecognize);
    check('statsCategories', ExpensesApiPaths.statsCategories);
    check('statsMonthly', ExpensesApiPaths.statsMonthly);
    check('statsAssetTrends', ExpensesApiPaths.statsAssetTrends);
    check('statsAmounts', ExpensesApiPaths.statsAmounts);
    check('statsSankey', ExpensesApiPaths.statsSankey);
    check('statsHeatmap', ExpensesApiPaths.statsHeatmap);
    check('explorers', ExpensesApiPaths.explorers);
    check('budgets', ExpensesApiPaths.budgets);
    check('formatPreferences', ExpensesApiPaths.formatPreferences);
    check('mcp', ExpensesApiPaths.mcp);
  });

  group('ExpensesApiPaths — parameterized endpoints', () {
    const id = 'test-id-123';
    const id2 = 'second-id';

    void check(String label, String flutterPath, Map<String, String> args) {
      test(label, () {
        final p = _normalize(_resolveParameterized(flutterPath, args));
        expect(
          _matchesAny(p, openApiPaths),
          isTrue,
          reason: '$p not mounted in openapi.yaml',
        );
      });
    }

    check('account(id)', ExpensesApiPaths.account(id), {'id': id});
    check('accountBalance(id)', ExpensesApiPaths.accountBalance(id), {
      'id': id,
    });
    check(
      'accountMoveTransactions(id)',
      ExpensesApiPaths.accountMoveTransactions(id),
      {'id': id},
    );
    check(
      'accountReconciliation(id)',
      ExpensesApiPaths.accountReconciliation(id),
      {'id': id},
    );
    check('category(id)', ExpensesApiPaths.category(id), {'id': id});
    check('transaction(id)', ExpensesApiPaths.transaction(id), {'id': id});
    check('transactionTags(id)', ExpensesApiPaths.transactionTags(id), {
      'id': id,
    });
    check('transactionLocation(id)', ExpensesApiPaths.transactionLocation(id), {
      'id': id,
    });
    check('transactionPictures(id)', ExpensesApiPaths.transactionPictures(id), {
      'id': id,
    });
    check(
      'transactionPicture(txId, pictureId)',
      ExpensesApiPaths.transactionPicture(id, id2),
      {'txId': id, 'pictureId': id2},
    );
    check('tagGroup(id)', ExpensesApiPaths.tagGroup(id), {'id': id});
    check('tag(id)', ExpensesApiPaths.tag(id), {'id': id});
    check('template(id)', ExpensesApiPaths.template(id), {'id': id});
    check('templateTags(id)', ExpensesApiPaths.templateTags(id), {'id': id});
    check(
      'exchangeRate(from, to)',
      ExpensesApiPaths.exchangeRate('USD', 'EUR'),
      const {},
    );
    check('importBatch(batchId)', ExpensesApiPaths.importBatch(id), {
      'batchId': id,
    });
    check('importRule(id)', ExpensesApiPaths.importRule(id), {'id': id});
    check('explorer(id)', ExpensesApiPaths.explorer(id), {'id': id});
    check('explorerResults(id)', ExpensesApiPaths.explorerResults(id), {
      'id': id,
    });
    check('budget(id)', ExpensesApiPaths.budget(id), {'id': id});
    check('budgetProgress(id)', ExpensesApiPaths.budgetProgress(id), {
      'id': id,
    });
    check(
      'mapTile(provider, z, x, y)',
      ExpensesApiPaths.mapTile('osm', 1, 2, 3),
      const {},
    );
  });
}
