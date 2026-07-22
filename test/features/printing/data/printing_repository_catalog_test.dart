import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/printing_api_paths.dart';
import 'package:hoomi_app/features/printing/data/printing_catalog_controller.dart';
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

  group('phase 155 sync / preview / bulk — error mapping', () {
    test('sync 409 → ConflictException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(409, {'error': 'external catalog disabled'}));

      await expectLater(
        () => repo.syncExternalCatalog(),
        throwsA(isA<ConflictException>()),
      );
    });

    test('sync 422 → ValidationException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(422, {'error': 'upstream shape mismatch'}));

      await expectLater(
        () => repo.syncExternalCatalog(),
        throwsA(isA<ValidationException>()),
      );
    });

    test('sync 502/503/504 → ServerException', () async {
      for (final status in [502, 503, 504]) {
        when(
          () => dio.post<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(_dioError(status, {'error': 'upstream'}));

        await expectLater(
          () => repo.syncExternalCatalog(),
          throwsA(isA<ServerException>()),
        );
      }
    });

    test('preview 400 → ValidationException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(400, {'error': 'missing url'}));

      await expectLater(
        () => repo.previewExternalJson(''),
        throwsA(isA<ValidationException>()),
      );
    });

    test('preview 403 → ForbiddenException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(403, {'error': 'host not allowed: localhost'}));

      await expectLater(
        () => repo.previewExternalJson('https://localhost/x.json'),
        throwsA(isA<ForbiddenException>()),
      );
    });

    test('preview 413 → ServerException for oversize body', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(413, {'error': 'response too large'}));

      await expectLater(
        () => repo.previewExternalJson('https://example.com/big.json'),
        throwsA(isA<ServerException>()),
      );
    });

    test('preview 422 → ValidationException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(422, {'error': 'unsupported shape'}));

      await expectLater(
        () => repo.previewExternalJson('https://example.com/x.json'),
        throwsA(isA<ValidationException>()),
      );
    });

    test('preview 502/504 → ServerException', () async {
      for (final status in [502, 504]) {
        when(
          () => dio.post<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(_dioError(status, {'error': 'upstream'}));

        await expectLater(
          () => repo.previewExternalJson('https://example.com/x.json'),
          throwsA(isA<ServerException>()),
        );
      }
    });

    test('bulk empty → ArgumentError before hitting Dio', () async {
      await expectLater(
        () => repo.bulkImportCatalog(const []),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('bulk above 100 → ArgumentError before hitting Dio', () async {
      final items = List<CatalogCandidate>.generate(
        101,
        (_) => const CatalogCandidate(
          externalId: 'a',
          manufacturerExternalId: 'm',
          manufacturerName: 'M',
          name: 'N',
          material: 'PLA',
          density: 1.24,
          diameter: 1.75,
          colorName: 'C',
        ),
      );
      await expectLater(
        () => repo.bulkImportCatalog(items),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('bulk 422 → ValidationException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(422, {'error': 'items above limit'}));

      await expectLater(
        () => repo.bulkImportCatalog(const [
          CatalogCandidate(
            externalId: 'a',
            manufacturerExternalId: 'm',
            manufacturerName: 'M',
            name: 'N',
            material: 'PLA',
            density: 1.24,
            diameter: 1.75,
            colorName: 'C',
          ),
        ]),
        throwsA(isA<ValidationException>()),
      );
    });
  });

  group('phase 155 path constants', () {
    test('externalSync/externalJsonPreview/externalBulkImport are set', () {
      expect(
        PrintingApiPaths.externalSync,
        equals('/api/v1/printing/external/sync'),
      );
      expect(
        PrintingApiPaths.externalJsonPreview,
        equals('/api/v1/printing/external/json/preview'),
      );
      expect(
        PrintingApiPaths.externalBulkImport,
        equals('/api/v1/printing/external/filaments/bulk-import'),
      );
    });
  });

  group('phase 152/155 direct success paths', () {
    test('browseCatalog parses envelope and forwards query params', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => _resp<dynamic>({
          'items': [
            {
              'id': 'ext-1',
              'name': 'PLA Pro',
              'manufacturer': 'Polymaker',
              'material': 'PLA',
              'density': 1.24,
              'diameter': 1.75,
              'colors': <String>[],
            },
          ],
          'total': 1,
          'page': 1,
          'pageSize': 20,
          'totalPages': 1,
        }),
      );

      final page = await repo.browseCatalog(q: 'pla', page: 1, limit: 20);
      expect(page.items, hasLength(1));
      expect(page.items.first.id, 'ext-1');
      expect(page.items.first.name, 'PLA Pro');
      expect(page.total, 1);
      expect(page.pageSize, 20);
      verify(
        () => dio.get<dynamic>(
          '/api/v1/printing/external/filaments',
          queryParameters: {
            'page': 1,
            'limit': 20,
            'q': 'pla',
          },
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('importCatalogEntry POSTs to the per-id import route', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => _resp<Map<String, dynamic>>({
          'id': 'mat-1',
          'name': 'Custom Name',
          'material': 'PLA',
          'density': 1.24,
          'colors': <String>[],
        }),
      );

      final out = await repo.importCatalogEntry(
        'ext-1',
        const ExternalFilamentImportRequest(name: 'Custom Name'),
      );
      expect(out.id, 'mat-1');
      expect(out.name, 'Custom Name');
      verify(
        () => dio.post<Map<String, dynamic>>(
          '/api/v1/printing/external/filaments/ext-1/import',
          data: {
            'externalId': 'ext-1',
            'name': 'Custom Name',
          },
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('syncExternalCatalog returns synced count + fetchedAt', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => _resp<Map<String, dynamic>>({
          'synced': 42,
          'fetchedAt': '2026-07-22T10:00:00Z',
        }),
      );

      final result = await repo.syncExternalCatalog();
      expect(result.synced, 42);
      expect(result.fetchedAt.toUtc(), DateTime.utc(2026, 7, 22, 10));
      verify(
        () => dio.post<Map<String, dynamic>>(
          '/api/v1/printing/external/sync',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('previewExternalJson sends url and parses preview payload', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => _resp<Map<String, dynamic>>({
          'sourceFormat': 'spoolmandb',
          'items': <Map<String, dynamic>>[],
          'total': 0,
        }),
      );

      final preview = await repo.previewExternalJson('https://example.com/x.json');
      expect(preview.sourceFormat, 'spoolmandb');
      expect(preview.items, isEmpty);
      expect(preview.total, 0);
      verify(
        () => dio.post<Map<String, dynamic>>(
          '/api/v1/printing/external/json/preview',
          data: {'url': 'https://example.com/x.json'},
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('bulkImportCatalog posts items and parses imported/skipped/errors',
        () async {
      const items = [
        CatalogCandidate(
          externalId: 'a',
          manufacturerExternalId: 'm',
          manufacturerName: 'M',
          name: 'N',
          material: 'PLA',
          density: 1.24,
          diameter: 1.75,
          colorName: 'C',
        ),
      ];
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => _resp<Map<String, dynamic>>({
          'imported': [
            {'externalId': 'a', 'id': 'mat-a'},
          ],
          'skipped': <Map<String, dynamic>>[],
          'errors': <Map<String, dynamic>>[],
        }),
      );

      final result = await repo.bulkImportCatalog(items);
      expect(result.imported, hasLength(1));
      expect(result.imported.first.externalId, 'a');
      expect(result.imported.first.id, 'mat-a');
      expect(result.skipped, isEmpty);
      expect(result.errors, isEmpty);
      // Verify the request reached the right path; the items payload is the
      // freezed-generated CatalogCandidate.toJson, which emits all fields
      // including nullable defaults. The shape is exercised by the success
      // path reaching the response parser above — wire-shape stability is
      // covered by the CatalogCandidate unit tests.
      verify(
        () => dio.post<Map<String, dynamic>>(
          '/api/v1/printing/external/filaments/bulk-import',
          data: any(
            named: 'data',
            that: predicate<Map<String, dynamic>>(
              (m) => (m['items'] as List).length == 1 &&
                  (m['items'] as List).first is Map<String, dynamic>,
            ),
          ),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });

  group('controller selection behavior', () {
    test('toggle caps selection at 100', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final controller = container.read(
        printingCatalogControllerProvider.notifier,
      );
      final items = List<ExternalFilament>.generate(
        101,
        (i) => ExternalFilament(
          id: 'id-$i',
          name: 'N$i',
          manufacturer: 'Mfr',
          material: 'PLA',
        ),
      );
      controller.state = controller.state.copyWith(
        status: PrintingCatalogStatus.loaded,
        items: items,
        total: 101,
      );
      for (var i = 0; i < 100; i++) {
        controller.toggleSelection(items[i]);
      }
      expect(controller.state.selectedCount, 100);
      final before = controller.state.error;
      controller.toggleSelection(items[100]);
      expect(controller.state.selectedCount, 100);
      expect(controller.state.error, isNot(before));
      controller.clearSelection();
      expect(controller.state.selectedCount, 0);
    });

    test('toggleVisibleSelection caps at 100', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final controller = container.read(
        printingCatalogControllerProvider.notifier,
      );
      final items = List<ExternalFilament>.generate(
        120,
        (i) => ExternalFilament(
          id: 'id-$i',
          name: 'N$i',
          manufacturer: 'M',
          material: 'PLA',
        ),
      );
      controller.state = controller.state.copyWith(
        status: PrintingCatalogStatus.loaded,
        items: items,
        total: 120,
      );
      controller.toggleVisibleSelection();
      expect(controller.state.selectedCount, 100);
    });
  });
}
