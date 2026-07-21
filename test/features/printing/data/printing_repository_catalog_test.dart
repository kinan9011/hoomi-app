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

DioException _dioError(int status, Map<String, dynamic> body) => DioException(
      requestOptions: _options(),
      response: Response<dynamic>(
        requestOptions: _options(),
        statusCode: status,
        data: body,
      ),
      type: DioExceptionType.badResponse,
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

  group('browseCatalog — query + envelope', () {
    test('sends q/page/limit and parses page.items', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured =
            invocation.namedArguments[#queryParameters] as Map<String, dynamic>;
        return _resp<dynamic>(<String, dynamic>{
          'items': <Map<String, dynamic>>[
            {
              'id': 'ext-1',
              'name': 'Galaxy Black',
              'manufacturer': 'Polymaker',
              'material': 'PLA',
              'colors': ['#000000'],
              'density': 1.24,
            },
          ],
          'total': 42,
          'page': 1,
          'pageSize': 20,
          'totalPages': 3,
        });
      });

      final result = await repo.browseCatalog(q: 'black', page: 2, limit: 20);

      expect(captured, equals({'q': 'black', 'page': 2, 'limit': 20}));
      expect(result.items, hasLength(1));
      expect(result.items.first.id, 'ext-1');
      expect(result.total, 42);
      expect(result.page, 1);
      expect(result.totalPages, 3);
    });

    test('omits q from wire when empty', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured =
            invocation.namedArguments[#queryParameters] as Map<String, dynamic>;
        return _resp<dynamic>(<String, dynamic>{
          'items': <Map<String, dynamic>>[],
          'total': 0,
          'page': 1,
          'pageSize': 20,
          'totalPages': 0,
        });
      });

      await repo.browseCatalog();

      expect(captured!.containsKey('q'), isFalse);
      expect(captured!['page'], 1);
      expect(captured!['limit'], 20);
    });

    test('bare-list body falls back to items-only page', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<dynamic>(<Map<String, dynamic>>[
          {
            'id': 'ext-1',
            'name': 'A',
            'manufacturer': 'X',
            'material': 'PLA',
          },
        ]),
      );

      final result = await repo.browseCatalog();

      expect(result.items, hasLength(1));
      expect(result.page, 1);
      expect(result.pageSize, 20);
      expect(result.totalPages, 1);
    });

    test('uses externalFilaments path', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final path = invocation.positionalArguments[0] as String;
        expect(path, equals(PrintingApiPaths.externalFilaments));
        return _resp<dynamic>(<String, dynamic>{
          'items': <Map<String, dynamic>>[],
          'total': 0,
          'page': 1,
          'pageSize': 20,
          'totalPages': 0,
        });
      });

      await repo.browseCatalog();
    });
  });

  group('importCatalogEntry — wire shape + status mapping', () {
    test('POSTs to importExternalFilament(id) with merged body', () async {
      String? capturedPath;
      Map<String, dynamic>? capturedBody;
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedPath = invocation.positionalArguments[0] as String;
        capturedBody = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'mat-1',
          'name': 'Galaxy Black',
          'material': 'PLA',
          'density': 1.24,
          'type': 'filament',
        });
      });

      final out = await repo.importCatalogEntry(
        'ext-1',
        const ExternalFilamentImportRequest(
          name: 'Galaxy Black Override',
          colors: ['#111111'],
        ),
      );

      expect(capturedPath, equals('/api/v1/printing/external/filaments/ext-1/import'));
      expect(capturedBody!['externalId'], 'ext-1');
      expect(capturedBody!['name'], 'Galaxy Black Override');
      expect(capturedBody!['colors'], ['#111111']);
      // Unset fields omitted (D-08).
      expect(capturedBody!.containsKey('material'), isFalse);
      expect(capturedBody!.containsKey('density'), isFalse);
      expect(capturedBody!.containsKey('diameter'), isFalse);
      expect(out.id, 'mat-1');
    });

    test('omits empty colors list (D-08)', () async {
      Map<String, dynamic>? capturedBody;
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedBody = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'mat-1',
          'name': 'Galaxy Black',
          'material': 'PLA',
          'density': 1.24,
          'type': 'filament',
        });
      });

      await repo.importCatalogEntry(
        'ext-1',
        const ExternalFilamentImportRequest(),
      );

      expect(capturedBody!.containsKey('colors'), isFalse);
    });

    test('422 → ValidationException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        _dioError(422, <String, dynamic>{
          'error': 'external_id already linked',
        }),
      );

      await expectLater(
        () => repo.importCatalogEntry(
          'ext-1',
          const ExternalFilamentImportRequest(),
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('404 → NotFoundException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        _dioError(404, <String, dynamic>{
          'error': 'catalog entry not found',
        }),
      );

      await expectLater(
        () => repo.importCatalogEntry(
          'ext-gone',
          const ExternalFilamentImportRequest(),
        ),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('phase 155 catalog operations', () {
    test('syncExternalCatalog parses sync result', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<Map<String, dynamic>>({
          'synced': 6421,
          'fetchedAt': '2026-07-19T12:00:00Z',
        }),
      );

      final result = await repo.syncExternalCatalog();

      expect(result.synced, 6421);
      expect(result.fetchedAt, DateTime.utc(2026, 7, 19, 12));
    });

    test('previewExternalJson sends URL and parses candidates', () async {
      Map<String, dynamic>? body;
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        body = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>({
          'sourceFormat': 'compiled',
          'items': [
            {
              'externalId': 'ext-1',
              'manufacturerExternalId': 'mfr-1',
              'manufacturerName': 'eSun',
              'name': 'PLA Black',
              'material': 'PLA',
              'density': 1.24,
              'diameter': 1.75,
              'colorName': 'Black',
              'colors': ['#000000'],
            },
          ],
          'total': 1,
        });
      });

      final result = await repo.previewExternalJson('https://example.com/a.json');

      expect(body, {'url': 'https://example.com/a.json'});
      expect(result.items.single.externalId, 'ext-1');
    });

    test('bulkImportCatalog preserves mixed outcomes', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<Map<String, dynamic>>({
          'imported': [
            {'externalId': 'ok', 'id': 'fil-1'},
          ],
          'skipped': [
            {'externalId': 'dup', 'reason': 'already_imported'},
          ],
          'errors': [
            {'externalId': 'bad', 'error': 'invalid density'},
          ],
        }),
      );

      final result = await repo.bulkImportCatalog([
        const CatalogCandidate(
          externalId: 'ok',
          manufacturerExternalId: 'mfr-1',
          manufacturerName: 'eSun',
          name: 'PLA Black',
          material: 'PLA',
          density: 1.24,
          diameter: 1.75,
          colorName: 'Black',
          colors: ['#000000'],
        ),
      ]);

      expect(result.imported, hasLength(1));
      expect(result.skipped.single.reason, 'already_imported');
      expect(result.errors.single.error, 'invalid density');
    });
  });

  group('path constants', () {
    test('importExternalFilament interpolates id', () {
      expect(
        PrintingApiPaths.importExternalFilament('ext-42'),
        equals('/api/v1/printing/external/filaments/ext-42/import'),
      );
    });

    test('externalMaterials alias path', () {
      expect(
        PrintingApiPaths.externalMaterials,
        equals('/api/v1/printing/external/materials'),
      );
    });
  });
}