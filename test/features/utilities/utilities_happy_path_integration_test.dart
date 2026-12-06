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

  test(
    'UTIL2-VERIFY happy-path: create-meter → add-contract → add-reading → view-stats',
    () async {
      const meterId = 'meter-1';
      const contractId = 'contract-1';
      const readingId = 'reading-1';
      final jan1 = DateTime.parse('2026-01-01T00:00:00Z');
      final jan15 = DateTime.parse('2026-01-15T00:00:00Z');

      when(
        () => mockDio.post<Map<String, dynamic>>(
          UtilitiesApiPaths.meters,
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: <String, dynamic>{
            'id': meterId,
            'groupId': 'g1',
            'name': 'Kitchen Power',
            'type': 'electricity',
            'unit': 'kWh',
            'meterNumber': 'E-1',
            'notes': '',
            'active': true,
          },
          statusCode: 201,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final meter = await repository.createMeter(
        const MeterCreate(
          name: 'Kitchen Power',
          type: MeterType.electricity,
          unit: 'kWh',
          meterNumber: 'E-1',
        ),
      );
      expect(meter.id, meterId);
      expect(meter.meterNumber, 'E-1');

      when(
        () => mockDio.post<Map<String, dynamic>>(
          UtilitiesApiPaths.contracts(meterId),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: <String, dynamic>{
            'id': contractId,
            'groupId': 'g1',
            'meterId': meterId,
            'billingModel': 'allowance',
            'provider': 'Stadtwerke',
            'currency': 'EUR',
            'periodKind': 'monthly',
            'periodStart': '2026-01-01T00:00:00Z',
            'validFrom': '2026-01-01T00:00:00Z',
            'autoRenew': true,
            'basePrice': 9.0,
            'includedUnits': 250.0,
            'unitRate': 0.32,
            'standingCharge': 1.5,
            'standingChargeCycle': 'monthly',
            'prepaymentAmount': 60.0,
            'prepaymentCycle': 'monthly',
            'notes': '',
            'allowanceWarnPercent': 90.0,
          },
          statusCode: 201,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final contract = await repository.createContract(
        meterId,
        MeterContractCreate(
          billingModel: BillingModel.allowance,
          provider: 'Stadtwerke',
          currency: 'EUR',
          periodKind: PeriodKind.monthly,
          periodStart: jan1,
          validFrom: jan1,
          autoRenew: true,
          basePrice: 9.0,
          includedUnits: 250.0,
          unitRate: 0.32,
          standingCharge: 1.5,
          standingChargeCycle: StandingChargeCycle.monthly,
          prepaymentAmount: 60.0,
          prepaymentCycle: PrepaymentCycle.monthly,
          allowanceWarnPercent: 90.0,
        ),
      );
      expect(contract.id, contractId);
      expect(contract.billingModel, BillingModel.allowance);
      expect(contract.includedUnits, 250.0);

      when(
        () => mockDio.post<Map<String, dynamic>>(
          UtilitiesApiPaths.readings(meterId),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: <String, dynamic>{
            'id': readingId,
            'groupId': 'g1',
            'meterId': meterId,
            'value': 12345.0,
            'readingType': 'cumulative',
            'readingAt': '2026-01-15T00:00:00Z',
            'source': 'manual',
          },
          statusCode: 201,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final reading = await repository.createReading(
        meterId,
        MeterReadingCreate(
          meterId: meterId,
          value: 12345.0,
          readingType: ReadingType.cumulative,
          readingAt: jan15,
          source: ReadingSource.manual,
        ),
      );
      expect(reading.id, readingId);
      expect(reading.value, 12345.0);

      when(
        () => mockDio.get<Map<String, dynamic>>(
          UtilitiesApiPaths.meterStats(meterId),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: <String, dynamic>{
            'meterId': meterId,
            'periodStart': '2026-01-01T00:00:00Z',
            'periodEnd': '2026-02-01T00:00:00Z',
            'consumed': 270.0,
            'costToDate': <String, dynamic>{
              'baseCost': 9.0,
              'overageCost': 6.4,
              'standingCost': 1.5,
              'total': 16.9,
            },
            'prepaidToDate': 60.0,
            'balance': 43.1,
            'projection': <String, dynamic>{
              'projectedCost': 18.0,
              'projectedPrepaid': 60.0,
              'projectedSettlement': 42.0,
            },
            'deviceBreakdown': <dynamic>[],
            'timeSeries': <dynamic>[
              <String, dynamic>{
                'at': '2026-01-15T00:00:00Z',
                'consumption': 270.0,
                'cost': 16.9,
              },
            ],
            'anomalies': <dynamic>[],
          },
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final stats = await repository.fetchMeterStats(meterId);
      expect(stats.meterId, meterId);
      expect(stats.consumed, 270.0);
      expect(stats.costToDate.total, 16.9);
      expect(stats.balance, 43.1);
      expect(stats.timeSeries, hasLength(1));
      expect(stats.timeSeries.first.consumption, 270.0);

      verify(
        () => mockDio.post<Map<String, dynamic>>(
          UtilitiesApiPaths.meters,
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verify(
        () => mockDio.post<Map<String, dynamic>>(
          UtilitiesApiPaths.contracts(meterId),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verify(
        () => mockDio.post<Map<String, dynamic>>(
          UtilitiesApiPaths.readings(meterId),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verify(
        () => mockDio.get<Map<String, dynamic>>(
          UtilitiesApiPaths.meterStats(meterId),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    },
  );
}
