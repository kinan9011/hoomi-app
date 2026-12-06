import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/printing/data/printing_catalog_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/exceptions.dart';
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
          queryParameters: {'page': 1, 'limit': 20, 'q': 'pla'},
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('browseCatalog captures sourceId per item from the wire', () async {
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
              'source_id': 'src-1',
              'source_kind': 'builtin_spoolmandb',
            },
            {
              'id': 'ext-2',
              'name': 'PETG',
              'manufacturer': 'Acme',
              'material': 'PETG',
              'density': 1.27,
              'diameter': 1.75,
              'colors': <String>[],
              'source_id': 'src-2',
            },
          ],
          'total': 2,
          'page': 1,
          'pageSize': 20,
          'totalPages': 1,
        }),
      );

      final page = await repo.browseCatalog();
      expect(page.items, hasLength(2));
      expect(page.items[0].sourceId, 'src-1');
      expect(page.items[0].sourceKind, CatalogSourceKind.builtinSpoolmandb);
      expect(page.items[1].sourceId, 'src-2');
      expect(page.items[1].sourceKind, isNull);
    });

    test('browseCatalog with source filter still scopes the row list and '
        'captures sourceId on each item', () async {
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
              'source_id': 'src-1',
            },
          ],
          'total': 1,
          'page': 1,
          'pageSize': 20,
          'totalPages': 1,
        }),
      );

      final page = await repo.browseCatalog(sourceId: 'src-1');
      expect(page.items.first.sourceId, 'src-1');
      verify(
        () => dio.get<dynamic>(
          '/api/v1/printing/external/filaments',
          queryParameters: {'page': 1, 'limit': 20, 'sourceId': 'src-1'},
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('browseCatalog forwards Vue facet filters (sourceId/material/'
        'manufacturer/diameter/densityMin/densityMax/color)', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => _resp<dynamic>({
          'items': <Map<String, dynamic>>[],
          'total': 0,
          'page': 1,
          'pageSize': 20,
          'totalPages': 0,
        }),
      );

      await repo.browseCatalog(
        page: 2,
        limit: 50,
        sourceId: 'src-1',
        material: 'PLA',
        manufacturer: 'Polymaker',
        diameter: 1.75,
        densityMin: 1.1,
        densityMax: 1.4,
        color: '#ff0000',
      );

      verify(
        () => dio.get<dynamic>(
          '/api/v1/printing/external/filaments',
          queryParameters: {
            'page': 2,
            'limit': 50,
            'sourceId': 'src-1',
            'material': 'PLA',
            'manufacturer': 'Polymaker',
            'diameter': 1.75,
            'densityMin': 1.1,
            'densityMax': 1.4,
            'color': '#ff0000',
          },
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('importCatalogEntry POSTs overrides-only body (Vue parity)', () async {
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
          data: {'name': 'Custom Name'},
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test(
      'importCatalogEntry with sourceId forwards ?sourceId on the URL',
      () async {
        when(
          () => dio.post<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            queryParameters: any(named: 'queryParameters'),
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

        await repo.importCatalogEntry(
          'a6fcff3c-db27-4cad-9d3a-701287b69e1d',
          const ExternalFilamentImportRequest(name: 'Custom Name'),
          sourceId: 'src-1',
        );

        final captured = verify(
          () => dio.post<Map<String, dynamic>>(
            captureAny(),
            data: any(
              named: 'data',
              that: predicate<Map<String, dynamic>>(
                (m) => m['name'] == 'Custom Name',
              ),
            ),
            queryParameters: captureAny(named: 'queryParameters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).captured;
        expect(
          captured.first,
          '/api/v1/printing/external/filaments/'
          'a6fcff3c-db27-4cad-9d3a-701287b69e1d/import',
        );
        final params = captured.last as Map<String, dynamic>;
        expect(params['sourceId'], 'src-1');
      },
    );

    test(
      'importCatalogEntry without sourceId omits ?sourceId (legacy path)',
      () async {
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
          }),
        );

        await repo.importCatalogEntry(
          'ext-1',
          const ExternalFilamentImportRequest(name: 'Custom Name'),
        );

        verify(
          () => dio.post<Map<String, dynamic>>(
            '/api/v1/printing/external/filaments/ext-1/import',
            data: {'name': 'Custom Name'},
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        verifyNever(
          () => dio.post<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            queryParameters: any(named: 'queryParameters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
      },
    );

    test('importCatalogEntry 409 with candidate+existing throws '
        'FilamentNameConflictException carrying parsed payloads', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        _dioError(409, {
          'error': 'printing: filament name already exists in group',
          'externalId': '3dxtech_asa_3dxmaxblack_1000_175_p',
          'candidate': {
            'externalId': '3dxtech_asa_3dxmaxblack_1000_175_p',
            'manufacturerExternalId':
                'spoolmandb-mfr-06c7320634c4d6876a5430a1454706d7',
            'manufacturerName': '3DXTECH',
            'name': '3DXMAX Black',
            'material': 'ASA',
            'density': 1.07,
            'diameter': 1.75,
            'colorName': '3DXMAX Black',
            'colors': ['#000000'],
            'netWeight': 1000,
            'spoolWeight': 340,
          },
          'existing': {
            'id': 'ebab0d55-ddbe-444e-b518-22814f976666',
            'name': '3DXMAX Black',
            'material': 'ASA',
            'manufacturerId': '1670bc1e-995b-498d-bf42-e284ea6736ae',
            'manufacturer': {
              'id': '1670bc1e-995b-498d-bf42-e284ea6736ae',
              'name': '3DXTECH',
              'comment': '',
              'externalId': 'spoolmandb-mfr-06c7320634c4d6876a5430a1454706d7',
            },
            'colorName': '3DXMAX Black',
            'colors': ['#000000'],
            'diameter': 2.85,
            'density': 1.07,
            'type': 'filament',
            'netWeight': 4000,
            'spoolWeight': 1000,
            'comment': '',
            'externalId': '3dxtech_asa_3dxmaxblack_4000_285_p',
          },
        }),
      );

      try {
        await repo.importCatalogEntry(
          '3dxtech_asa_3dxmaxblack_1000_175_p',
          const ExternalFilamentImportRequest(),
        );
        fail('expected FilamentNameConflictException');
      } on FilamentNameConflictException catch (e) {
        expect(e.externalId, '3dxtech_asa_3dxmaxblack_1000_175_p');
        expect(e.candidate.diameter, 1.75);
        expect(e.candidate.netWeight, 1000);
        expect(e.existing.id, 'ebab0d55-ddbe-444e-b518-22814f976666');
        expect(e.existing.diameter, 2.85);
        expect(e.existing.netWeight, 4000);
      }
    });

    test('importCatalogEntry 409 without candidate/existing falls back to '
        'generic ConflictException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(409, {'error': 'unknown conflict'}));
      await expectLater(
        () => repo.importCatalogEntry(
          'ext-1',
          const ExternalFilamentImportRequest(),
        ),
        throwsA(isA<ConflictException>()),
      );
    });

    // PRT5: the name clash is 409 `{code: filament_name_conflict, existing,
    // candidate}` (no externalId in the body).
    test('importCatalogEntry 409 filament_name_conflict throws '
        'FilamentNameConflictException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        _dioError(409, {
          'error': 'printing: filament name already exists in group',
          'code': 'filament_name_conflict',
          'candidate': {
            'externalId': 'ext-9',
            'manufacturerExternalId': 'mfr-1',
            'manufacturerName': 'ACME',
            'name': 'Black',
            'material': 'PLA',
            'density': 1.24,
            'diameter': 1.75,
            'colorName': 'Black',
            'colors': ['#000000'],
          },
          'existing': {'id': 'fil-1', 'name': 'Black', 'material': 'PLA'},
        }),
      );
      await expectLater(
        () => repo.importCatalogEntry(
          'ext-9',
          const ExternalFilamentImportRequest(),
        ),
        throwsA(
          isA<FilamentNameConflictException>()
              .having((e) => e.externalId, 'externalId', 'ext-9')
              .having((e) => e.existing.id, 'existing.id', 'fil-1'),
        ),
      );
    });

    test('importCatalogEntry plain 422 stays a ValidationException', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(422, {'error': 'already imported'}));
      await expectLater(
        () => repo.importCatalogEntry(
          'ext-1',
          const ExternalFilamentImportRequest(),
        ),
        throwsA(isA<ValidationException>()),
      );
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

    test('syncExternalCatalog parses optional skipped count and error rows '
        'returned by the backend', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => _resp<Map<String, dynamic>>({
          'synced': 3,
          'skipped': 1,
          'errors': [
            {'row': 7, 'message': 'invalid density'},
          ],
          'fetchedAt': '2026-07-22T10:00:00Z',
        }),
      );

      final result = await repo.syncExternalCatalog();
      expect(result.synced, 3);
      expect(result.skipped, 1);
      expect(result.errors, hasLength(1));
      expect(result.errors.first.row, 7);
      expect(result.errors.first.message, 'invalid density');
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

      final preview = await repo.previewExternalJson(
        'https://example.com/x.json',
      );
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

    test(
      'bulkImportCatalog forwards per-row sourceId in the items body',
      () async {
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
            'conflicts': <Map<String, dynamic>>[],
          }),
        );

        await repo.bulkImportCatalog(const [
          CatalogCandidate(
            externalId: 'a',
            manufacturerExternalId: 'm',
            manufacturerName: 'M',
            name: 'N',
            material: 'PLA',
            density: 1.24,
            diameter: 1.75,
            colorName: 'C',
            sourceId: 'src-1',
          ),
          CatalogCandidate(
            externalId: 'b',
            manufacturerExternalId: 'm',
            manufacturerName: 'M',
            name: 'N2',
            material: 'PETG',
            density: 1.27,
            diameter: 1.75,
            colorName: 'C',
            sourceId: 'src-2',
          ),
        ]);

        verify(
          () => dio.post<Map<String, dynamic>>(
            '/api/v1/printing/external/filaments/bulk-import',
            data: any(
              named: 'data',
              that: predicate<Map<String, dynamic>>((m) {
                final items = m['items'] as List;
                return items.length == 2 &&
                    (items.first as Map)['sourceId'] == 'src-1' &&
                    (items.last as Map)['sourceId'] == 'src-2';
              }),
            ),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test('bulkImportCatalog posts items and parses imported/skipped/errors/'
        'conflicts', () async {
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
          'conflicts': [
            {
              'externalId': 'a',
              'existing': {'id': 'mat-x', 'name': 'Old'},
              'candidate': {
                'externalId': 'a',
                'manufacturerExternalId': 'm',
                'manufacturerName': 'M',
                'name': 'N',
                'material': 'PLA',
                'density': 1.24,
                'diameter': 1.75,
                'colorName': 'C',
                'colors': <String>[],
              },
            },
          ],
        }),
      );

      final result = await repo.bulkImportCatalog(items);
      expect(result.imported, hasLength(1));
      expect(result.imported.first.externalId, 'a');
      expect(result.imported.first.id, 'mat-a');
      expect(result.skipped, isEmpty);
      expect(result.errors, isEmpty);
      expect(result.conflicts, hasLength(1));
      expect(result.conflicts.first.externalId, 'a');
      expect(result.conflicts.first.existing.id, 'mat-x');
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
              (m) =>
                  (m['items'] as List).length == 1 &&
                  (m['items'] as List).first is Map<String, dynamic>,
            ),
          ),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test(
      'bulkResolveExternalFilaments POSTs resolutions to bulk-resolve',
      () async {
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
            'conflicts': <Map<String, dynamic>>[],
          }),
        );

        const resolutions = [
          ConflictResolutionOut(
            externalId: 'a',
            candidate: CatalogCandidate(
              externalId: 'a',
              manufacturerExternalId: 'm',
              manufacturerName: 'M',
              name: 'N',
              material: 'PLA',
              density: 1.24,
              diameter: 1.75,
              colorName: 'C',
            ),
            action: ConflictAction.replace,
          ),
        ];

        final result = await repo.bulkResolveExternalFilaments(resolutions);
        expect(result.imported.first.externalId, 'a');
        verify(
          () => dio.post<Map<String, dynamic>>(
            '/api/v1/printing/external/filaments/bulk-resolve',
            data: any(
              named: 'data',
              that: predicate<Map<String, dynamic>>(
                (m) => (m['resolutions'] as List).length == 1,
              ),
            ),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'fetchCatalogFacets GETs /external/filaments/facets with filters',
      () async {
        when(
          () => dio.get<Map<String, dynamic>>(
            any(),
            queryParameters: any(named: 'queryParameters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (invocation) async => _resp<Map<String, dynamic>>({
            'materials': ['PLA', 'PETG'],
            'manufacturers': ['Polymaker'],
            'diameters': [1.75, 2.85],
            'colors': ['#ff0000'],
          }),
        );

        final facets = await repo.fetchCatalogFacets(
          sourceId: 'src-1',
          material: 'PLA',
          manufacturer: 'Polymaker',
          diameter: 1.75,
          densityMin: 1.1,
          densityMax: 1.4,
          color: '#ff0000',
        );
        expect(facets.materials, ['PLA', 'PETG']);
        expect(facets.manufacturers, ['Polymaker']);
        expect(facets.diameters, [1.75, 2.85]);
        expect(facets.colors, ['#ff0000']);
        verify(
          () => dio.get<Map<String, dynamic>>(
            '/api/v1/printing/external/filaments/facets',
            queryParameters: {
              'sourceId': 'src-1',
              'material': 'PLA',
              'manufacturer': 'Polymaker',
              'diameter': 1.75,
              'densityMin': 1.1,
              'densityMax': 1.4,
              'color': '#ff0000',
            },
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );
  });

  group('catalog sources — Vue parity', () {
    test(
      'listCatalogSources GETs /catalog/sources with optional filter',
      () async {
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
                'id': 'src-1',
                'name': 'Official',
                'kind': 'builtin_spoolmandb',
                'url': 'https://github.com/...',
                'enabled': true,
                'createdAt': '2026-01-01T00:00:00Z',
                'updatedAt': '2026-01-01T00:00:00Z',
              },
            ],
            'total': 1,
            'page': 1,
            'pageSize': 100,
          }),
        );

        final sources = await repo.listCatalogSources(enabledOnly: true);
        expect(sources, hasLength(1));
        expect(sources.first.id, 'src-1');
        expect(sources.first.kind, CatalogSourceKind.builtinSpoolmandb);
        verify(
          () => dio.get<dynamic>(
            '/api/v1/printing/catalog/sources',
            queryParameters: {'enabledOnly': 'true', 'page': 1, 'limit': 100},
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'createCatalogSource POSTs the source body and parses the response',
      () async {
        when(
          () => dio.post<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (invocation) async => _resp<Map<String, dynamic>>({
            'id': 'src-2',
            'name': 'Custom',
            'kind': 'json_url',
            'url': 'https://example.com/x.json',
            'enabled': true,
            'createdAt': '2026-01-01T00:00:00Z',
            'updatedAt': '2026-01-01T00:00:00Z',
          }),
        );

        final source = await repo.createCatalogSource(
          const CatalogSourceCreate(
            name: 'Custom',
            kind: CatalogSourceKind.jsonUrl,
            url: 'https://example.com/x.json',
          ),
        );
        expect(source.id, 'src-2');
        verify(
          () => dio.post<Map<String, dynamic>>(
            '/api/v1/printing/catalog/sources',
            data: any(
              named: 'data',
              that: predicate<Map<String, dynamic>>(
                (m) =>
                    m['name'] == 'Custom' &&
                    m['kind'] == 'json_url' &&
                    m['url'] == 'https://example.com/x.json',
              ),
            ),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test('updateCatalogSource PUTs the source body', () async {
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => _resp<Map<String, dynamic>>({
          'id': 'src-1',
          'name': 'Renamed',
          'kind': 'builtin_spoolmandb',
          'url': 'https://github.com/...',
          'enabled': false,
          'createdAt': '2026-01-01T00:00:00Z',
          'updatedAt': '2026-02-01T00:00:00Z',
        }),
      );

      final updated = await repo.updateCatalogSource(
        'src-1',
        const CatalogSourceUpdate(name: 'Renamed', enabled: false),
      );
      expect(updated.enabled, false);
      verify(
        () => dio.put<Map<String, dynamic>>(
          '/api/v1/printing/catalog/sources/src-1',
          data: any(
            named: 'data',
            that: predicate<Map<String, dynamic>>(
              (m) => m['name'] == 'Renamed' && m['enabled'] == false,
            ),
          ),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('deleteCatalogSource DELETEs the source by id', () async {
      when(
        () => dio.delete<void>(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (invocation) async =>
            Response<void>(requestOptions: _options(), statusCode: 204),
      );

      await repo.deleteCatalogSource('src-1');
      verify(
        () => dio.delete<void>(
          '/api/v1/printing/catalog/sources/src-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('refreshCatalogSource POSTs {id} to /sources/{id}/refresh', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => _resp<Map<String, dynamic>>({
          'synced': 12,
          'skipped': 0,
          'fetchedAt': '2026-02-01T00:00:00Z',
        }),
      );

      final result = await repo.refreshCatalogSource('src-1');
      expect(result.synced, 12);
      verify(
        () => dio.post<Map<String, dynamic>>(
          '/api/v1/printing/catalog/sources/src-1/refresh',
          data: {'id': 'src-1'},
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
