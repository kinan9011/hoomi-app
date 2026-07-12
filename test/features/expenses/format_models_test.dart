// Phase 111 — MOD-14: FormatPreferences / JsonRpc* model serialization parity.

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  group('FormatPreferences', () {
    test('parses required backend fields', () {
      final fp = FormatPreferences.fromJson(const {
        'dateFormat': 'yyyy-MM-dd',
        'timeFormat': '24h',
        'numberFormat': '1,234.56',
        'firstDayOfWeek': 1,
        'calendarSystem': 'gregorian',
      });
      expect(fp.dateFormat, 'yyyy-MM-dd');
      expect(fp.timeFormat, TimeFormat.h24);
      expect(fp.numberFormat, '1,234.56');
      expect(fp.firstDayOfWeek, FirstDayOfWeek.monday);
      expect(fp.calendarSystem, CalendarSystem.gregorian);
      expect(fp.decimalPrecision, 2);
      expect(fp.negativeFormat, NegativeFormat.minus);
      expect(fp.fiscalYearStart, 0);
    });

    test('round-trips through toJson', () {
      const fp = FormatPreferences(
        dateFormat: 'dd/MM/yyyy',
        timeFormat: TimeFormat.h12,
        numberFormat: '1.234,56',
        firstDayOfWeek: FirstDayOfWeek.sunday,
        calendarSystem: CalendarSystem.jalali,
        decimalPrecision: 3,
        negativeFormat: NegativeFormat.parens,
        fiscalYearStart: 4,
      );
      final j = fp.toJson();
      expect(j['dateFormat'], 'dd/MM/yyyy');
      expect(j['timeFormat'], '12h');
      expect(j['numberFormat'], '1.234,56');
      expect(j['firstDayOfWeek'], 0);
      expect(j['calendarSystem'], 'jalali');
      expect(j['decimalPrecision'], 3);
      expect(j['negativeFormat'], 'parens');
      expect(j['fiscalYearStart'], 4);

      final back = FormatPreferences.fromJson(j);
      expect(back.dateFormat, 'dd/MM/yyyy');
      expect(back.timeFormat, TimeFormat.h12);
      expect(back.calendarSystem, CalendarSystem.jalali);
      expect(back.decimalPrecision, 3);
      expect(back.fiscalYearStart, 4);
    });

    test('copyWith replaces only specified fields', () {
      const base = FormatPreferences(
        dateFormat: 'yyyy-MM-dd',
        timeFormat: TimeFormat.h24,
        numberFormat: '1,234.56',
        firstDayOfWeek: FirstDayOfWeek.monday,
        calendarSystem: CalendarSystem.gregorian,
      );
      final next = base.copyWith(decimalPrecision: 0, fiscalYearStart: 7);
      expect(next.dateFormat, base.dateFormat);
      expect(next.timeFormat, base.timeFormat);
      expect(next.decimalPrecision, 0);
      expect(next.fiscalYearStart, 7);
      expect(next.calendarSystem, base.calendarSystem);
    });
  });

  group('JsonRpcRequest', () {
    test('serializes to JSON-RPC 2.0 envelope', () {
      const req = JsonRpcRequest(
        id: '1',
        method: 'tools/list',
      );
      final j = req.toJson();
      expect(j['jsonrpc'], '2.0');
      expect(j['method'], 'tools/list');
      expect(j['id'], '1');
      expect(j.containsKey('params'), isFalse);
    });

    test('passes params through as opaque map', () {
      const req = JsonRpcRequest(
        id: 42,
        method: 'tools/call',
        params: <String, dynamic>{'name': 'list_transactions', 'limit': 5},
      );
      final j = req.toJson();
      expect(j['jsonrpc'], '2.0');
      expect(j['id'], 42);
      expect(j['method'], 'tools/call');
      expect(j['params'], isA<Map<String, dynamic>>());
      expect((j['params'] as Map)['name'], 'list_transactions');
      expect((j['params'] as Map)['limit'], 5);
    });
  });

  group('JsonRpcResponse', () {
    test('parses result envelope', () {
      final r = JsonRpcResponse.fromJson(const {
        'jsonrpc': '2.0',
        'id': '1',
        'result': <String, dynamic>{'tools': <String>[]},
      });
      expect(r.jsonrpc, '2.0');
      expect(r.id, '1');
      expect(r.result, isA<Map<String, dynamic>>());
      expect(r.error, isNull);
    });

    test('parses error envelope', () {
      final r = JsonRpcResponse.fromJson(const {
        'jsonrpc': '2.0',
        'id': '2',
        'error': <String, dynamic>{
          'code': -32601,
          'message': 'Method not found',
        },
      });
      expect(r.error, isNotNull);
      expect(r.error!.code, -32601);
      expect(r.error!.message, 'Method not found');
      expect(r.error!.data, isNull);
      expect(r.result, isNull);
    });

    test('error with data preserves data field', () {
      final r = JsonRpcResponse.fromJson(<String, dynamic>{
        'jsonrpc': '2.0',
        'id': '3',
        'error': <String, dynamic>{
          'code': -32602,
          'message': 'Invalid params',
          'data': <String, dynamic>{'field': 'limit'},
        },
      });
      expect(r.error!.code, -32602);
      expect(r.error!.data, isA<Map<String, dynamic>>());
      expect((r.error!.data! as Map)['field'], 'limit');
    });
  });
}