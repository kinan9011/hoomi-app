import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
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

  group('fetchManufacturers', () {
    test('parses envelope + returns typed ManufacturerOut list', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<dynamic>(<String, dynamic>{
          'items': <Map<String, dynamic>>[
            {'id': 'mfr-1', 'name': 'Polymaker'},
          ],
          'total': 1,
        }),
      );

      final result = await repo.fetchManufacturers();
      expect(result, hasLength(1));
      expect(result.first.name, 'Polymaker');
    });

    test('falls back to [] on bare list shape', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<dynamic>(<Map<String, dynamic>>[
          {'id': 'mfr-1', 'name': 'X'},
        ]),
      );

      final result = await repo.fetchManufacturers();
      expect(result, hasLength(1));
    });
  });

  group('fetchManufacturer(id) NEW method', () {
    test('hits /manufacturers/{id} and parses ManufacturerOut', () async {
      when(
        () => dio.get<Map<String, dynamic>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'mfr-1',
          'name': 'Polymaker',
          'emptySpoolWeight': 230.0,
        }),
      );

      final m = await repo.fetchManufacturer('mfr-1');
      expect(m.name, 'Polymaker');
      expect(m.emptySpoolWeight, 230.0);
      verify(
        () => dio.get<Map<String, dynamic>>(
          PrintingApiPaths.manufacturer('mfr-1'),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });

  group('createManufacturer', () {
    test('sends ManufacturerCreate.toJson()', () async {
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
          'id': 'mfr-1',
          'name': 'Polymaker',
        });
      });

      await repo.createManufacturer(
        ManufacturerCreate(name: 'Polymaker', emptySpoolWeight: 240.0),
      );

      expect(captured!['name'], 'Polymaker');
      expect(captured!['emptySpoolWeight'], 240.0);
    });
  });

  group('updateManufacturer', () {
    test('routes body through manufacturerUpdateToJson (omit-null)', () async {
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
          'id': 'mfr-1',
          'name': 'X',
        });
      });

      await repo.updateManufacturer('mfr-1', ManufacturerUpdate(name: 'X'));

      expect(captured!['name'], 'X');
      expect(captured!.containsKey('emptySpoolWeight'), isFalse);
      expect(captured!.containsKey('clearEmptySpoolWeight'), isFalse);
    });
  });

  group('deleteManufacturer', () {
    test('maps 409 to ManufacturerHasFilamentsException', () async {
      when(
        () => dio.delete<void>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: _options(),
          response: Response<dynamic>(
            requestOptions: _options(),
            statusCode: 409,
            data: <String, dynamic>{
              'error':
                  'cannot delete manufacturer: 3 filament(s) are linked to it',
            },
          ),
        ),
      );

      expect(
        () => repo.deleteManufacturer('mfr-1'),
        throwsA(isA<ManufacturerHasFilamentsException>()),
      );
    });
  });
}
