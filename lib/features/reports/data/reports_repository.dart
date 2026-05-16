import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';

final reportsRepositoryProvider = Provider<ReportsRepository>((ref) {
  return ReportsRepository(ref.read(dioProvider));
});

class ReportsRepository {
  ReportsRepository(this._dio);

  final Dio _dio;

  Future<Uint8List> getInsurancePdf({
    List<String> locationIds = const [],
    List<String> tagIds = const [],
    bool insuredOnly = false,
  }) =>
      throw UnimplementedError('stub');

  Future<Uint8List> getBomCsv() => throw UnimplementedError('stub');

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      final mapped = error.error;
      if (mapped is Exception) throw mapped;
      throw ApiErrorMapper.map(error);
    }
  }
}
