import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../core/api/migration_api_paths.dart';
import 'concurrency.dart';
import 'homebox_csv.dart';
import 'source_error.dart';

/// Everything read from a live Homebox server.
class HomeboxSnapshot {
  const HomeboxSnapshot({
    required this.api,
    required this.items,
    required this.locations,
    required this.tagNames,
    required this.warnings,
  });

  final HomeboxApi api;

  /// Item details (locations of the entities API already filtered out).
  final List<Map<String, dynamic>> items;
  final HomeboxLocationIndex locations;
  final Map<String, String> tagNames;

  /// Items whose detail call failed; their list summary was used instead.
  final List<String> warnings;
}

/// Plain HTTP client for the user's own Homebox server.
///
/// [dio] must NOT be the app's Dio: it carries no Hoomi auth, group header or
/// certificate pinning, so Hoomi credentials never reach the user's server.
class HomeboxClient {
  HomeboxClient({required Dio dio, required String baseUrl, String? authHeader})
    : _dio = dio,
      _base = baseUrl,
      _auth = authHeader;

  final Dio _dio;
  final String _base;
  String? _auth;

  static const int pageSize = 100;
  static const int detailConcurrency = 4;

  /// `Authorization` value for a pasted API key or token.
  static String bearer(String token) {
    final t = token.trim();
    return t.toLowerCase().startsWith('bearer ') ? t : 'Bearer $t';
  }

  void useToken(String token) => _auth = bearer(token);

  Options get _options =>
      Options(headers: {'Accept': 'application/json', 'Authorization': ?_auth});

  /// `POST /api/v1/users/login`; keeps the returned token for later calls.
  Future<void> login(String username, String password) async {
    final res = await _guard(
      () => _dio.post<Object?>(
        '$_base${MigrationApiPaths.homeboxLogin}',
        data: {
          'username': username,
          'password': password,
          'stayLoggedIn': false,
        },
        options: Options(headers: {'Accept': 'application/json'}),
      ),
    );
    final data = res.data;
    final token = data is Map ? data['token'] : null;
    if (token is! String || token.isEmpty) {
      throw const SourceException(SourceErrorKind.notRecognised);
    }
    useToken(token);
  }

  /// Which API generation answers: entities (v0.26+) or legacy items.
  Future<HomeboxApi> probe() async {
    try {
      final res = await _get(
        MigrationApiPaths.homeboxEntities,
        query: {'page': 1, 'pageSize': 1},
      );
      if (res.data is Map && (res.data as Map).containsKey('items')) {
        return HomeboxApi.entities;
      }
    } on SourceException catch (e) {
      if (e.kind != SourceErrorKind.notFound &&
          e.kind != SourceErrorKind.other) {
        rethrow;
      }
    }
    final res = await _get(
      MigrationApiPaths.homeboxItems,
      query: {'page': 1, 'pageSize': 1},
    );
    final data = res.data;
    if (data is! Map || !data.containsKey('items')) {
      throw const SourceException(SourceErrorKind.notRecognised);
    }
    return HomeboxApi.items;
  }

