import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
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

  group('fetchConsumption months clamp', () {
    Future<Map<String, dynamic>> captureQuery(int months) async {
      Map<String, dynamic>? captured;
      when(
        () => dio.get<Map<String, dynamic>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured =
            invocation.namedArguments[#queryParameters] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'months': <dynamic>[],
        });
      });

      await repo.fetchConsumption(months: months);
      return captured!;
    }

    test('months=1 stays 1', () async {
      final q = await captureQuery(1);
      expect(q['months'], 1);
    });

    test('months=120 stays 120', () async {
      final q = await captureQuery(120);
      expect(q['months'], 120);
    });

    test('months=0 clamps to 1', () async {
      final q = await captureQuery(0);
      expect(q['months'], 1);
    });

    test('months=-5 clamps to 1', () async {
      final q = await captureQuery(-5);
      expect(q['months'], 1);
    });

    test('months=121 clamps to 120', () async {
      final q = await captureQuery(121);
      expect(q['months'], 120);
    });

    test('months=500 clamps to 120', () async {
      final q = await captureQuery(500);
      expect(q['months'], 120);
    });

    test('months=6 default (untouched)', () async {
      final q = await captureQuery(6);
      expect(q['months'], 6);
    });
  });
}
