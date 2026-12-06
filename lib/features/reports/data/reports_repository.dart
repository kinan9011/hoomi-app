import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';

final reportsRepositoryProvider = Provider<ReportsRepository>(
  (ref) => ReportsRepository(ref.watch(dioProvider)),
);

class ReportsRepository {
  ReportsRepository(this._dio);

  final Dio _dio;

  Future<Uint8List> getInsurancePdf({
    List<String> locationIds = const [],
    List<String> tagIds = const [],
    bool insuredOnly = false,
    String? lang,
    CancelToken? cancelToken,
  }) async {
    // [lang] localizes headings and the date (en/de/ar, Arabic is RTL;
    // others fall back to English server-side). Location filters include
    // sub-locations.
    final queryParameters = <String, dynamic>{};
    if (lang != null && lang.isNotEmpty) queryParameters['lang'] = lang;
    if (locationIds.isNotEmpty) {
      queryParameters['location_id'] = locationIds.join(',');
    }
    if (tagIds.isNotEmpty) queryParameters['tag_id'] = tagIds.join(',');
    if (insuredOnly) queryParameters['insured_only'] = 'true';

    final resp = await _guard(
      () => _dio.get<List<int>>(
        '/api/v1/reporting/insurance',
        queryParameters: queryParameters,
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(resp.data!);
  }

  Future<Uint8List> getBomCsv({CancelToken? cancelToken}) async {
    final resp = await _guard(
      () => _dio.get<List<int>>(
        '/api/v1/reporting/bill-of-materials',
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(resp.data!);
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(error, error.stackTrace, '[ReportsRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) throw mapped;
      throw ApiErrorMapper.map(error);
    }
  }
}
