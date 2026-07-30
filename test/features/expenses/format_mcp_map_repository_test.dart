// Phase 111 — API-14, API-15, API-16 repository tests.

import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

/// Repository + binary adapter for Phase 111 endpoints.
void main() {
  late Phase111Adapter adapter;
  late ExpensesRepository repo;

  setUp(() {
    adapter = Phase111Adapter();
    final dio = Dio(BaseOptions(baseUrl: 'https://test.local'))
      ..httpClientAdapter = adapter;
    repo = ExpensesRepository(dio);
  });

  group('Format preferences (API-14)', () {
    test('fetchFormatPreferences GETs /settings/format', () async {
      adapter.onGet = (_) => {
        'dateFormat': 'yyyy-MM-dd',
        'timeFormat': '24h',
        'numberFormat': '1,234.56',
        'firstDayOfWeek': 1,
        'calendarSystem': 'gregorian',
        'decimalPrecision': 2,
        'negativeFormat': 'minus',
        'fiscalYearStart': 0,
      };
      final fp = await repo.fetchFormatPreferences();
      expect(fp.dateFormat, 'yyyy-MM-dd');
      expect(fp.timeFormat, TimeFormat.h24);
      expect(fp.calendarSystem, CalendarSystem.gregorian);
      expect(adapter.lastGet, '/api/v1/expenses/settings/format');
    });

    test('setFormatPreferences PUTs /settings/format with body', () async {
      adapter.onPut = (_, body) {
        adapter.lastPutBody = body;
        return {
          'dateFormat': 'dd/MM/yyyy',
          'timeFormat': '12h',
          'numberFormat': '1.234,56',
          'firstDayOfWeek': 0,
          'calendarSystem': 'jalali',
          'decimalPrecision': 0,
          'negativeFormat': 'parens',
          'fiscalYearStart': 7,
        };
      };
      final saved = await repo.setFormatPreferences(
        const FormatPreferences(
          dateFormat: 'dd/MM/yyyy',
          timeFormat: TimeFormat.h12,
          numberFormat: '1.234,56',
          firstDayOfWeek: FirstDayOfWeek.sunday,
          calendarSystem: CalendarSystem.jalali,
          decimalPrecision: 0,
          negativeFormat: NegativeFormat.parens,
          fiscalYearStart: 7,
        ),
      );
      expect(saved.calendarSystem, CalendarSystem.jalali);
      expect(saved.decimalPrecision, 0);
      expect(adapter.lastPut, '/api/v1/expenses/settings/format');
      expect(adapter.lastPutBody, isNotNull);
      expect(adapter.lastPutBody!['dateFormat'], 'dd/MM/yyyy');
      expect(adapter.lastPutBody!['timeFormat'], '12h');
      expect(adapter.lastPutBody!['fiscalYearStart'], 7);
    });
  });

  group('MCP JSON-RPC 2.0 (API-15)', () {
    test('callMcp POSTs /mcp with JSON-RPC envelope', () async {
      adapter.onPost = (_, body) => {
        'jsonrpc': '2.0',
        'id': body!['id'],
        'result': <String, dynamic>{'tools': <String>[]},
      };
      final resp = await repo.callMcp(
        const JsonRpcRequest(id: '1', method: 'tools/list'),
      );
      expect(resp.id, '1');
      expect(resp.error, isNull);
      expect(resp.result, isA<Map<String, dynamic>>());
      expect(adapter.lastPost, '/api/v1/expenses/mcp');
      expect(adapter.lastPostBody!['jsonrpc'], '2.0');
      expect(adapter.lastPostBody!['method'], 'tools/list');
    });

    test('callMcp surfaces JSON-RPC error', () async {
      adapter.onPost = (_, __) => {
        'jsonrpc': '2.0',
        'id': '2',
        'error': <String, dynamic>{'code': -32601, 'message': 'nope'},
      };
      final resp = await repo.callMcp(
        const JsonRpcRequest(id: '2', method: 'tools/call'),
      );
      expect(resp.error, isNotNull);
      expect(resp.error!.code, -32601);
      expect(resp.error!.message, 'nope');
    });
  });

  group('Map tile proxy (API-16)', () {
    test(
      'fetchMapTile GETs /map/tiles/{provider}/{z}/{x}/{y} as bytes',
      () async {
        adapter.onGetBytes = (_) => Uint8List.fromList(<int>[
          0x89,
          0x50,
          0x4E,
          0x47,
          0x0D,
          0x0A,
          0x1A,
          0x0A,
        ]);
        final bytes = await repo.fetchMapTile('osm', 5, 14, 12);
        expect(bytes, isA<List<int>>());
        expect(bytes, hasLength(8));
        expect(bytes[0], 0x89);
        expect(bytes[1], 0x50);
        expect(adapter.lastGet, '/api/v1/expenses/map/tiles/osm/5/14/12');
      },
    );

    test('fetchMapTile round-trips arbitrary binary payload', () async {
      final payload = Uint8List.fromList(List<int>.generate(64, (i) => i));
      adapter.onGetBytes = (_) => payload;
      final bytes = await repo.fetchMapTile('maptiler', 10, 163, 395);
      expect(bytes, equals(payload));
      expect(adapter.lastGet, '/api/v1/expenses/map/tiles/maptiler/10/163/395');
    });
  });
}

