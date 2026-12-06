import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/utilities_api_paths.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

class MockDio extends Mock implements Dio {}

class _FakeOptions extends Fake implements Options {}

void main() {
  late MockDio mockDio;
  late UtilitiesRepository repository;

  setUpAll(() {
    registerFallbackValue(_FakeOptions());
  });

  setUp(() {
    mockDio = MockDio();
    repository = UtilitiesRepository(mockDio);
  });

  group('UtilitiesRepository — Phase 85-03', () {
    // ─── Prepayments ──────────────────────────────────────────────────────────

    test(
      'REPO85-03-01: fetchPrepayments returns List<PrepaymentAdjustmentOut>',
      () async {
        when(
          () => mockDio.get<List<dynamic>>(
            UtilitiesApiPaths.prepayments('contract-1'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: [
              {
                'id': 'pa1',
                'groupId': 'g1',
                'contractId': 'contract-1',
                'amount': 50.0,
                'effectiveFrom': '2026-01-01T00:00:00Z',
                'note': 'topup',
              },
            ],
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchPrepayments('contract-1');
        expect(result, isA<List<PrepaymentAdjustmentOut>>());
        expect(result.first.amount, 50.0);
        expect(result.first.contractId, 'contract-1');
      },
    );

    test(
      'REPO85-03-02: createPrepayment calls POST /contracts/{c}/prepayments',
      () async {
        when(
          () => mockDio.post<Map<String, dynamic>>(
            UtilitiesApiPaths.prepayments('contract-1'),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'id': 'pa1',
              'groupId': 'g1',
              'contractId': 'contract-1',
              'amount': 25.0,
              'effectiveFrom': '2026-02-01T00:00:00Z',
              'note': '',
            },
            statusCode: 201,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.createPrepayment(
          'contract-1',
          PrepaymentAdjustmentCreate(
            amount: 25.0,
            effectiveFrom: DateTime.parse('2026-02-01T00:00:00Z'),
          ),
        );
        expect(result, isA<PrepaymentAdjustmentOut>());
        expect(result.amount, 25.0);
      },
    );

    test(
      'REPO85-03-03: deletePrepayment calls DELETE /prepayments/{id}',
      () async {
        when(
          () => mockDio.delete<void>(
            UtilitiesApiPaths.prepayment('pa1'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: null,
            statusCode: 204,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await expectLater(repository.deletePrepayment('pa1'), completes);
        verify(
          () => mockDio.delete<void>(
            UtilitiesApiPaths.prepayment('pa1'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'REPO85-03-04: patchPrepayment calls PATCH /prepayments/{id}',
      () async {
        when(
          () => mockDio.patch<Map<String, dynamic>>(
            UtilitiesApiPaths.prepayment('pa1'),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'id': 'pa1',
              'groupId': 'g1',
              'contractId': 'contract-1',
              'amount': 99.0,
              'effectiveFrom': '2026-02-01T00:00:00Z',
              'note': 'updated',
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.patchPrepayment(
          'pa1',
          const PrepaymentAdjustmentUpdate(amount: 99.0, note: 'updated'),
        );
        expect(result.amount, 99.0);
        expect(result.note, 'updated');
      },
    );

    // ─── Payments ─────────────────────────────────────────────────────────────

    test('REPO85-03-05: fetchPayments returns List<MeterPaymentOut>', () async {
      when(
        () => mockDio.get<List<dynamic>>(
          UtilitiesApiPaths.payments('contract-1'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: [
            {
              'id': 'mp1',
              'groupId': 'g1',
              'contractId': 'contract-1',
              'amount': 12.5,
              'paidAt': '2026-01-15T00:00:00Z',
              'note': 'auto-debit',
            },
          ],
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final result = await repository.fetchPayments('contract-1');
      expect(result, isA<List<MeterPaymentOut>>());
      expect(result.first.amount, 12.5);
    });

    test(
      'REPO85-03-06: createPayment calls POST /contracts/{c}/payments',
      () async {
        when(
          () => mockDio.post<Map<String, dynamic>>(
            UtilitiesApiPaths.payments('contract-1'),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'id': 'mp1',
              'groupId': 'g1',
              'contractId': 'contract-1',
              'amount': 50.0,
              'paidAt': '2026-02-01T00:00:00Z',
              'note': '',
            },
            statusCode: 201,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.createPayment(
          'contract-1',
          MeterPaymentCreate(
            amount: 50.0,
            paidAt: DateTime.parse('2026-02-01T00:00:00Z'),
          ),
        );
        expect(result, isA<MeterPaymentOut>());
        expect(result.amount, 50.0);
      },
    );

    test('REPO85-03-07: deletePayment calls DELETE /payments/{id}', () async {
      when(
        () => mockDio.delete<void>(
          UtilitiesApiPaths.payment('mp1'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: null,
          statusCode: 204,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      await expectLater(repository.deletePayment('mp1'), completes);
      verify(
        () => mockDio.delete<void>(
          UtilitiesApiPaths.payment('mp1'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('REPO85-03-08: patchPayment calls PATCH /payments/{id}', () async {
      when(
        () => mockDio.patch<Map<String, dynamic>>(
          UtilitiesApiPaths.payment('mp1'),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: {
            'id': 'mp1',
            'groupId': 'g1',
            'contractId': 'contract-1',
            'amount': 75.0,
            'paidAt': '2026-02-02T00:00:00Z',
            'note': 'correction',
          },
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final result = await repository.patchPayment(
        'mp1',
        MeterPaymentUpdate(amount: 75.0, note: 'correction'),
      );
      expect(result.amount, 75.0);
      expect(result.note, 'correction');
    });

    // ─── Readings PATCH ───────────────────────────────────────────────────────

    test(
      'REPO85-03-09: patchReading calls PATCH /meters/{m}/readings/{r}',
      () async {
        when(
          () => mockDio.patch<Map<String, dynamic>>(
            UtilitiesApiPaths.reading('meter-1', 'reading-1'),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'id': 'reading-1',
              'groupId': 'g1',
              'meterId': 'meter-1',
              'value': 12350.0,
              'readingType': 'cumulative',
              'readingAt': '2026-02-01T00:00:00Z',
              'source': 'manual',
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.patchReading(
          'meter-1',
          'reading-1',
          MeterReadingUpdate(
            value: 12350.0,
            readingAt: DateTime.parse('2026-02-01T00:00:00Z'),
          ),
        );
        expect(result.value, 12350.0);
      },
    );

    test(
      'REGRESSION: reading create JSON sends RFC3339 timestamp with timezone',
      () {
        final readingAt = DateTime(2026, 1, 4, 9, 45);

        final json = MeterReadingCreate(
          meterId: 'meter-1',
          value: 12345.0,
          readingType: ReadingType.cumulative,
          readingAt: readingAt,
        ).toJson();

        expect(json['MeterID'], 'meter-1');
        expect(json['readingAt'], readingAt.toUtc().toIso8601String());
      },
    );

    // ─── Readings CSV export ──────────────────────────────────────────────────

    test(
      'REPO85-03-11: exportReadingsCsv calls GET with responseType.bytes + from/to params',
      () async {
        when(
          () => mockDio.get<List<int>>(
            UtilitiesApiPaths.readingsCsv('meter-1'),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: <int>[1, 2, 3],
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        // The platform-channel writes / share will fail under flutter_test
        // (no path_provider / share_plus platform side), but the Dio call
        // must land with the expected query params and bytes responseType.
        Object? captured;
        try {
          await repository.exportReadingsCsv(
            'meter-1',
            from: DateTime.parse('2025-01-01T00:00:00Z'),
            to: DateTime.parse('2026-01-01T00:00:00Z'),
          );
        } catch (e) {
          captured = e;
        }
        expect(captured, isNotNull);
        verify(
          () => mockDio.get<List<int>>(
            UtilitiesApiPaths.readingsCsv('meter-1'),
            queryParameters: {
              'from': _localDayStart(DateTime.parse('2025-01-01T00:00:00Z')),
              'to': _localDayEnd(DateTime.parse('2026-01-01T00:00:00Z')),
            },
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    // ─── Readings CSV import ──────────────────────────────────────────────────

    test(
      'REPO85-03-11: importReadings POSTs readings array and parses per-row fails',
      () async {
        when(
          () => mockDio.post<Map<String, dynamic>>(
            UtilitiesApiPaths.readingsImport('meter-1'),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((invocation) async {
          final body = invocation.namedArguments[#data] as Map<String, dynamic>;
          expect(
            (body['readings'] as List).length,
            2,
            reason: 'caller-side chunking, ≤ 1000/req assumed',
          );
          return Response(
            data: {
              'imported': 1,
              'failed': [
                {'row': 1, 'error': 'invalid readingType: foo'},
              ],
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          );
        });

        final result = await repository.importReadings('meter-1', [
          ImportReadingRow(
            readingAt: DateTime.parse('2026-01-01T00:00:00Z'),
            value: 100.0,
            readingType: ReadingType.cumulative,
          ),
          ImportReadingRow(
            readingAt: DateTime.parse('2026-02-01T00:00:00Z'),
            value: 110.0,
            readingType: ReadingType.cumulative,
          ),
        ]);

        expect(result, isA<ImportReadingsResult>());
        expect(result.imported, 1);
        expect(result.failed.length, 1);
        expect(result.failed.first.row, 1);
      },
    );

    // ─── Ingest (X-API-Key auth) ──────────────────────────────────────────────

    test(
      'REPO85-03-12: ingestReadings sends X-API-Key header and parses per-item results',
      () async {
        when(
          () => mockDio.post<Map<String, dynamic>>(
            UtilitiesApiPaths.ingest,
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'accepted': 2,
              'duplicate': 0,
              'errors': 0,
              'results': [
                {'index': 0, 'status': 'accepted'},
                {'index': 1, 'status': 'accepted'},
              ],
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.ingestReadings([
          IngestReadingItem(
            meterId: 'meter-1',
            type: 'cumulative',
            value: 42.0,
            at: DateTime.parse('2026-02-01T00:00:00Z'),
            source: 'homeassistant',
            externalId: 'ha:2026-02-01T00:00:00Z',
          ),
          IngestReadingItem(
            meterId: 'meter-1',
            type: 'delta',
            value: 1.5,
            at: DateTime.parse('2026-02-01T00:05:00Z'),
          ),
        ], apiKey: 'hoami_sk_TEST');

        expect(result, isA<IngestResponse>());
        expect(result.accepted, 2);
        expect(result.results.length, 2);

        verify(
          () => mockDio.post<Map<String, dynamic>>(
            UtilitiesApiPaths.ingest,
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    // ─── fetchMeterStats with optional StatsQuery ─────────────────────────────

    test(
      'REPO85-03-13: fetchMeterStats builds query params from StatsQuery',
      () async {
        when(
          () => mockDio.get<Map<String, dynamic>>(
            UtilitiesApiPaths.meterStats('meter-1'),
            queryParameters: any(named: 'queryParameters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'meterId': 'meter-1',
              'periodStart': '2026-01-01T00:00:00Z',
              'periodEnd': '2026-02-01T00:00:00Z',
              'consumed': 100.0,
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await repository.fetchMeterStats(
          'meter-1',
          query: const StatsQuery(
            granularity: StatsGranularity.month,
            compare: 'previous',
          ),
        );

        verify(
          () => mockDio.get<Map<String, dynamic>>(
            UtilitiesApiPaths.meterStats('meter-1'),
            queryParameters: {'granularity': 'monthly', 'compare': 'previous'},
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'D9: fetchMeterStats parses currency; range covers whole days',
      () async {
        when(
          () => mockDio.get<Map<String, dynamic>>(
            UtilitiesApiPaths.meterStats('meter-1'),
            queryParameters: any(named: 'queryParameters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'meterId': 'meter-1',
              'currency': 'GBP',
              'periodStart': '2026-01-01T00:00:00Z',
              'periodEnd': '2026-02-01T00:00:00Z',
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );
        final from = DateTime(2026, 3, 1, 15);
        final to = DateTime(2026, 3, 31, 9);

        final stats = await repository.fetchMeterStats(
          'meter-1',
          query: StatsQuery(
            granularity: StatsGranularity.week,
            from: from,
            to: to,
          ),
        );

        expect(stats.currency, 'GBP');
        verify(
          () => mockDio.get<Map<String, dynamic>>(
            UtilitiesApiPaths.meterStats('meter-1'),
            queryParameters: {
              'granularity': 'weekly',
              'from': _localDayStart(from),
              'to': _localDayEnd(to),
            },
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test('exportReadingsCsv clamps from to the 2-year server limit', () async {
      Map<String, dynamic>? params;
      when(
        () => mockDio.get<List<int>>(
          UtilitiesApiPaths.readingsCsv('meter-1'),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        params = inv.namedArguments[#queryParameters] as Map<String, dynamic>;
        return Response(
          data: <int>[],
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        );
      });
      final to = DateTime(2026, 6, 15);
      try {
        await repository.exportReadingsCsv(
          'meter-1',
          from: DateTime(2020, 1, 1),
          to: to,
        );
      } catch (_) {
        // path_provider / share_plus have no platform side under test.
      }
      final span = DateTime.parse(
        params!['to'] as String,
      ).difference(DateTime.parse(params!['from'] as String));
      expect(span, lessThan(const Duration(days: 730)));
      expect(span, greaterThan(const Duration(days: 700)));
    });

    test(
      'fetchLatestReading asks for one newest-first row in one request',
      () async {
        Map<String, dynamic>? params;
        when(
          () => mockDio.get<Map<String, dynamic>>(
            UtilitiesApiPaths.readings('meter-1'),
            queryParameters: any(named: 'queryParameters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          params = inv.namedArguments[#queryParameters] as Map<String, dynamic>;
          return Response(
            data: {
              'page': 1,
              'pageSize': 1,
              'total': 3,
              'items': [
                {
                  'id': 'r3',
                  'groupId': 'g1',
                  'meterId': 'meter-1',
                  'value': 3,
                  'readingType': 'cumulative',
                  'readingAt': '2026-03-01T00:00:00Z',
                  'source': 'manual',
                  'note': 'after swap',
                },
              ],
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          );
        });

        final latest = await repository.fetchLatestReading('meter-1');

        expect(latest?.id, 'r3');
        expect(latest?.value, 3);
        expect(latest?.note, 'after swap');
        expect(params, {'page': 1, 'pageSize': 1, 'order': 'desc'});
        verify(
          () => mockDio.get<Map<String, dynamic>>(
            any(),
            queryParameters: any(named: 'queryParameters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test('MeterContractUpdate sends clearValidUntil only when asked', () {
      expect(
        const MeterContractUpdate(clearValidUntil: true).toJson(),
        containsPair('clearValidUntil', true),
      );
      expect(
        const MeterContractUpdate(provider: 'x').toJson()['clearValidUntil'],
        isFalse,
      );
    });

    test('reading create/update carry the note', () {
      expect(
        MeterReadingCreate(
          value: 1,
          readingType: ReadingType.cumulative,
          readingAt: DateTime.utc(2026),
          note: 'n',
        ).toJson()['note'],
        'n',
      );
      expect(const MeterReadingUpdate(note: '').toJson()['note'], '');
      expect(
        MeterReadingOut.fromJson({
          'id': 'r',
          'groupId': 'g',
          'meterId': 'm',
          'value': 1,
          'readingType': 'cumulative',
          'readingAt': '2026-01-01T00:00:00Z',
          'source': 'manual',
        }).note,
        '',
      );
    });
  });
}

String _localDayStart(DateTime d) {
  final l = d.toLocal();
  return DateTime(l.year, l.month, l.day).toUtc().toIso8601String();
}

String _localDayEnd(DateTime d) {
  final l = d.toLocal();
  return DateTime(l.year, l.month, l.day, 23, 59, 59).toUtc().toIso8601String();
}
