// ignore_for_file: prefer_const_constructors
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/printing_api_paths.dart';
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
  });

  group('envelope parser — list endpoints', () {
    test('null body returns []', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _resp<dynamic>(null));

      final result = await repo.fetchSpools();
      expect(result, isEmpty);
    });

    test('List body parses to typed spool list', () async {
      final data = <Map<String, dynamic>>[
        {
          'id': 'spool-1',
          'weightTotal': 1000.0,
          'weightUsed': 200.0,
          'weightRemaining': 800.0,
          'percentRemaining': 80.0,
          'price': 19.99,
          'notes': '',
          'visibility': 'home',
          'archived': false,
          'materialId': 'mat-1',
        },
      ];
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _resp<dynamic>(data));

      final result = await repo.fetchSpools();
      expect(result, hasLength(1));
      expect(result.first.id, 'spool-1');
      expect(result.first.weightTotal, 1000.0);
    });

    test('{items:[...]} envelope parses to typed spool list', () async {
      final data = <String, dynamic>{
        'items': <Map<String, dynamic>>[
          {
            'id': 'spool-1',
            'weightTotal': 500.0,
            'weightUsed': 50.0,
            'weightRemaining': 450.0,
            'percentRemaining': 90.0,
            'price': 0.0,
            'notes': '',
            'visibility': 'home',
            'archived': false,
            'materialId': 'mat-1',
          },
        ],
        'total': 1,
        'page': 1,
        'pageSize': 50,
      };
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _resp<dynamic>(data));

      final result = await repo.fetchSpools();
      expect(result, hasLength(1));
      expect(result.first.id, 'spool-1');
    });

    test('Map without items envelope returns []', () async {
      final data = <String, dynamic>{'total': 0};
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _resp<dynamic>(data));

      final result = await repo.fetchSpools();
      expect(result, isEmpty);
    });
  });

  group('path constants — materials not filaments', () {
    test('fetchFilaments calls /printing/materials', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final opts = invocation.positionalArguments[0] as String;
        expect(opts, equals(PrintingApiPaths.materials));
        return _resp<dynamic>(<dynamic>[]);
      });

      await repo.fetchFilaments();
      verify(
        () => dio.get<dynamic>(
          PrintingApiPaths.materials,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('fetchFilament(id) hits /printing/materials/{id}', () async {
      when(
        () => dio.get<Map<String, dynamic>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final opts = invocation.positionalArguments[0] as String;
        expect(opts, equals('/api/v1/printing/materials/mat-7'));
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'mat-7',
          'name': 'PLA',
          'material': 'PLA',
          'density': 1.24,
          'type': 'filament',
        });
      });

      final f = await repo.fetchFilament('mat-7');
      expect(f.id, 'mat-7');
    });
  });
}
