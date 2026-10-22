import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/auth_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/api/locations_api_paths.dart';
import '../../../core/api/migration_api_paths.dart';
import '../models/migration_models.dart';

final migrationRepositoryProvider = Provider<MigrationRepository>(
  (ref) => MigrationRepository(ref.watch(dioProvider)),
);

/// Hoomi-side calls of the import flows. Uses core paths only, so the
/// migration feature does not depend on the items, printing or locations
/// features.
class MigrationRepository {
  const MigrationRepository(this._dio);

  final Dio _dio;

  /// Backend default `max_file_upload`.
  static const int defaultMaxUploadBytes = 10 * 1024 * 1024;

  /// `POST /items/import` with the CSV as multipart field `csv`.
  Future<ItemsImportResult> importItemsCsv(
    Uint8List csv, {
    String filename = 'homebox.csv',
    CancelToken? cancelToken,
  }) async {
    final res = await _guard(
      () => _dio.post<Object?>(
        ItemsApiPaths.itemsImport,
        data: FormData.fromMap({
          'csv': MultipartFile.fromBytes(csv, filename: filename),
        }),
        options: Options(
          sendTimeout: const Duration(minutes: 5),
          receiveTimeout: const Duration(minutes: 5),
        ),
        cancelToken: cancelToken,
      ),
    );
    return ItemsImportResult.fromResponse(res.data);
  }

  /// Titles of the files already attached to [itemId] (empty on failure), so
  /// a re-run does not attach the same photo twice.
  Future<Set<String>> attachmentTitles(String itemId) async {
    try {
      final res = await _dio.get<Object?>(ItemsApiPaths.item(itemId));
      final data = res.data;
      final list = data is Map ? data['attachments'] : null;
      return {
        if (list is List)
          for (final a in list)
            if (a is Map && a['title'] is String) a['title'] as String,
      };
    } catch (_) {
      return <String>{};
    }
  }

  /// Same multipart body as the item form's uploads.
  Future<void> uploadAttachment(
    String itemId, {
    required Uint8List bytes,
    required String name,
    required String type,
    required bool primary,
    CancelToken? cancelToken,
  }) => _guard(
    () => _dio.post<Object?>(
      ItemsApiPaths.itemAttachments(itemId),
      data: FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: name),
        'name': name,
        'type': type,
        'primary': primary.toString(),
      }),
      options: Options(
        sendTimeout: const Duration(minutes: 3),
        receiveTimeout: const Duration(minutes: 3),
      ),
      cancelToken: cancelToken,
    ),
  );

  /// Server upload limit from `GET /status` (`maxUploadSizeMb`).
  Future<int> maxUploadBytes() async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(AuthApiPaths.status);
      final mb = res.data?['maxUploadSizeMb'];
      if (mb is num && mb > 0) return (mb * 1024 * 1024).toInt();
    } catch (_) {}
    return defaultMaxUploadBytes;
  }

  /// Existing Hoomi locations (id and name).
  Future<List<({String id, String name})>> locations() async {
    final res = await _guard(
      () => _dio.get<Object?>(LocationsApiPaths.locations),
    );
    final data = res.data;
    final list = data is Map ? data['items'] : data;
    return [
      if (list is List)
        for (final l in list)
          if (l is Map && l['id'] is String && l['name'] is String)
            (id: l['id'] as String, name: l['name'] as String),
    ];
  }

  /// Creates a top-level location for printing spools; returns its id.
  Future<String> createPrintingLocation(String name) async {
    final res = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        LocationsApiPaths.locations,
        data: {
          'name': name,
          'description': '',
          'parentId': null,
          'itemTypes': <String>[],
          'assignedModules': <String>['printing'],
        },
      ),
    );
    final id = res.data?['id'];
    if (id is! String) throw StateError('location create returned no id');
    return id;
  }

  /// `POST /printing/import/spoolman`.
  Future<ImportSummary> importSpoolman(
    List<Map<String, dynamic>> spools,
    Map<String, String> locationMap, {
    CancelToken? cancelToken,
  }) async {
    final res = await _guard(
      () => _dio.post<Object?>(
        MigrationApiPaths.printingImportSpoolman,
        data: {'spools': spools, 'location_map': locationMap},
        options: Options(
          sendTimeout: const Duration(minutes: 5),
          receiveTimeout: const Duration(minutes: 5),
        ),
        cancelToken: cancelToken,
      ),
    );
    final data = res.data;
    return data is Map
        ? ImportSummary.fromJson(Map<String, dynamic>.from(data))
        : const ImportSummary();
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      final mapped = error.error;
      if (mapped is Exception) throw mapped;
      throw ApiErrorMapper.map(error);
    }
  }
}
