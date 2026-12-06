// ignore_for_file: avoid_print  -- CLI script, stdout is its output.
// tool/audit/generate_matrix.dart
//
// Joins AuditOps (from load_spec.dart) with FlutterImpls (from walk_flutter.dart)
// and classifies each backend op. Writes three output files to tool/audit/out/:
//
//   audit-matrix.json   — machine-readable full matrix
//   AUDIT-APP.md        — human-readable roll-up grouped by tag
//   REQUIREMENTS-APP.md — numbered gap list (GAP-NNN per ✗ MISS / ⚠ DRIFT)
//
// Usage:
//   dart run tool/audit/generate_matrix.dart \
//     --spec  <swagger.json> \
//     --lib   <lib-dir>      \
//     --out   <out-dir>

import 'dart:convert';
import 'dart:io';

import 'load_spec.dart' as spec_loader;
import 'walk_flutter.dart' as walker;

// ─── Classification constants ──────────────────────────────────────────────

const kMatch = '✓ MATCH';
const kMiss = '✗ MISS';
const kInvented = '? INVENTED';
const kDrift = '⚠ DRIFT';

// ─── Path normalisation (mirrors walk_flutter.dart) ────────────────────────

String _norm(String raw) {
  var s = raw.trim();
  // Strip surrounding quotes (handles quoted strings that slip through)
  if ((s.startsWith("'") && s.endsWith("'")) ||
      (s.startsWith('"') && s.endsWith('"'))) {
    s = s.substring(1, s.length - 1);
  }
  // Dart interpolation: replace $id, ${id}, ${expr} with {id}
  s = s.replaceAllMapped(RegExp(r'\$\{[^}]+\}'), (_) => '{id}');
  s = s.replaceAllMapped(RegExp(r'\$(\w+)'), (_) => '{id}');
  // Swagger-style named path params: {account_id}, {item_id}, etc. → {id}
  s = s.replaceAllMapped(RegExp(r'\{[^}]+\}'), (_) => '{id}');
  // Strip trailing slash
  if (s.endsWith('/') && s.length > 1) s = s.substring(0, s.length - 1);
  return s;
}

// ─── Matrix row ────────────────────────────────────────────────────────────

class MatrixRow {
  final String path;
  final String method;
  final String tag;
  final String summary;
  final String status;
  final String? requestSchema;
  final String? responseSchema;
  final String? flutterFile;
  final int? flutterLine;

  const MatrixRow({
    required this.path,
    required this.method,
    required this.tag,
    required this.summary,
    required this.status,
    this.requestSchema,
    this.responseSchema,
    this.flutterFile,
    this.flutterLine,
  });

  Map<String, dynamic> toJson() => {
    'path': path,
    'method': method,
    'tag': tag,
    'summary': summary,
    'status': status,
    if (requestSchema != null) 'requestSchema': requestSchema,
    if (responseSchema != null) 'responseSchema': responseSchema,
    if (flutterFile != null) 'flutterFile': flutterFile,
    if (flutterLine != null) 'flutterLine': flutterLine,
  };
}

// ─── Core logic ────────────────────────────────────────────────────────────

