import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/statistics_api_paths.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_repository.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late AnalyticsRepository repository;

  setUp(() {
    mockDio = MockDio();
    repository = AnalyticsRepository(mockDio);
  });

  group('AnalyticsRepository phase 119 wiring', () {
    test('fetchTagStats hits groupsStatisticsTags constant', () async {
      when(
        () =>
            mockDio.get<List<dynamic>>(StatisticsApiPaths.groupsStatisticsTags),
      ).thenAnswer(
        (_) async => Response(
          data: const [],
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      await repository.fetchTagStats();
      verify(
        () =>
            mockDio.get<List<dynamic>>(StatisticsApiPaths.groupsStatisticsTags),
      ).called(1);
    });

    test(
      'fetchLocationStats hits groupsStatisticsLocations constant',
      () async {
        when(
          () => mockDio.get<List<dynamic>>(
            StatisticsApiPaths.groupsStatisticsLocations,
          ),
        ).thenAnswer(
          (_) async => Response(
            data: const [],
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await repository.fetchLocationStats();
        verify(
          () => mockDio.get<List<dynamic>>(
            StatisticsApiPaths.groupsStatisticsLocations,
          ),
        ).called(1);
      },
    );

    test(
      'fetchPurchasePrice hits groupsStatisticsPurchasePrice constant',
      () async {
        when(
          () => mockDio.get<Map<String, dynamic>>(
            StatisticsApiPaths.groupsStatisticsPurchasePrice,
            queryParameters: any(named: 'queryParameters'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: const <String, dynamic>{
              'valueAtStart': 0.0,
              'valueAtEnd': 0.0,
              'start': '2026-01-01T00:00:00Z',
              'end': '2026-12-31T00:00:00Z',
              'entries': <Map<String, dynamic>>[],
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await repository.fetchPurchasePrice(
          start: '2026-01-01',
          end: '2026-12-31',
        );
        verify(
          () => mockDio.get<Map<String, dynamic>>(
            StatisticsApiPaths.groupsStatisticsPurchasePrice,
            queryParameters: any(named: 'queryParameters'),
          ),
        ).called(1);
      },
    );

    test('fetchGroupStatistics hits groupsStatistics base', () async {
      when(
        () => mockDio.get<Map<String, dynamic>>(
          StatisticsApiPaths.groupsStatistics,
        ),
      ).thenAnswer(
        (_) async => Response(
          data: const <String, dynamic>{'totalItems': 0},
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final result = await repository.fetchGroupStatistics();
      expect(result['totalItems'], 0);
    });
  });
}