  /// Reads the whole inventory. [onProgress] reports item details fetched
  /// (done, total); [onItem] the name being read.
  Future<HomeboxSnapshot> fetchSnapshot({
    void Function(int done, int total)? onProgress,
    void Function(String name)? onItem,
  }) async {
    final api = await probe();
    final entities = api == HomeboxApi.entities;

    final tree = await _tryGet(
      entities
          ? MigrationApiPaths.homeboxEntitiesTree
          : MigrationApiPaths.homeboxLocationsTree,
      query: {'withItems': false},
    );
    final locations = HomeboxLocationIndex.fromTree(tree);

    final tagNames = <String, String>{};
    final tags =
        await _tryGet(
          entities
              ? MigrationApiPaths.homeboxTags
              : MigrationApiPaths.homeboxLabels,
        ) ??
        await _tryGet(
          entities
              ? MigrationApiPaths.homeboxLabels
              : MigrationApiPaths.homeboxTags,
        );
    if (tags is List) {
      for (final t in tags) {
        if (t is Map && t['id'] != null && t['name'] != null) {
          tagNames['${t['id']}'] = '${t['name']}';
        }
      }
    }

    final summaries = await _listAll(
      entities
          ? MigrationApiPaths.homeboxEntities
          : MigrationApiPaths.homeboxItems,
    );
    final todo = [
      for (final s in summaries)
        if (!isHomeboxLocation(s) && '${s['id'] ?? ''}'.isNotEmpty) s,
    ];

    var done = 0;
    final warnings = <String>[];
    onProgress?.call(0, todo.length);
    final details =
        await mapConcurrent<Map<String, dynamic>, Map<String, dynamic>>(
          todo,
          detailConcurrency,
          (summary, _) async {
            final id = '${summary['id']}';
            Map<String, dynamic> result = summary;
            try {
              final res = await _get(
                entities
                    ? MigrationApiPaths.homeboxEntity(id)
                    : MigrationApiPaths.homeboxItem(id),
              );
              final data = res.data;
              if (data is Map) result = Map<String, dynamic>.from(data);
            } on SourceException catch (e) {
              // A dead server or bad token is fatal; one bad item is not.
              if (e.kind == SourceErrorKind.unauthorized ||
                  e.kind == SourceErrorKind.unreachable) {
                rethrow;
              }
              warnings.add('${summary['name'] ?? id}');
            }
            onItem?.call('${result['name'] ?? ''}');
            onProgress?.call(++done, todo.length);
            return result;
          },
        );

    return HomeboxSnapshot(
      api: api,
      items: details,
      locations: locations,
      tagNames: tagNames,
      warnings: warnings,
    );
  }

  /// Downloads one attachment file.
  Future<Uint8List> downloadAttachment(
    HomeboxApi api,
    String itemId,
    String attachmentId,
  ) async {
    final path = api == HomeboxApi.entities
        ? MigrationApiPaths.homeboxEntityAttachment(itemId, attachmentId)
        : MigrationApiPaths.homeboxItemAttachment(itemId, attachmentId);
    final res = await _guard(
      () => _dio.get<List<int>>(
        '$_base$path',
        options: Options(
          responseType: ResponseType.bytes,
          headers: {'Authorization': ?_auth},
          receiveTimeout: const Duration(minutes: 3),
        ),
      ),
    );
    return Uint8List.fromList(res.data ?? const []);
  }

  // ── internals ──

  Future<List<Map<String, dynamic>>> _listAll(String path) async {
    final out = <Map<String, dynamic>>[];
    for (var page = 1; page < 10000; page++) {
      final res = await _get(path, query: {'page': page, 'pageSize': pageSize});
      final data = res.data;
      final items = data is Map ? data['items'] : data;
      if (items is! List || items.isEmpty) break;
      out.addAll(
        items.whereType<Map>().map((m) => Map<String, dynamic>.from(m)),
      );
      final total = data is Map ? data['total'] : null;
      if (total is num && out.length >= total) break;
      if (items.length < pageSize && total is! num) break;
    }
    return out;
  }

  Future<Response<Object?>> _get(String path, {Map<String, Object?>? query}) {
    return _guard(
      () => _dio.get<Object?>(
        '$_base$path',
        queryParameters: query,
        options: _options,
      ),
    );
  }

  /// Body of [path], or null when the server doesn't have it.
  Future<Object?> _tryGet(String path, {Map<String, Object?>? query}) async {
    try {
      return (await _get(path, query: query)).data;
    } on SourceException catch (e) {
      if (e.kind == SourceErrorKind.unauthorized ||
          e.kind == SourceErrorKind.unreachable) {
        rethrow;
      }
      return null;
    }
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw SourceException.fromDio(e);
    }
  }
}