/// Mock adapter that supports JSON (default), string raw, and binary bytes.
class Phase111Adapter implements HttpClientAdapter {
  // JSON-shaped handlers (reused from main test, kept here for isolation).
  Function onGet = (_) => null;
  Function onPost = (_, __) => null;
  Function onPut = (_, __) => null;
  Function onDelete = (_) => null;
  Function onGetBytes = (_) => Uint8List(0);

  String? lastGet;
  String? lastPost;
  String? lastPut;
  String? lastDelete;
  Map<String, dynamic>? lastPostBody;
  Map<String, dynamic>? lastPutBody;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.path;
    final body = options.data is Map<String, dynamic>
        ? options.data as Map<String, dynamic>
        : null;
    final isBytes = options.responseType == ResponseType.bytes;

    switch (options.method) {
      case 'GET':
        lastGet = path;
        if (isBytes) {
          final b = onGetBytes(path) as List<int>;
          return ResponseBody.fromBytes(
            b,
            200,
            headers: const {
              'content-type': ['image/png'],
              'content-length': ['8'],
            },
          );
        }
        final result = onGet(path);
        return ResponseBody.fromString(
          result == null ? '{}' : _encode(result),
          200,
          headers: const {
            'content-type': ['application/json'],
            'content-length': ['1'],
          },
        );
      case 'POST':
        lastPost = path;
        lastPostBody = body;
        final result = onPost(path, body);
        return ResponseBody.fromString(
          result == null ? '{}' : _encode(result),
          200,
          headers: const {
            'content-type': ['application/json'],
            'content-length': ['1'],
          },
        );
      case 'PUT':
        lastPut = path;
        lastPutBody = body;
        final result = onPut(path, body);
        return ResponseBody.fromString(
          result == null ? '{}' : _encode(result),
          200,
          headers: const {
            'content-type': ['application/json'],
            'content-length': ['1'],
          },
        );
      case 'DELETE':
        lastDelete = path;
        onDelete(path);
        return ResponseBody.fromString(
          '{}',
          200,
          headers: const {
            'content-type': ['application/json'],
            'content-length': ['1'],
          },
        );
    }
    return ResponseBody.fromString('{}', 200);
  }

  @override
  void close({bool force = false}) {}

  String _encode(dynamic data) {
    if (data == null) return 'null';
    if (data is List) return '[${data.map(_encode).join(',')}]';
    if (data is Map<String, dynamic>) {
      return '{${data.entries.map((e) => '"${e.key}":${_encode(e.value)}').join(',')}}';
    }
    if (data is String) return jsonEncode(data);
    return data.toString();
  }
}
