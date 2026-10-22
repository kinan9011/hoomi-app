import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/migration/data/homebox_import_controller.dart';
import 'package:hoomi_app/features/migration/data/migration_repository.dart';
import 'package:hoomi_app/features/migration/models/migration_models.dart';

/// Answers Homebox calls from a path → response table.
class _FakeHomebox implements HttpClientAdapter {
  _FakeHomebox(this.routes);

  final Map<String, Object?> routes;
  final List<String> requests = [];
  final List<String?> auth = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options.uri.path);
    auth.add(options.headers['Authorization'] as String?);
    final hit = routes[options.uri.path];
    if (hit == null) {
      return ResponseBody.fromString(
        '{}',
        404,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      );
    }
    if (hit is List<int>) {
      return ResponseBody.fromBytes(hit, 200);
    }
    return ResponseBody.fromString(
      jsonEncode(hit),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _FakeRepo extends MigrationRepository {
  _FakeRepo({this.refs = const {}}) : super(Dio());

  final Map<String, String> refs;
  String? csv;
  final uploads = <String>[];
  final existing = <String>{};

  @override
  Future<ItemsImportResult> importItemsCsv(
    Uint8List csv, {
    String filename = 'homebox.csv',
    CancelToken? cancelToken,
  }) async {
    this.csv = utf8.decode(csv);
    return ItemsImportResult(count: refs.length, refs: refs);
  }

  @override
  Future<Set<String>> attachmentTitles(String itemId) async => {...existing};

  @override
  Future<int> maxUploadBytes() async => 10;

  @override
  Future<void> uploadAttachment(
    String itemId, {
    required Uint8List bytes,
    required String name,
    required String type,
    required bool primary,
    CancelToken? cancelToken,
  }) async {
    uploads.add('$itemId:$name:$type:$primary');
  }
}

Map<String, Object?> _entitiesServer() => {
  '/api/v1/entities': {
    'items': [
      {'id': 'i1', 'name': 'Drill'},
      {
        'id': 'loc',
        'name': 'Garage',
        'entityType': {'isLocation': true},
      },
    ],
    'total': 2,
  },
  '/api/v1/entities/tree': [
    {'id': 'loc', 'name': 'Garage', 'type': 'location'},
  ],
  '/api/v1/tags': [
    {'id': 't', 'name': 'Tools'},
  ],
  '/api/v1/entities/i1': {
    'id': 'i1',
    'name': 'Drill',
    'parent': {'id': 'loc', 'name': 'Garage'},
    'attachments': [
      {'id': 'a1', 'type': 'photo', 'primary': true, 'title': 'front.jpg'},
      {'id': 'a2', 'type': 'manual', 'title': 'big.pdf'},
      {'id': 'a3', 'type': 'receipt', 'title': 'gone.pdf'},
    ],
  },
  '/api/v1/entities/i1/attachments/a1': [1, 2, 3],
  '/api/v1/entities/i1/attachments/a2': List<int>.filled(50, 7),
};

HomeboxImportController _controller(_FakeRepo repo, _FakeHomebox adapter) {
  return HomeboxImportController(
    repository: repo,
    sourceDio: () => Dio()..httpClientAdapter = adapter,
  );
}

void main() {
  test(
    'live import: reads entities, imports, copies files, lists failures',
    () async {
      final adapter = _FakeHomebox(_entitiesServer());
      final repo = _FakeRepo(refs: {'homebox:i1': 'hoomi-1'});
      final c = _controller(repo, adapter);
      addTearDown(c.dispose);

      await c.importLive(
        'http://10.0.0.5:7745',
        const HomeboxLogin.token('abc'),
      );

      expect(c.state.phase, MigrationPhase.done);
      expect(c.state.importedItems, 1);
      expect(repo.csv, contains('homebox:i1'));
      expect(repo.csv, contains('Garage'));
      expect(repo.csv, isNot(contains('"Garage",')));
      expect(adapter.auth.whereType<String>().toSet(), {'Bearer abc'});
      // Uploaded: the photo. The 50 byte manual exceeds the 10 byte limit and
      // the receipt 404s; both are listed, not fatal.
      expect(repo.uploads, ['hoomi-1:front.jpg:photo:true']);
      expect(c.state.filesTotal, 3);
      expect(c.state.filesDone, 3);
      expect(c.state.failures.map((f) => f.fileName).toSet(), {
        'big.pdf',
        'gone.pdf',
      });
    },
  );

  test('already attached files are not uploaded again', () async {
    final adapter = _FakeHomebox(_entitiesServer());
    final repo = _FakeRepo(refs: {'homebox:i1': 'hoomi-1'})
      ..existing.add('front.jpg');
    final c = _controller(repo, adapter);
    addTearDown(c.dispose);
    await c.importLive('http://h', const HomeboxLogin.token('abc'));
    expect(repo.uploads, isEmpty);
  });

  test('server without refs imports items but skips files', () async {
    final adapter = _FakeHomebox(_entitiesServer());
    final repo = _FakeRepo();
    final c = _controller(repo, adapter);
    addTearDown(c.dispose);
    await c.importLive('http://h', const HomeboxLogin.token('abc'));
    expect(c.state.phase, MigrationPhase.done);
    expect(c.state.filesUnavailable, isTrue);
    expect(repo.uploads, isEmpty);
  });

  test('falls back to the legacy items API', () async {
    final adapter = _FakeHomebox({
      '/api/v1/items': {
        'items': [
          {'id': 'x', 'name': 'Whisk'},
        ],
        'total': 1,
      },
      '/api/v1/locations/tree': [
        {'id': 'k', 'name': 'Kitchen'},
      ],
      '/api/v1/items/x': {
        'id': 'x',
        'name': 'Whisk',
        'location': {'id': 'k', 'name': 'Kitchen'},
        'labels': [
          {'id': 'l', 'name': 'Cooking'},
        ],
      },
    });
    final repo = _FakeRepo(refs: {'homebox:x': 'h-x'});
    final c = _controller(repo, adapter);
    addTearDown(c.dispose);
    await c.importLive('http://h', const HomeboxLogin.token('abc'));
    expect(c.state.phase, MigrationPhase.done);
    expect(repo.csv, contains('Kitchen'));
    expect(repo.csv, contains('Cooking'));
    expect(adapter.requests, contains('/api/v1/items/x'));
  });

  test('a rejected token fails with unauthorized', () async {
    final adapter = _FakeHomebox({});
    final dio = Dio()..httpClientAdapter = _Always(401);
    final c = HomeboxImportController(
      repository: _FakeRepo(),
      sourceDio: () => dio,
    );
    addTearDown(c.dispose);
    await c.importLive('http://h', const HomeboxLogin.token('bad'));
    expect(c.state.phase, MigrationPhase.failed);
    expect(c.state.error, MigrationError.unauthorized);
    expect(adapter.requests, isEmpty);
  });

  test('an unreachable server fails with unreachable', () async {
    final dio = Dio()..httpClientAdapter = _Refuse();
    final c = HomeboxImportController(
      repository: _FakeRepo(),
      sourceDio: () => dio,
    );
    addTearDown(c.dispose);
    await c.importLive('http://h', const HomeboxLogin.token('x'));
    expect(c.state.error, MigrationError.unreachable);
  });

  test('file import posts the bytes and reports the count', () async {
    final repo = _FakeRepo(refs: {'a': '1', 'b': '2'});
    final c = _controller(repo, _FakeHomebox({}));
    addTearDown(c.dispose);
    await c.importFile(Uint8List.fromList(utf8.encode('HB.name\nx')));
    expect(c.state.phase, MigrationPhase.done);
    expect(c.state.importedItems, 2);
    await c.importFile(Uint8List(0));
    expect(c.state.error, MigrationError.fileRead);
  });
}

class _Always implements HttpClientAdapter {
  _Always(this.code);
  final int code;
  @override
  Future<ResponseBody> fetch(
    RequestOptions o,
    Stream<Uint8List>? s,
    Future<void>? c,
  ) async => ResponseBody.fromString('{}', code);
  @override
  void close({bool force = false}) {}
}

class _Refuse implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions o,
    Stream<Uint8List>? s,
    Future<void>? c,
  ) async =>
      throw DioException.connectionError(requestOptions: o, reason: 'refused');
  @override
  void close({bool force = false}) {}
}
