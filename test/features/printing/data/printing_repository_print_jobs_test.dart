import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/printing_api_paths.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

RequestOptions _options() => RequestOptions(path: '', extra: const {});

Response<T> _resp<T>(T data, {int status = 200}) =>
    Response<T>(requestOptions: _options(), data: data, statusCode: status);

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

  group('fetchSpoolJobs', () {
    test('default limit=100 query param (divergence #14)', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured =
            invocation.namedArguments[#queryParameters]
                as Map<String, dynamic>?;
        return _resp<dynamic>(<Map<String, dynamic>>[]);
      });

      await repo.fetchSpoolJobs('spool-1');
      expect(captured?['limit'], 100);
    });

    test('custom limit honoured', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured =
            invocation.namedArguments[#queryParameters]
                as Map<String, dynamic>?;
        return _resp<dynamic>(<Map<String, dynamic>>[]);
      });

      await repo.fetchSpoolJobs('spool-1', limit: 25);
      expect(captured?['limit'], 25);
    });

    test('null limit omits ?limit', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured =
            invocation.namedArguments[#queryParameters]
                as Map<String, dynamic>?;
        return _resp<dynamic>(<Map<String, dynamic>>[]);
      });

      await repo.fetchSpoolJobs('spool-1', limit: null);
      expect(captured, isNull);
    });
  });

  group('createPrintJob', () {
    test(
      'sends PrintJobCreate body incl. source/moonrakerJobId/printerId',
      () async {
        Map<String, dynamic>? captured;
        when(
          () => dio.post<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((invocation) async {
          captured = invocation.namedArguments[#data] as Map<String, dynamic>;
          return _resp<Map<String, dynamic>>(<String, dynamic>{
            'id': 'job-1',
            'name': 'Bracket',
            'weightUsed': 5.0,
            'status': 'completed',
          });
        });

        await repo.createPrintJob(
          'spool-1',
          PrintJobCreate(
            name: 'Bracket',
            weightUsed: 5.0,
            printedAt: DateTime.utc(2024, 1, 15),
            source: 'moonraker',
            moonrakerJobId: 'mj-99',
            printerId: 'p-1',
          ),
        );

        expect(captured!['source'], 'moonraker');
        expect(captured!['moonrakerJobId'], 'mj-99');
        expect(captured!['printerId'], 'p-1');
        expect(captured!['name'], 'Bracket');
      },
    );

    test('hits /spools/{spoolId}/jobs', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'job-1',
          'name': 'X',
          'weightUsed': 1.0,
          'status': 'completed',
        }),
      );

      await repo.createPrintJob(
        'spool-7',
        PrintJobCreate(
          name: 'X',
          weightUsed: 1.0,
          printedAt: DateTime.utc(2024, 1, 1),
        ),
      );

      verify(
        () => dio.post<Map<String, dynamic>>(
          PrintingApiPaths.spoolJobs('spool-7'),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });

  group('updatePrintJob', () {
    test('sends PrintJobUpdate to /jobs/{id}', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'job-1',
          'name': 'Bracket',
          'weightUsed': 5.0,
          'status': 'failed',
        });
      });

      await repo.updatePrintJob(
        'job-1',
        PrintJobUpdate(status: 'failed', notes: 'warped'),
      );

      expect(captured!['status'], 'failed');
      expect(captured!['notes'], 'warped');
      verify(
        () => dio.put<Map<String, dynamic>>(
          PrintingApiPaths.printJob('job-1'),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });
}
