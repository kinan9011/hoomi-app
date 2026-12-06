import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

RequestOptions _options() => RequestOptions(path: '', extra: const {});

Response<T> _resp<T>(T data, {int status = 200}) =>
    Response<T>(requestOptions: _options(), data: data, statusCode: status);

DioException _dioError({required int status, Map<String, dynamic>? body}) {
  return DioException(
    requestOptions: _options(),
    response: Response<dynamic>(
      requestOptions: _options(),
      data: body,
      statusCode: status,
    ),
    type: DioExceptionType.badResponse,
  );
}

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

  group('useSpool', () {
    test('POSTs to /use with useWeightG only', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 's1',
          'weightTotal': 1000,
          'weightUsed': 0,
          'weightRemaining': 1000,
          'percentRemaining': 100,
        });
      });

      final result = await repo.useSpool(
        's1',
        SpoolUseRequest(useWeightG: 25.5),
      );

      expect(captured!['useWeightG'], 25.5);
      expect(captured!.containsKey('useLengthMm'), false);
      expect(result.id, 's1');
    });

    test('POSTs to /use with useLengthMm only', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 's1',
          'weightTotal': 1000,
          'weightUsed': 0,
          'weightRemaining': 1000,
          'percentRemaining': 100,
        });
      });

      final result = await repo.useSpool(
        's1',
        SpoolUseRequest(useLengthMm: 1500),
      );

      expect(captured!['useLengthMm'], 1500);
      expect(captured!.containsKey('useWeightG'), false);
      expect(result.id, 's1');
    });

    test('422 surfaces as ValidationException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(status: 422, body: {'message': 'invalid'}));

      expect(
        () => repo.useSpool('s1', SpoolUseRequest(useWeightG: -5)),
        throwsA(isA<ValidationException>()),
      );
    });

    test('409 surfaces as ConflictException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        _dioError(status: 409, body: {'message': 'optimistic concurrency'}),
      );

      expect(
        () => repo.useSpool('s1', SpoolUseRequest(useWeightG: 5)),
        throwsA(isA<ConflictException>()),
      );
    });
  });

  group('measureSpool', () {
    test('PUTs to /measure with grossWeightG', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 's1',
          'weightTotal': 1000,
          'weightUsed': 0,
          'weightRemaining': 1000,
          'percentRemaining': 100,
        });
      });

      final result = await repo.measureSpool(
        's1',
        SpoolMeasureRequest(grossWeightG: 850),
      );

      expect(captured!['grossWeightG'], 850);
      expect(result.id, 's1');
    });

    test('422 below tare surfaces as ValidationException', () async {
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        _dioError(status: 422, body: {'message': 'gross must exceed tare'}),
      );

      expect(
        () => repo.measureSpool('s1', SpoolMeasureRequest(grossWeightG: 100)),
        throwsA(isA<ValidationException>()),
      );
    });

    test('409 surfaces as ConflictException', () async {
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(status: 409));

      expect(
        () => repo.measureSpool('s1', SpoolMeasureRequest(grossWeightG: 850)),
        throwsA(isA<ConflictException>()),
      );
    });
  });

  group('adjustSpoolWeight (legacy back-compat)', () {
    test('PATCHes /adjust-weight with WeightAdjustment', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.patch<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 's1',
          'weightTotal': 1000,
          'weightUsed': 50,
          'weightRemaining': 950,
          'percentRemaining': 95,
        });
      });

      await repo.adjustSpoolWeight('s1', WeightAdjustment(weightUsed: 50));

      expect(captured!['weightUsed'], 50);
    });
  });
}
