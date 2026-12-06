import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/items_api_paths.dart';

final searchRepositoryProvider = Provider<SearchRepository>(
  (ref) => SearchRepository(ref.watch(dioProvider)),
);

/// One typed hit of `GET /api/v1/search` (SN7).
///
/// [kind] is `item`, `location`, `tag`, `maintenance` or a module kind such
/// as `pantry.food`, `wardrobe.item`, `utilities.meter`. [id] is the id the
/// kind's detail route takes (wardrobe: the host item id; maintenance: the
/// entry id). [parentId] is the owner's id where the hit has one: the item
/// on `maintenance` hits, the meter on `utilities.contract` hits.
@immutable
class SearchHit {
  const SearchHit({
    required this.kind,
    required this.id,
    required this.title,
    this.subtitle = '',
    this.parentId,
  });

  factory SearchHit.fromJson(Map<String, dynamic> json) => SearchHit(
    kind: json['kind'] as String? ?? '',
    id: json['id'] as String? ?? '',
    title: json['title'] as String? ?? '',
    subtitle: json['subtitle'] as String? ?? '',
    parentId: switch (json['parentId']) {
      final String id when id.isNotEmpty => id,
      _ => null,
    },
  );

  final String kind;
  final String id;
  final String title;
  final String subtitle;
  final String? parentId;
}

/// The server's global search: one call across every module the user may
/// use in the active collection (X-Tenant).
class SearchRepository {
  const SearchRepository(this._dio);

  final Dio _dio;

  /// Hits grouped by kind (core kinds first). The server shares [limit]
  /// round-robin between kinds (max 100). [kinds] restricts the search to
  /// those hit kinds (a server without the filter searches everything).
  Future<List<SearchHit>> search(
    String q, {
    int limit = 100,
    Set<String> kinds = const {},
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/search',
        queryParameters: {
          'q': q,
          'limit': limit,
          if (kinds.isNotEmpty) 'kinds': kinds.join(','),
        },
        cancelToken: cancelToken,
      ),
    );
    return (response.data ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(SearchHit.fromJson)
        .where((h) => h.id.isNotEmpty)
        .toList(growable: false);
  }

  /// The item a maintenance entry belongs to (`GET /maintenance/{id}`), for
  /// hits from a server that sends no `parentId`.
  Future<String?> maintenanceItemId(String entryId) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(ItemsApiPaths.maintenance(entryId)),
    );
    final itemId = response.data?['itemId'];
    return itemId is String && itemId.isNotEmpty ? itemId : null;
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) rethrow;
      throw ApiErrorMapper.map(e);
    }
  }
}
