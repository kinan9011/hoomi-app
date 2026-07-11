import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/printing_api_paths.dart';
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

  group('batchCreateSpools — wire shape', () {
    test('sends flat array of items (not {spools: [...]})', () async {
      List<dynamic>? captured;
      when(() => dio.post<dynamic>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as List<dynamic>;
        return _resp<dynamic>(<Map<String, dynamic>>[
          {
            'id': 'spool-1',
            'materialId': 'mat-1',
            'weightTotal': 1000.0,
            'weightRemaining': 1000.0,
            'percentRemaining': 100.0,
          },
        ]);
      });

      await repo.batchCreateSpools([
        SpoolCreate(materialId: 'mat-1', weightTotal: 1000.0),
      ]);

      expect(captured, isA<List<dynamic>>());
      expect((captured![0] as Map)['materialId'], 'mat-1');
      expect((captured![0] as Map)['count'], 1);
      expect((captured as List).length, 1);
    });

    test('each row gets count=1 by default (was 500 single field)', () async {
      List<dynamic>? captured;
      when(() => dio.post<dynamic>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as List<dynamic>;
        return _resp<dynamic>(<Map<String, dynamic>>[
          {
            'id': 's1',
            'materialId': 'mat-1',
            'weightTotal': 1000.0,
            'weightRemaining': 1000.0,
            'percentRemaining': 100.0,
          },
          {
            'id': 's2',
            'materialId': 'mat-1',
            'weightTotal': 1000.0,
            'weightRemaining': 1000.0,
            'percentRemaining': 100.0,
          },
        ]);
      });

      await repo.batchCreateSpools([
        SpoolCreate(materialId: 'mat-1', weightTotal: 1000.0),
        SpoolCreate(materialId: 'mat-1', weightTotal: 1000.0),
      ]);

      expect(captured!.length, 2);
      expect((captured![0] as Map)['count'], 1);
      expect((captured![1] as Map)['count'], 1);
    });

    test('rejects > 50 rows client-side (defensive cap)', () async {
      final list = List.generate(
          51, (_) => SpoolCreate(materialId: 'mat-1', weightTotal: 1000.0));
      expect(
        () => repo.batchCreateSpools(list),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('hits POST /spools/batch (not /bulk)', () async {
      when(() => dio.post<dynamic>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((_) async => _resp<dynamic>(<Map<String, dynamic>>[
                {
                  'id': 's1',
                  'materialId': 'mat-1',
                  'weightTotal': 1000.0,
                  'weightRemaining': 1000.0,
                  'percentRemaining': 100.0,
                },
              ]));

      await repo.batchCreateSpools([
        SpoolCreate(materialId: 'mat-1', weightTotal: 1000.0),
      ]);
      verify(() => dio.post<dynamic>(
            PrintingApiPaths.spoolsBatch,
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          )).called(1);
    });
  });
}