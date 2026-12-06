// ignore_for_file: avoid_print  -- CLI script, stdout is its output.
// tool/audit/walk_flutter.dart
//
// Walks lib/ and extracts Flutter API path coverage.
//
// Two extraction strategies:
//   1. Static path constants from lib/core/api/*_api_paths.dart
//   2. Inline Dio calls in lib/features/**/data/*_repository.dart
//
// Usage:
//   dart run tool/audit/walk_flutter.dart [--lib <lib-dir>] [--output <out.json>]
//
// Writes to stdout unless --output is given.

import 'dart:convert';
import 'dart:io';

/// A Flutter-side endpoint reference extracted from source.
class FlutterImpl {
  final String normalizedPath; // e.g. /api/v1/items/{id}
  final String? method; // 'get' | 'post' | etc., null if from path constant
  final String filePath;
  final int line;
  final String raw; // original string in source

  const FlutterImpl({
    required this.normalizedPath,
    this.method,
    required this.filePath,
    required this.line,
    required this.raw,
  });

  Map<String, dynamic> toJson() => {
    'normalizedPath': normalizedPath,
    if (method != null) 'method': method,
    'filePath': filePath,
    'line': line,
    'raw': raw,
  };
}

// ─── Path normalisation ────────────────────────────────────────────────────

/// Normalise a raw path string so swagger and Flutter paths can be compared.
///
/// Rules:
/// - Trim whitespace and surrounding quotes
/// - Strip trailing slash
/// - Replace Dart interpolations (`$id`, `$varName`, `${expr}`) with `{id}`
/// - Replace swagger-style `{any_param_name}` with `{id}`
/// - Prepend `/api` if the path starts with `/v1/` (swagger base)
String normalizePath(String raw) {
  var s = raw.trim();
  // Strip surrounding quotes
  if ((s.startsWith("'") && s.endsWith("'")) ||
      (s.startsWith('"') && s.endsWith('"'))) {
    s = s.substring(1, s.length - 1);
  }
  // Dart interpolation: replace $id, ${id}, ${expr} with {id}
  s = s.replaceAllMapped(RegExp(r'\$\{[^}]+\}'), (_) => '{id}');
  s = s.replaceAllMapped(RegExp(r'\$(\w+)'), (_) => '{id}');
  // Swagger-style named path params
  s = s.replaceAllMapped(RegExp(r'\{[^}]+\}'), (_) => '{id}');
  // Strip trailing slash
  if (s.endsWith('/') && s.length > 1) s = s.substring(0, s.length - 1);
  return s;
}

// ─── Strategy 1: static path constants ────────────────────────────────────

/// Match: static const String foo = '/api/v1/...'
final _constPathRe = RegExp(
  r'''static\s+const\s+String\s+\w+\s*=\s*'(/api/v1/[^']+)'|static\s+const\s+String\s+\w+\s*=\s*"(/api/v1/[^"]+)"''',
);

/// Match: static String foo(…) => '/api/v1/...$id...'
final _methodPathRe = RegExp(
  r'''(?:=>\s*|return\s+)'(/api/v1/[^']*(?:\$\{?[^}']+\}?[^']*)*)'|(?:=>\s*|return\s+)"(/api/v1/[^"]*(?:\$\{?[^}"]+\}?[^"]*)*)"''',
);

List<FlutterImpl> extractPathConstants(File file) {
  final results = <FlutterImpl>[];
  final lines = file.readAsLinesSync();
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    // static const
    for (final m in _constPathRe.allMatches(line)) {
      final raw = (m.group(1) ?? m.group(2))!;
      results.add(
        FlutterImpl(
          normalizedPath: normalizePath(raw),
          filePath: file.path,
          line: i + 1,
          raw: raw,
        ),
      );
    }
    // static String method
    for (final m in _methodPathRe.allMatches(line)) {
      final raw = (m.group(1) ?? m.group(2))!;
      results.add(
        FlutterImpl(
          normalizedPath: normalizePath(raw),
          filePath: file.path,
          line: i + 1,
          raw: raw,
        ),
      );
    }
  }
  return results;
}

// ─── Strategy 2: inline Dio calls ─────────────────────────────────────────

/// Match: _dio.get('/api/v1/...'), _dio.post('/api/v1/...'), etc.
final _dioCallRe = RegExp(
  r'''_dio\.(get|post|put|patch|delete)<[^>]*>\s*\(\s*'(/api/v1/[^']*)'|_dio\.(get|post|put|patch|delete)<[^>]*>\s*\(\s*"(/api/v1/[^"]*)"''',
  dotAll: true,
);

