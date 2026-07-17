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

  group('fetchExtraFieldDefs()', () {
    test('no query params; parses {items:[...]} envelope', () async {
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
              'id': 'def-1',
              'entityType': 'spool',
              'name': 'bin',
              'fieldType': 'text',
              'choices': <String>[],
              'multiChoice': false,
              'sortOrder': 0,
              'createdAt': '2024-01-01T00:00:00Z',
              'updatedAt': '2024-01-01T00:00:00Z',
            },
          ],
        }),
      );

      final result = await repo.fetchExtraFieldDefs(entity: 'spool');
      expect(result, hasLength(1));
      expect(result.first.name, 'bin');
    });

    test('omitting entity still hits /extra-field-defs (no query)', () async {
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

      await repo.fetchExtraFieldDefs();
      expect(captured, isNull, reason: 'no query params when entity omitted');
    });

    test('entity=spool appends ?entity=spool', () async {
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

      await repo.fetchExtraFieldDefs(entity: 'spool');
      expect(captured, isNotNull);
      expect(captured!['entity'], 'spool');
    });

    test('parses bare list shape too', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<dynamic>(<Map<String, dynamic>>[
          {
            'id': 'def-1',
            'entityType': 'filament',
            'name': 'bin',
            'fieldType': 'text',
            'createdAt': '2024-01-01T00:00:00Z',
            'updatedAt': '2024-01-01T00:00:00Z',
          },
        ]),
      );

      final result = await repo.fetchExtraFieldDefs(entity: 'filament');
      expect(result, hasLength(1));
      expect(result.first.entityType, 'filament');
    });
  });

  group('createExtraFieldDef', () {
    test('POSTs body to /extra-field-defs and parses Out', () async {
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
          'id': 'def-new',
          'entityType': 'spool',
          'name': 'bin',
          'fieldType': 'text',
          'choices': <String>[],
          'multiChoice': false,
          'sortOrder': 0,
          'createdAt': '2024-01-01T00:00:00Z',
          'updatedAt': '2024-01-01T00:00:00Z',
        });
      });

      final out = await repo.createExtraFieldDef(
        ExtraFieldDefCreate(
          entityType: 'spool',
          name: 'bin',
          fieldType: 'text',
        ),
      );

      expect(out.id, 'def-new');
      expect(captured!['entityType'], 'spool');
      expect(captured!['name'], 'bin');
      expect(captured!['fieldType'], 'text');
    });
  });

  group('updateExtraFieldDef', () {
    test('PUTs to /extra-field-defs/{id} with body', () async {
      Map<String, dynamic>? captured;
      String? capturedPath;
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedPath = invocation.positionalArguments[0] as String;
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'def-1',
          'entityType': 'spool',
          'name': 'bin_label',
          'fieldType': 'text',
          'choices': <String>[],
          'multiChoice': false,
          'sortOrder': 0,
          'createdAt': '2024-01-01T00:00:00Z',
          'updatedAt': '2024-01-15T00:00:00Z',
        });
      });

      final out = await repo.updateExtraFieldDef(
        'def-1',
        ExtraFieldDefUpdate(name: 'bin_label', fieldType: 'text'),
      );

      expect(out.name, 'bin_label');
      expect(capturedPath, PrintingApiPaths.extraFieldDef('def-1'));
      expect(
        captured!.containsKey('entityType'),
        isFalse,
        reason: 'Update body must not contain entityType',
      );
      expect(captured!['name'], 'bin_label');
    });
  });

  group('deleteExtraFieldDef', () {
    test('DELETEs /extra-field-defs/{id}', () async {
      String? capturedPath;
      when(
        () => dio.delete<void>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedPath = invocation.positionalArguments[0] as String;
        return _resp<void>(null);
      });

      await repo.deleteExtraFieldDef('def-1');
      expect(capturedPath, PrintingApiPaths.extraFieldDef('def-1'));
    });

    test('401 propagates as AuthException', () async {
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
            statusCode: 401,
          ),
          type: DioExceptionType.badResponse,
        ),
      );

      expect(
        () => repo.deleteExtraFieldDef('def-1'),
        throwsA(isA<AppException>()),
      );
    });
  });
}
