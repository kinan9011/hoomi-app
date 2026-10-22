import 'package:dio/dio.dart';

import '../../../core/api/migration_api_paths.dart';
import 'source_error.dart';
import 'spoolman_import.dart';

/// Plain HTTP client for the user's own Spoolman server (no auth). [dio] must
/// not be the app's Dio.
class SpoolmanClient {
  SpoolmanClient({required Dio dio, required String baseUrl})
    : _dio = dio,
      _base = baseUrl;

  final Dio _dio;
  final String _base;

  /// `GET /api/v1/export/spools?fmt=json`.
  Future<List<Map<String, dynamic>>> exportSpools() async {
    final Response<Object?> res;
    try {
      res = await _dio.get<Object?>(
        '$_base${MigrationApiPaths.spoolmanExportSpools}',
        queryParameters: {'fmt': 'json'},
        options: Options(headers: {'Accept': 'application/json'}),
      );
    } on DioException catch (e) {
      throw SourceException.fromDio(e);
    }
    try {
      return spoolmanSpoolsFrom(res.data);
    } on FormatException {
      throw const SourceException(SourceErrorKind.notRecognised);
    }
  }
}