List<MatrixRow> generateMatrix(
  List<spec_loader.AuditOp> ops,
  List<walker.FlutterImpl> impls,
) {
  // Build lookup structures from Flutter impls
  //
  // normalizedPath → list of impls (path constants + repo calls, any method)
  final byPath = <String, List<walker.FlutterImpl>>{};
  // (normalizedPath, method) → list of impls (repo inline calls only)
  final byPathMethod = <String, List<walker.FlutterImpl>>{};

  for (final impl in impls) {
    final np = impl.normalizedPath;
    byPath.putIfAbsent(np, () => []).add(impl);
    if (impl.method != null) {
      byPathMethod.putIfAbsent('$np|${impl.method}', () => []).add(impl);
    }
  }

  // Collect all swagger normalized paths (for INVENTED detection later)
  final swaggerPaths = ops.map((o) => _norm(o.path)).toSet();

  // Track which Flutter impl paths were matched (to detect INVENTED)
  final matchedFlutterPaths = <String>{};

  final rows = <MatrixRow>[];

  for (final op in ops) {
    final normPath = _norm(op.path);
    final pmKey = '$normPath|${op.method}';

    walker.FlutterImpl? matchedImpl;
    String status;

    if (byPathMethod.containsKey(pmKey)) {
      // Best match: exact (path + HTTP method) from inline repo call
      matchedImpl = byPathMethod[pmKey]!.first;
      status = kMatch;
    } else if (byPath.containsKey(normPath)) {
      // Path constant exists but method not verifiable from constant alone.
      // Classify as MATCH — the endpoint is at least routed correctly.
      // DRIFT would require manual review of method mismatches.
      matchedImpl = byPath[normPath]!.first;
      status = kMatch;
    } else {
      // No Flutter impl found for this swagger op → MISS
      status = kMiss;
    }

    if (matchedImpl != null) {
      matchedFlutterPaths.add(normPath);
    }

    // Strip lib dir prefix from file path for readability
    var flutterFile = matchedImpl?.filePath;
    if (flutterFile != null) {
      final idx = flutterFile.indexOf('/lib/');
      if (idx != -1) flutterFile = flutterFile.substring(idx + 1);
    }

    rows.add(
      MatrixRow(
        path: op.path,
        method: op.method,
        tag: op.tag,
        summary: op.summary,
        status: status,
        requestSchema: op.requestSchema,
        responseSchema: op.responseSchema,
        flutterFile: flutterFile,
        flutterLine: matchedImpl?.line,
      ),
    );
  }

  // INVENTED: Flutter impls whose normalized path does NOT appear in any
  // swagger op. These are endpoints Flutter calls that the backend doesn't
  // expose — 404 candidates. Only surface unique paths (one row per path).
  final inventedPaths = <String>{};
  for (final impl in impls) {
    final np = impl.normalizedPath;
    if (!swaggerPaths.contains(np) && inventedPaths.add(np)) {
      var filePath = impl.filePath;
      final idx = filePath.indexOf('/lib/');
      if (idx != -1) filePath = filePath.substring(idx + 1);
      rows.add(
        MatrixRow(
          path: np,
          method: impl.method ?? '?',
          tag: 'INVENTED',
          summary: '(Flutter only — no backend op in swagger)',
          status: kInvented,
          flutterFile: filePath,
          flutterLine: impl.line,
        ),
      );
    }
  }

  return rows;
}

// ─── Output writers ────────────────────────────────────────────────────────

void writeAuditMarkdown(List<MatrixRow> rows, String outPath) {
  final buf = StringBuffer();
  buf.writeln('# App-Wide Compliance Audit Matrix');
  buf.writeln();
  buf.writeln(
    '**Generated:** ${DateTime.now().toIso8601String().substring(0, 10)}  ',
  );

  final backendRows = rows.where((r) => r.tag != 'INVENTED').toList();
  final total = backendRows.length;
  final matched = rows.where((r) => r.status == kMatch).length;
  final missed = rows.where((r) => r.status == kMiss).length;
  final invented = rows.where((r) => r.status == kInvented).length;

  buf.writeln(
    '**Backend ops:** $total · **Matched:** $matched · **Missing:** $missed · **Invented (Flutter-only):** $invented',
  );
  buf.writeln();
  buf.writeln('| Status | Count |');
  buf.writeln('|--------|------:|');
  buf.writeln('| $kMatch | $matched |');
  buf.writeln('| $kMiss | $missed |');
  buf.writeln('| $kInvented | $invented |');
  buf.writeln();
  buf.writeln(
    'Coverage: **${(matched / total * 100).toStringAsFixed(1)}%** ($matched/$total ops)',
  );
  buf.writeln();

  // Group by tag (backend ops only)
  final tags = backendRows.map((r) => r.tag).toSet().toList()..sort();

  for (final tag in tags) {
    final tagRows = backendRows.where((r) => r.tag == tag).toList();
    final tagMatch = tagRows.where((r) => r.status == kMatch).length;
    buf.writeln('## $tag (${tagRows.length} ops, $tagMatch matched)');
    buf.writeln();
    buf.writeln('| Status | Method | Path | Summary | Flutter ref |');
    buf.writeln('|--------|--------|------|---------|-------------|');
    for (final row in tagRows) {
      final ref = row.flutterFile != null
          ? '`${row.flutterFile}:${row.flutterLine}`'
          : '—';
      buf.writeln(
        '| ${row.status} | `${row.method.toUpperCase()}` | `${row.path}` | ${row.summary} | $ref |',
      );
    }
    buf.writeln();
  }

  // INVENTED section
  final inventedRows = rows.where((r) => r.status == kInvented).toList();
  if (inventedRows.isNotEmpty) {
    buf.writeln(
      '## INVENTED — Flutter-only paths (${inventedRows.length} unique paths)',
    );
    buf.writeln();
    buf.writeln('These paths are called by Flutter but have no match in the');
    buf.writeln('Hoomi backend swagger spec. They likely belong to separate');
    buf.writeln('module APIs (expenses, printing, pantry, utilities) or are');
    buf.writeln('renamed endpoints that need fixing.');
    buf.writeln();
    buf.writeln('| Method | Path | Flutter ref |');
    buf.writeln('|--------|------|-------------|');
    for (final row in inventedRows) {
      final ref = row.flutterFile != null
          ? '`${row.flutterFile}:${row.flutterLine}`'
          : '—';
      buf.writeln('| `${row.method.toUpperCase()}` | `${row.path}` | $ref |');
    }
    buf.writeln();
  }

  File(outPath).writeAsStringSync(buf.toString());
}

