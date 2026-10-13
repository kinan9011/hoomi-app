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

  group('materials (filaments) CRUD', () {
    test('fetchFilaments parses envelope and calls /materials', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<dynamic>(<String, dynamic>{
          'items': <Map<String, dynamic>>[
            {
              'id': 'mat-1',
              'name': 'PLA',
              'material': 'PLA',
              'colors': ['#FF0000'],
              'density': 1.24,
              'type': 'filament',
            },
          ],
          'total': 1,
        }),
      );

      final result = await repo.fetchFilaments();
      expect(result, hasLength(1));
      expect(result.first.colors, ['#FF0000']);
      verify(
        () => dio.get<dynamic>(
          PrintingApiPaths.materials,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('fetchFilament(id) hits /materials/{id}', () async {
      when(
        () => dio.get<Map<String, dynamic>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'mat-1',
          'name': 'PLA',
          'material': 'PLA',
          'density': 1.24,
          'type': 'filament',
        }),
      );

      await repo.fetchFilament('mat-1');
      verify(
        () => dio.get<Map<String, dynamic>>(
          PrintingApiPaths.material('mat-1'),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test(
      'createFilament sends FilamentCreate body (manufacturerId + colors)',
      () async {
        Map<String, dynamic>? capturedBody;
        when(
          () => dio.post<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((invocation) async {
          capturedBody =
              invocation.namedArguments[#data] as Map<String, dynamic>;
          return _resp<Map<String, dynamic>>(<String, dynamic>{
            'id': 'mat-1',
            'name': 'PLA',
            'material': 'PLA',
            'density': 1.24,
            'type': 'filament',
          });
        });

        await repo.createFilament(
          FilamentCreate(
            name: 'PLA',
            material: 'PLA',
            manufacturerId: 'mfr-1',
            colors: ['#FF0000', '#00FF00'],
            density: 1.24,
            type: 'filament',
          ),
        );

        expect(capturedBody!['manufacturerId'], 'mfr-1');
        expect(capturedBody!['colors'], ['#FF0000', '#00FF00']);
        expect(capturedBody!.containsKey('manufacturer'), isFalse);
        expect(capturedBody!.containsKey('colorHex'), isFalse);
      },
    );

    test('updateFilament sends FilamentUpdate to /materials/{id}', () async {
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'mat-1',
          'name': 'PLA',
          'material': 'PLA',
          'density': 1.24,
          'type': 'filament',
        }),
      );

      await repo.updateFilament(
        'mat-1',
        FilamentUpdate(name: 'PLA', material: 'PLA', manufacturerId: null),
      );

      final body =
          verify(
                () => dio.put<Map<String, dynamic>>(
                  PrintingApiPaths.material('mat-1'),
                  data: captureAny(named: 'data'),
                  options: any(named: 'options'),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as Map<String, dynamic>;
      // PRT6: omitted = unchanged, so an unedited extraFields map stays out
      // of the body instead of wiping the stored one.
      expect(body.containsKey('extraFields'), isFalse);
    });

    test('deleteFilament maps 409 to FilamentHasSpoolsException', () async {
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
            data: <String, dynamic>{'error': 'cannot delete filament: linked'},
          ),
        ),
      );

      expect(
        () => repo.deleteFilament('mat-1'),
        throwsA(isA<FilamentHasSpoolsException>()),
      );
    });
  });
}