/// Also match multi-line: method on previous line, path on next
final _dioMethodRe = RegExp(r'''_dio\.(get|post|put|patch|delete)''');
final _barePathRe = RegExp(r'''^\s*'(/api/v1/[^']*)'|^\s*"(/api/v1/[^"]*)"''');

List<FlutterImpl> extractDioCalls(File file) {
  final results = <FlutterImpl>[];
  final lines = file.readAsLinesSync();

  // Single-line extraction
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    for (final m in _dioCallRe.allMatches(line)) {
      final method = (m.group(1) ?? m.group(3))!.toLowerCase();
      final raw = (m.group(2) ?? m.group(4))!;
      results.add(
        FlutterImpl(
          normalizedPath: normalizePath(raw),
          method: method,
          filePath: file.path,
          line: i + 1,
          raw: raw,
        ),
      );
    }
  }

  // Multi-line: _dio.METHOD(\n  '/api/v1/...',
  for (var i = 0; i < lines.length - 1; i++) {
    final mMethod = _dioMethodRe.firstMatch(lines[i]);
    if (mMethod != null) {
      final method = mMethod.group(1)!.toLowerCase();
      // Look in next 1-2 lines for the path
      for (final nextLine in lines.skip(i + 1).take(2)) {
        final mPath = _barePathRe.firstMatch(nextLine);
        if (mPath != null) {
          final raw = (mPath.group(1) ?? mPath.group(2))!;
          // Avoid duplicates (same line already caught by single-line pass)
          final normalized = normalizePath(raw);
          final alreadyFound = results.any(
            (r) =>
                r.normalizedPath == normalized &&
                r.method == method &&
                r.filePath == file.path &&
                r.line == i + 1,
          );
          if (!alreadyFound) {
            results.add(
              FlutterImpl(
                normalizedPath: normalized,
                method: method,
                filePath: file.path,
                line: i + 1,
                raw: raw,
              ),
            );
          }
          break;
        }
      }
    }
  }

  return results;
}

// ─── Main walker ───────────────────────────────────────────────────────────

List<FlutterImpl> walkFlutter(String libDir) {
  final results = <FlutterImpl>[];
  final dir = Directory(libDir);
  if (!dir.existsSync()) {
    stderr.writeln('Error: lib dir not found: $libDir');
    exit(1);
  }

  for (final entity in dir.listSync(recursive: true, followLinks: false)) {
    if (entity is! File || !entity.path.endsWith('.dart')) continue;

    final relPath = entity.path;

    // Strategy 1: api_paths files
    if (relPath.contains('/core/api/') && relPath.endsWith('_paths.dart')) {
      results.addAll(extractPathConstants(entity));
      continue;
    }

    // Strategy 2: repository files
    if (relPath.contains('/data/') && relPath.endsWith('_repository.dart')) {
      results.addAll(extractDioCalls(entity));
      continue;
    }

    // Strategy 2 also: other data files that might have inline paths
    if (relPath.endsWith('_repository.dart')) {
      results.addAll(extractDioCalls(entity));
    }
  }

  // Deduplicate by (normalizedPath, method, filePath, line)
  final seen = <String>{};
  return results.where((r) {
    final key = '${r.normalizedPath}|${r.method}|${r.filePath}|${r.line}';
    return seen.add(key);
  }).toList();
}

void main(List<String> args) {
  var libDir = 'lib';
  String? outputPath;

  for (var i = 0; i < args.length; i++) {
    if (args[i] == '--lib' && i + 1 < args.length) libDir = args[++i];
    if (args[i] == '--output' && i + 1 < args.length) outputPath = args[++i];
  }

  // Resolve relative to cwd
  if (!libDir.startsWith('/')) {
    libDir = '${Directory.current.path}/$libDir';
  }

  final impls = walkFlutter(libDir);
  final json = const JsonEncoder.withIndent(
    '  ',
  ).convert(impls.map((i) => i.toJson()).toList());

  if (outputPath != null) {
    File(outputPath).writeAsStringSync(json);
    stderr.writeln('Wrote ${impls.length} Flutter impls to $outputPath');
  } else {
    print(json);
  }

  stderr.writeln('Found ${impls.length} Flutter path references in $libDir');
}
