// test/audit/audit_tools_test.dart
//
// Unit tests for the Phase 113 audit tooling.
// Run: flutter test test/audit/audit_tools_test.dart

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _specPath =
    '/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/static/docs/swagger.json';

/// Run `dart run tool/audit/<script>` with [args] and return the JSON portion
/// of stdout (strips build-hook preamble lines like "Running build hooks...").
Future<String> _runTool(String script, List<String> args) async {
  final result = await Process.run('dart', [
    'run',
    'tool/audit/$script',
    ...args,
  ], workingDirectory: Directory.current.path);
  if (result.exitCode != 0) {
    fail('$script failed (exit ${result.exitCode}):\n${result.stderr}');
  }
  final raw = result.stdout as String;
  // Strip any preamble lines before the first JSON delimiter ([ or {)
  final jsonStart = raw.indexOf('[');
  if (jsonStart < 0) fail('No JSON output from $script. Stdout:\n$raw');
  return raw.substring(jsonStart);
}

void main() {
  // ── Test 1: spec loader returns 241 ops ──────────────────────────────────

  test('spec loader returns exactly 241 ops from swagger.json', () async {
    final stdout = await _runTool('load_spec.dart', [_specPath]);
    final ops = jsonDecode(stdout) as List<dynamic>;
    expect(
      ops.length,
      equals(241),
      reason:
          'swagger.json has 183 paths × 241 operations (backend handoff, 2026-10-19: + GET /v1/calendar)',
    );
  });

  // ── Test 2: spec loader resolves \$ref to definition name ────────────────

  test('spec loader resolves \$ref to bare definition name', () async {
    final stdout = await _runTool('load_spec.dart', [_specPath]);
    final ops = jsonDecode(stdout) as List<dynamic>;

    final withSchema = ops
        .cast<Map<String, dynamic>>()
        .where((o) => o.containsKey('responseSchema'))
        .toList();

    expect(
      withSchema,
      isNotEmpty,
      reason: 'At least some ops have response schemas',
    );

    for (final op in withSchema) {
      final schema = op['responseSchema'] as String;
      expect(
        schema,
        isNot(contains('#/definitions/')),
        reason: '\$ref should be resolved to bare name, got: $schema',
      );
      expect(schema, isNotEmpty);
    }
  });

  // ── Test 3: Flutter walker finds ≥ 1 path constant per area ─────────────

  test(
    'Flutter walker finds ≥ 1 path constant per major feature area',
    () async {
      final stdout = await _runTool('walk_flutter.dart', []);
      final impls = jsonDecode(stdout) as List<dynamic>;

      final paths = impls
          .cast<Map<String, dynamic>>()
          .map((i) => i['normalizedPath'] as String)
          .toSet();

      final areas = {
        'items': '/api/v1/items',
        'locations': '/api/v1/locations',
        'admin': '/api/v1/admin',
        'auth': '/api/v1/users',
        'notifications': '/api/v1/notifications',
      };

      for (final entry in areas.entries) {
        final found = paths.any((p) => p.startsWith(entry.value));
        expect(
          found,
          isTrue,
          reason:
              'Expected ≥ 1 path for area ${entry.key} '
              '(prefix: ${entry.value})',
        );
      }
    },
  );

  // ── Test 4: matrix classifies ✗ MISS for injected gap ───────────────────

  test('matrix classifies ✗ MISS correctly for Actions endpoints', () {
    // Actions endpoints (create-missing-thumbnails etc.) should be MISS
    // because no Flutter repo calls /api/v1/actions/...
    final matrixJson = File(
      'tool/audit/out/audit-matrix.json',
    ).readAsStringSync();
    final rows = jsonDecode(matrixJson) as List<dynamic>;

    final actionsMiss = rows
        .cast<Map<String, dynamic>>()
        .where((r) => r['tag'] == 'Actions' && r['status'] == '✗ MISS')
        .toList();

    expect(
      actionsMiss,
      isNotEmpty,
      reason: 'Actions endpoints should be MISS (not yet in Flutter)',
    );

    final createThumb = actionsMiss.firstWhere(
      (r) => (r['path'] as String).contains('create-missing-thumbnails'),
      orElse: () => <String, dynamic>{},
    );
    expect(
      createThumb,
      isNotEmpty,
      reason: 'POST create-missing-thumbnails should be MISS',
    );
    expect(createThumb['status'], equals('✗ MISS'));
  });

  // ── Test 5: matrix classifies ? INVENTED for Flutter-only path ───────────

  test('matrix classifies ? INVENTED for module-specific Flutter paths', () {
    // Expenses paths (/api/v1/expenses/...) are not in the main Hoomi swagger.
    final matrixJson = File(
      'tool/audit/out/audit-matrix.json',
    ).readAsStringSync();
    final rows = jsonDecode(matrixJson) as List<dynamic>;

    final invented = rows
        .cast<Map<String, dynamic>>()
        .where((r) => r['status'] == '? INVENTED')
        .toList();

    expect(
      invented,
      isNotEmpty,
      reason: 'Flutter has module-specific paths not in main swagger',
    );

    final expensesInvented = invented
        .where((r) => (r['path'] as String).startsWith('/api/v1/expenses/'))
        .toList();

    expect(
      expensesInvented,
      isNotEmpty,
      reason: 'Expenses paths are module-API only, not in main swagger',
    );

    for (final row in expensesInvented.take(3)) {
      expect(
        row['flutterFile'],
        isNotNull,
        reason: 'INVENTED row must reference its Flutter source file',
      );
    }
  });
}
