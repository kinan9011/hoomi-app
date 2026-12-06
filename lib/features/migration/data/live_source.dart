import 'dart:convert';

import 'package:dio/dio.dart';

import '../models/migration_models.dart';
import 'migration_repository.dart';
import 'source_error.dart';

/// Everything a source needs for one run. [dio] must not be the app's Dio.
class SourceCtx {
  const SourceCtx({
    required this.dio,
    required this.base,
    required this.key,
    required this.cancel,
    this.progress,
    this.modules = const {},
  });

  final Dio dio;

  /// Server root without a trailing slash, `/api` or `/api/v1`.
  final String base;

  /// API key / token the user pasted.
  final String key;
  final CancelToken cancel;

  /// (done, total) of the current step.
  final void Function(int done, int total)? progress;

  /// Usable Hoomi module ids; a source skips what its module can't take.
  final Set<String> modules;
}

/// One service: [read] it, show [counts], then [write] into Hoomi.
abstract interface class LiveSource {
  Future<Object> read(SourceCtx ctx);

  Map<LiveKind, int> counts(Object data);

  Future<ImportSummary> write(
    Object data,
    MigrationRepository repo,
    SourceCtx ctx,
  );
}

/// `GET {base}{path}` on the user's server as decoded JSON. Failures become
/// [SourceException]; a body sent with the wrong content type is still parsed.
Future<Object?> sourceGet(
  SourceCtx ctx,
  String path, {
  Map<String, Object?>? query,
  Map<String, String>? headers,
}) async {
  try {
    final res = await ctx.dio.get<Object?>(
      '${ctx.base}$path',
      queryParameters: query,
      options: Options(headers: {'Accept': 'application/json', ...?headers}),
      cancelToken: ctx.cancel,
    );
    return _decode(res.data);
  } on DioException catch (e) {
    if (e.type == DioExceptionType.cancel) rethrow;
    throw SourceException.fromDio(e);
  }
}

/// Like [sourceGet] for an absolute [url] (pagination links, images).
Future<Object?> sourceGetUrl(
  SourceCtx ctx,
  String url, {
  Map<String, String>? headers,
}) async {
  try {
    final res = await ctx.dio.get<Object?>(
      url,
      options: Options(headers: {'Accept': 'application/json', ...?headers}),
      cancelToken: ctx.cancel,
    );
    return _decode(res.data);
  } on DioException catch (e) {
    if (e.type == DioExceptionType.cancel) rethrow;
    throw SourceException.fromDio(e);
  }
}

Object? _decode(Object? data) {
  if (data is String) {
    try {
      return jsonDecode(data);
    } on FormatException {
      throw const SourceException(SourceErrorKind.notRecognised);
    }
  }
  return data;
}

/// "Bearer x" for a pasted token, whether or not it already has the prefix.
String bearerHeader(String token) {
  final t = token.trim();
  return t.toLowerCase().startsWith('bearer ') ? t : 'Bearer $t';
}

/// `yyyy-MM-dd`, the date format of Hoomi's create bodies.
String isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';
