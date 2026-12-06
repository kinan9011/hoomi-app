// ignore_for_file: avoid_print  -- CLI script, stdout is its output.
// tool/audit/load_spec.dart
//
// Reads a Swagger v2.0 JSON spec and emits a JSON list of AuditOp objects.
//
// Usage:
//   dart run tool/audit/load_spec.dart <path-to-swagger.json> [--output <out.json>]
//
// Writes to stdout unless --output is given.

import 'dart:convert';
import 'dart:io';

/// A single backend operation extracted from the Swagger spec.
class AuditOp {
  final String path;
  final String method;
  final String tag;
  final String summary;
  final String? requestSchema;
  final String? responseSchema;

  const AuditOp({
    required this.path,
    required this.method,
    required this.tag,
    required this.summary,
    this.requestSchema,
    this.responseSchema,
  });

  Map<String, dynamic> toJson() => {
    'path': path,
    'method': method,
    'tag': tag,
    'summary': summary,
    if (requestSchema != null) 'requestSchema': requestSchema,
    if (responseSchema != null) 'responseSchema': responseSchema,
  };
}

List<AuditOp> loadSpec(String specPath) {
  final file = File(specPath);
  if (!file.existsSync()) {
    stderr.writeln('Error: spec file not found: $specPath');
    exit(1);
  }

  final Map<String, dynamic> spec =
      jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;

  final Map<String, dynamic> paths =
      (spec['paths'] as Map<String, dynamic>?) ?? {};

  final ops = <AuditOp>[];
  const httpMethods = {'get', 'post', 'put', 'patch', 'delete'};

  for (final entry in paths.entries) {
    final swaggerPath = entry.key; // e.g. /v1/items/{item_id}
    // Normalize: swagger paths start with /v1/; Flutter uses /api/v1/
    final path = '/api$swaggerPath';
    final methods = entry.value as Map<String, dynamic>;

    for (final mEntry in methods.entries) {
      final method = mEntry.key.toLowerCase();
      if (!httpMethods.contains(method)) continue;

      final op = mEntry.value as Map<String, dynamic>;

      // Tag: use first tag or 'untagged'
      final tags = (op['tags'] as List<dynamic>?) ?? [];
      final tag = tags.isNotEmpty ? tags.first as String : 'untagged';

      final summary = (op['summary'] as String?) ?? '';

      // Request schema: look in parameters for body param
      String? requestSchema;
      final parameters = (op['parameters'] as List<dynamic>?) ?? [];
      for (final param in parameters) {
        final p = param as Map<String, dynamic>;
        if (p['in'] == 'body') {
          requestSchema = _extractRef(p['schema']);
          break;
        }
      }

      // Response schema: look at 200/201 response
      String? responseSchema;
      final responses = (op['responses'] as Map<String, dynamic>?) ?? {};
      for (final code in ['200', '201']) {
        if (responses.containsKey(code)) {
          final resp = responses[code] as Map<String, dynamic>;
          final schema = resp['schema'] as Map<String, dynamic>?;
          if (schema != null) {
            responseSchema = _extractRef(schema);
            break;
          }
        }
      }

      ops.add(
        AuditOp(
          path: path,
          method: method,
          tag: tag,
          summary: summary,
          requestSchema: requestSchema,
          responseSchema: responseSchema,
        ),
      );
    }
  }

  return ops;
}

/// Extract definition name from a `$ref` like `#/definitions/v1.ItemOut`
/// or from an array schema `{type: array, items: {$ref: ...}}`.
String? _extractRef(dynamic schema) {
  if (schema == null) return null;
  if (schema is Map<String, dynamic>) {
    if (schema.containsKey(r'$ref')) {
      final ref = schema[r'$ref'] as String;
      // '#/definitions/v1.ItemOut' → 'v1.ItemOut'
      return ref.split('/').last;
    }
    if (schema['type'] == 'array') {
      return _extractRef(schema['items']);
    }
  }
  return null;
}

void main(List<String> args) {
  if (args.isEmpty) {
    stderr.writeln(
      'Usage: dart run tool/audit/load_spec.dart <swagger.json> [--output <out.json>]',
    );
    exit(1);
  }

  final specPath = args[0];
  String? outputPath;
  for (var i = 1; i < args.length - 1; i++) {
    if (args[i] == '--output') outputPath = args[i + 1];
  }

  final ops = loadSpec(specPath);
  final json = const JsonEncoder.withIndent(
    '  ',
  ).convert(ops.map((o) => o.toJson()).toList());

  if (outputPath != null) {
    File(outputPath).writeAsStringSync(json);
    stderr.writeln('Wrote ${ops.length} ops to $outputPath');
  } else {
    print(json);
  }

  stderr.writeln('Loaded ${ops.length} ops from $specPath');
}