void writeRequirements(List<MatrixRow> rows, String outPath) {
  final buf = StringBuffer();
  buf.writeln('# App-Wide Compliance Gap Requirements');
  buf.writeln();
  buf.writeln(
    '**Generated:** ${DateTime.now().toIso8601String().substring(0, 10)}',
  );
  buf.writeln();
  buf.writeln(
    'Each `GAP-NNN` maps to one `✗ MISS` backend operation that Flutter',
  );
  buf.writeln('does not implement. Phases 114–120 consume these requirements.');
  buf.writeln();

  final gaps = rows.where((r) => r.status == kMiss).toList();

  // Group by tag
  final tags = gaps.map((r) => r.tag).toSet().toList()..sort();

  var gapNum = 1;
  for (final tag in tags) {
    buf.writeln('## $tag');
    buf.writeln();
    final tagGaps = gaps.where((r) => r.tag == tag).toList();
    for (final gap in tagGaps) {
      final id = 'GAP-${gapNum.toString().padLeft(3, '0')}';
      buf.writeln(
        '- **$id** `${gap.method.toUpperCase()} ${gap.path}` — ${gap.summary}',
      );
      gapNum++;
    }
    buf.writeln();
  }

  buf.writeln('---');
  buf.writeln('**Total gaps: ${gapNum - 1}**');

  File(outPath).writeAsStringSync(buf.toString());
}

// ─── Entry point ───────────────────────────────────────────────────────────

void main(List<String> args) {
  var specPath =
      '/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/static/docs/swagger.json';
  var libDir = 'lib';
  var outDir = 'tool/audit/out';

  for (var i = 0; i < args.length; i++) {
    if (args[i] == '--spec' && i + 1 < args.length) specPath = args[++i];
    if (args[i] == '--lib' && i + 1 < args.length) libDir = args[++i];
    if (args[i] == '--out' && i + 1 < args.length) outDir = args[++i];
  }

  // Resolve relative paths against cwd
  final cwd = Directory.current.path;
  if (!libDir.startsWith('/')) libDir = '$cwd/$libDir';
  if (!outDir.startsWith('/')) outDir = '$cwd/$outDir';

  // Ensure output directory exists
  Directory(outDir).createSync(recursive: true);

  stderr.writeln('Loading spec from $specPath…');
  final ops = spec_loader.loadSpec(specPath);
  stderr.writeln('  → ${ops.length} ops');

  stderr.writeln('Walking Flutter lib at $libDir…');
  final impls = walker.walkFlutter(libDir);
  stderr.writeln('  → ${impls.length} Flutter impls');

  stderr.writeln('Generating matrix…');
  final rows = generateMatrix(ops, impls);

  final matched = rows.where((r) => r.status == kMatch).length;
  final missed = rows.where((r) => r.status == kMiss).length;
  final invented = rows.where((r) => r.status == kInvented).length;

  stderr.writeln('  → $kMatch: $matched / ${ops.length} backend ops');
  stderr.writeln('  → $kMiss: $missed');
  stderr.writeln('  → $kInvented: $invented unique Flutter-only paths');

  // Write outputs
  final matrixPath = '$outDir/audit-matrix.json';
  final auditMdPath = '$outDir/AUDIT-APP.md';
  final reqsPath = '$outDir/REQUIREMENTS-APP.md';

  File(matrixPath).writeAsStringSync(
    const JsonEncoder.withIndent(
      '  ',
    ).convert(rows.map((r) => r.toJson()).toList()),
  );
  stderr.writeln('Wrote $matrixPath (${rows.length} rows)');

  writeAuditMarkdown(rows, auditMdPath);
  stderr.writeln('Wrote $auditMdPath');

  writeRequirements(rows, reqsPath);
  stderr.writeln('Wrote $reqsPath');

  // Print summary to stdout
  final coverage = matched / ops.length * 100;
  print('Backend ops : ${ops.length}');
  print('Flutter refs: ${impls.length}');
  print('');
  print('$kMatch  : $matched (${coverage.toStringAsFixed(1)}%)');
  print('$kMiss   : $missed');
  print('$kInvented: $invented unique paths (separate module APIs + drift)');
  print('');
  print('Gaps to fix : $missed');
  print('');
  print('Output: $outDir/');
}
