import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/items_api_paths.dart';
import '../../../core/api/server_config_provider.dart';
import '../models/shared_item.dart';

/// Repository for public shared-item views.
/// Uses a standalone unauthenticated [Dio] instance — no auth interceptors
/// are attached, so no Authorization header is sent (per D-08).
class SharedViewRepository {
  SharedViewRepository({required String baseUrl})
    : _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          headers: const {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
        ),
      );

  final Dio _dio;

  Future<List<SharedItem>> fetchSharedItems(
    String token, {
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.get<dynamic>(
      ItemsApiPaths.shared(token),
      cancelToken: cancelToken,
    );
    final data = response.data;
    if (data is List) {
      return data
          .map((e) => SharedItem.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    if (data is Map<String, dynamic> && data['items'] is List) {
      final items = data['items'] as List<dynamic>;
      return items
          .map((e) => SharedItem.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return const [];
  }
}

final sharedViewRepositoryProvider = Provider<SharedViewRepository>((ref) {
  final baseUrl = ref.watch(currentBaseUrlProvider);
  return SharedViewRepository(baseUrl: baseUrl);
});
