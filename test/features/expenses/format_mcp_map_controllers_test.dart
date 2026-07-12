// Phase 111 — controller tests for format prefs + MCP info + map view.

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/format_preferences_controller.dart';
import 'package:hoomi_app/features/expenses/data/mcp_info_controller.dart';
import 'package:hoomi_app/features/expenses/data/transactions_map_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  group('FormatPreferencesController', () {
    test('load populates preferences', () async {
      final repo = _FakeRepo(
        formatPreferencesToReturn: const FormatPreferences(
          dateFormat: 'yyyy-MM-dd',
          timeFormat: TimeFormat.h24,
          numberFormat: '1,234.56',
          firstDayOfWeek: FirstDayOfWeek.monday,
          calendarSystem: CalendarSystem.gregorian,
        ),
      );
      final c = FormatPreferencesController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await c.load();
      expect(c.state.status, FormatPreferencesStatus.loaded);
      expect(c.state.preferences?.dateFormat, 'yyyy-MM-dd');
      expect(c.state.preferences?.calendarSystem, CalendarSystem.gregorian);
      expect(repo.formatPrefsFetchCount, 1);
    });

    test('load surfaces error', () async {
      final repo = _FakeRepo(formatPreferencesError: StateError('boom'));
      final c = FormatPreferencesController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await c.load();
      expect(c.state.status, FormatPreferencesStatus.error);
      expect(c.state.error, isA<StateError>());
    });

    test('save persists preferences', () async {
      final repo = _FakeRepo(
        formatPreferencesToReturn: const FormatPreferences(
          dateFormat: 'dd/MM/yyyy',
          timeFormat: TimeFormat.h12,
          numberFormat: '1.234,56',
          firstDayOfWeek: FirstDayOfWeek.sunday,
          calendarSystem: CalendarSystem.jalali,
          decimalPrecision: 0,
        ),
      );
      final c = FormatPreferencesController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      final ok = await c.save(
        const FormatPreferences(
          dateFormat: 'dd/MM/yyyy',
          timeFormat: TimeFormat.h12,
          numberFormat: '1.234,56',
          firstDayOfWeek: FirstDayOfWeek.sunday,
          calendarSystem: CalendarSystem.jalali,
          decimalPrecision: 0,
        ),
      );
      expect(ok, isTrue);
      expect(c.state.status, FormatPreferencesStatus.saved);
      expect(c.state.preferences?.calendarSystem, CalendarSystem.jalali);
      expect(repo.formatPrefsSaveCount, 1);
    });

    test('updateDraft mutates local preferences without remote call',
        () async {
      final repo = _FakeRepo(
        formatPreferencesToReturn: const FormatPreferences(
          dateFormat: 'yyyy-MM-dd',
          timeFormat: TimeFormat.h24,
          numberFormat: '1,234.56',
          firstDayOfWeek: FirstDayOfWeek.monday,
          calendarSystem: CalendarSystem.gregorian,
        ),
      );
      final c = FormatPreferencesController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await c.load();
      final initial = c.state.preferences!;
      final next = initial.copyWith(decimalPrecision: 4);
      c.updateDraft(next);
      expect(c.state.preferences?.decimalPrecision, 4);
      expect(repo.formatPrefsSaveCount, 0);
    });
  });

  group('McpInfoController', () {
    test('probe extracts tools list from JSON-RPC result', () async {
      final repo = _FakeRepo(
        mcpResponse: const JsonRpcResponse(
          id: 'tools-list-probe',
          result: <String, dynamic>{
            'tools': <Map<String, dynamic>>[
              <String, dynamic>{'name': 'list_transactions'},
              <String, dynamic>{'name': 'add_transaction'},
              <String, dynamic>{'name': 'get_budget'},
            ],
          },
        ),
      );
      final c = McpInfoController(
        repository: repo,
        endpoint: '/api/v1/expenses/mcp',
        cancelToken: CancelToken(),
      );
      await c.probe();
      expect(c.state.status, McpInfoStatus.loaded);
      expect(c.state.info.tools, hasLength(3));
      expect(c.state.info.tools.first, 'list_transactions');
      expect(c.state.info.endpoint, '/api/v1/expenses/mcp');
      expect(c.state.info.protocolVersion, '2.0');
    });

    test('probe falls back to empty tools when result is null', () async {
      final repo = _FakeRepo(
        mcpResponse: const JsonRpcResponse(id: 'tools-list-probe'),
      );
      final c = McpInfoController(
        repository: repo,
        endpoint: '/api/v1/expenses/mcp',
        cancelToken: CancelToken(),
      );
      await c.probe();
      expect(c.state.status, McpInfoStatus.loaded);
      expect(c.state.info.tools, isEmpty);
    });

    test('probe surfaces error on repo throw', () async {
      final repo = _FakeRepo(mcpError: StateError('mcp down'));
      final c = McpInfoController(
        repository: repo,
        endpoint: '/api/v1/expenses/mcp',
        cancelToken: CancelToken(),
      );
      await c.probe();
      expect(c.state.status, McpInfoStatus.error);
      expect(c.state.error, isA<StateError>());
    });
  });

  group('TransactionsMapController', () {
    test('load populates geo points', () async {
      final pts = <TransactionMapPoint>[
        const TransactionMapPoint(
          id: 't1',
          geoLatitude: 52.5,
          geoLongitude: 13.4,
          amount: '12.50',
        ),
        const TransactionMapPoint(
          id: 't2',
          geoLatitude: 52.6,
          geoLongitude: 13.5,
          amount: '30.00',
        ),
      ];
      final repo = _FakeRepo(mapPointsToReturn: pts);
      final c = TransactionsMapController(
        repository: repo,
        query: <String, dynamic>{'accountId': 'a1'},
        cancelToken: CancelToken(),
      );
      await c.load();
      expect(c.state.status, TransactionsMapStatus.loaded);
      expect(c.state.points, hasLength(2));
      expect(c.state.points.first.geoLatitude, 52.5);
    });

    test('fetchTile delegates to repo with byte payload', () async {
      final repo = _FakeRepo(tileBytes: <int>[1, 2, 3, 4]);
      final c = TransactionsMapController(
        repository: repo,
        query: const <String, dynamic>{},
        cancelToken: CancelToken(),
      );
      final bytes = await c.fetchTile('osm', 3, 4, 2);
      expect(bytes, <int>[1, 2, 3, 4]);
      expect(repo.tileCallCount, 1);
    });

    test('load surfaces error', () async {
      final repo = _FakeRepo(mapError: StateError('boom'));
      final c = TransactionsMapController(
        repository: repo,
        query: const <String, dynamic>{},
        cancelToken: CancelToken(),
      );
      await c.load();
      expect(c.state.status, TransactionsMapStatus.error);
      expect(c.state.error, isA<StateError>());
    });
  });
}

