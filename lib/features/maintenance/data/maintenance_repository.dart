import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../items/models/item_models.dart';

/// Lightweight page wrapper for paginated maintenance results.
/// Plain Dart class (not Freezed) to avoid build_runner dependency.
class MaintenancePage {
  const MaintenancePage({
    this.items = const [],
    this.total = 0,
    this.page = 1,
    this.pageSize = 25,
  });

  factory MaintenancePage.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    final List<MaintenanceEntrySummary> items;
    if (rawItems is List) {
      items = rawItems
          .whereType<Map<String, dynamic>>()
          .map(MaintenanceEntrySummary.fromJson)
          .toList(growable: false);
    } else {
      items = const [];
    }
    return MaintenancePage(
      items: items,
      total: (json['total'] as num?)?.toInt() ?? 0,
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 25,
    );
  }

  final List<MaintenanceEntrySummary> items;
  final int total;
  final int page;
  final int pageSize;
}

final maintenanceRepositoryProvider = Provider<MaintenanceRepository>((ref) {
  return MaintenanceRepository(ref.read(dioProvider));
});

class MaintenanceRepository {
  const MaintenanceRepository(this._dio);

  final Dio _dio;

  Future<MaintenancePage> fetchMaintenance({
    required String status,
    int page = 1,
    int pageSize = 25,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/maintenance',
        queryParameters: {'status': status, 'page': page, 'pageSize': pageSize},
      ),
    );
    return MaintenancePage.fromJson(response.data ?? const {});
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }
      throw ApiErrorMapper.map(error);
    }
  }
}
