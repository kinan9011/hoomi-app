import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

RequestOptions _options() => RequestOptions(path: '', extra: const {});

Response<T> _resp<T>(T data, {int status = 200}) => Response<T>(
      requestOptions: _options(),
      data: data,
      statusCode: status,
    );

void main() {
  late _MockDio dio;
  late PrintingRepository repo;

  setUp(() {
    dio = _MockDio();
    repo = PrintingRepository(dio);
  });

  setUpAll(() {
    registerFallbackValue(_options());
    registerFallbackValue(Options());
  });

  group('fetchSpoolWeightHistory', () {
    test('parses envelope {items: [...]} into typed list', () async {
      when(() => dio.get<dynamic>(any(),
              queryParameters: any(named: 'queryParameters'),
              cancelToken: any(named: 'cancelToken')))
          .thenAnswer((_) async => _resp<dynamic>(<String, dynamic>{
                'items': <Map<String, dynamic>>[
                  {
                    'id': 'wh-1',
                    'source': 'print_job',
                    'delta': -25.0,
                    'resultingWeight': 750.0,
                    'printJobId': 'job-1',
                    'createdAt': '2024-01-15T12:00:00Z',
                  },
                  {
                    'id': 'wh-2',
                    'source': 'manual',
                    'delta': -10.0,
                    'resultingWeight': 740.0,
                    'printJobId': null,
                    'createdAt': '2024-01-16T12:00:00Z',
                  },
                ],
                'total': 2,
                'page': 1,
                'pageSize': 50,
              }));

      final result = await repo.fetchSpoolWeightHistory('spool-1');
      expect(result, hasLength(2));
      expect(result[0].source, 'print_job');
      expect(result[0].printJobId, 'job-1');
      expect(result[1].source, 'manual');
      expect(result[1].printJobId, isNull);
    });

    test('sends ?page=1&limit=50 query params by default', () async {
      Map<String, dynamic>? captured;
      when(() => dio.get<dynamic>(any(),
              queryParameters: any(named: 'queryParameters'),
              cancelToken: any(named: 'cancelToken')))
          .thenAnswer((invocation) async {
        captured = invocation.namedArguments[#queryParameters]
            as Map<String, dynamic>;
        return _resp<dynamic>(<String, dynamic>{
          'items': <dynamic>[],
          'total': 0,
        });
      });

      await repo.fetchSpoolWeightHistory('spool-1');
      expect(captured!['page'], 1);
      expect(captured!['limit'], 50);
    });

    test('empty response returns []', () async {
      when(() => dio.get<dynamic>(any(),
              queryParameters: any(named: 'queryParameters'),
              cancelToken: any(named: 'cancelToken')))
          .thenAnswer((_) async => _resp<dynamic>(<String, dynamic>{
                'items': <dynamic>[],
                'total': 0,
              }));

      final result = await repo.fetchSpoolWeightHistory('spool-1');
      expect(result, isEmpty);
    });
  });
}