/// Minimal in-memory fake — overrides only the methods we exercise.
class _FakeRepo extends ExpensesRepository {
  _FakeRepo({
    this.formatPreferencesToReturn,
    this.formatPreferencesError,
    this.mcpResponse,
    this.mcpError,
    this.mapPointsToReturn,
    this.mapError,
    this.tileBytes,
  }) : super(Dio());

  final FormatPreferences? formatPreferencesToReturn;
  final Object? formatPreferencesError;
  final JsonRpcResponse? mcpResponse;
  final Object? mcpError;
  final List<TransactionMapPoint>? mapPointsToReturn;
  final Object? mapError;
  final List<int>? tileBytes;

  int formatPrefsFetchCount = 0;
  int formatPrefsSaveCount = 0;
  int tileCallCount = 0;

  @override
  Future<FormatPreferences> fetchFormatPreferences({
    CancelToken? cancelToken,
  }) async {
    formatPrefsFetchCount++;
    if (formatPreferencesError != null) throw formatPreferencesError!;
    return formatPreferencesToReturn ??
        const FormatPreferences(
          dateFormat: 'yyyy-MM-dd',
          timeFormat: TimeFormat.h24,
          numberFormat: '1,234.56',
          firstDayOfWeek: FirstDayOfWeek.monday,
          calendarSystem: CalendarSystem.gregorian,
        );
  }

  @override
  Future<FormatPreferences> setFormatPreferences(
    FormatPreferences request, {
    CancelToken? cancelToken,
  }) async {
    formatPrefsSaveCount++;
    if (formatPreferencesError != null) throw formatPreferencesError!;
    return request;
  }

  @override
  Future<JsonRpcResponse> callMcp(
    JsonRpcRequest request, {
    CancelToken? cancelToken,
  }) async {
    if (mcpError != null) throw mcpError!;
    return mcpResponse ??
        const JsonRpcResponse(id: 'probe', result: <String, dynamic>{});
  }

  @override
  Future<List<TransactionMapPoint>> fetchTransactionsMap({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    if (mapError != null) throw mapError!;
    return mapPointsToReturn ?? const <TransactionMapPoint>[];
  }

  @override
  Future<List<int>> fetchMapTile(
    String provider,
    int z,
    int x,
    int y, {
    CancelToken? cancelToken,
  }) async {
    tileCallCount++;
    return tileBytes ?? const <int>[];
  }
}