// ignore_for_file: prefer_const_constructors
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

DioException _dioError(int status, Map<String, dynamic> body) => DioException(
  requestOptions: _options(),
  response: Response<dynamic>(
    requestOptions: _options(),
    statusCode: status,
    data: body,
  ),
  type: DioExceptionType.badResponse,
);

Map<String, dynamic> _presetJson({
  String id = 'preset-1',
  String name = 'Drawer Labels',
  String paperSize = 'custom',
  double? widthMm = 70.0,
  double? heightMm = 50.0,
  int columns = 3,
  int rows = 8,
  double marginTopMm = 5.0,
  double marginRightMm = 5.0,
  double marginBottomMm = 5.0,
  double marginLeftMm = 5.0,
  int perItemCopies = 1,
  String template = 'default',
  String qrDisplayMode = 'both',
  String createdAt = '2026-07-18T10:00:00.000Z',
  String updatedAt = '2026-07-18T10:00:00.000Z',
}) => {
  'id': id,
  'name': name,
  'paperSize': paperSize,
  'widthMm': widthMm,
  'heightMm': heightMm,
  'columns': columns,
  'rows': rows,
  'marginTopMm': marginTopMm,
  'marginRightMm': marginRightMm,
  'marginBottomMm': marginBottomMm,
  'marginLeftMm': marginLeftMm,
  'perItemCopies': perItemCopies,
  'template': template,
  'qrDisplayMode': qrDisplayMode,
  'createdAt': createdAt,
  'updatedAt': updatedAt,
};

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

  group('fetchLabelPresets', () {
    test('parses bare-list body into typed LabelPreset list', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<dynamic>(<Map<String, dynamic>>[
          _presetJson(id: 'p1'),
          _presetJson(id: 'p2', name: 'A4 Sheet'),
        ]),
      );

      final result = await repo.fetchLabelPresets();
      expect(result, hasLength(2));
      expect(result.first.id, 'p1');
      expect(result.first.name, 'Drawer Labels');
      expect(result.first.paperSize, PaperSize.custom);
      expect(result.first.qrDisplayMode, QRDisplayMode.both);
      expect(result[1].name, 'A4 Sheet');
    });

    test('parses {items:[...]} envelope into typed LabelPreset list', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<dynamic>(<String, dynamic>{
          'items': <Map<String, dynamic>>[_presetJson(id: 'p1')],
        }),
      );

      final result = await repo.fetchLabelPresets();
      expect(result, hasLength(1));
      expect(result.first.id, 'p1');
    });

    test('sends page and limit on the wire', () async {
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
        return _resp<dynamic>(<Map<String, dynamic>>[]);
      });

      await repo.fetchLabelPresets(page: 3, limit: 25);
      expect(captured, equals({'page': 3, 'limit': 25}));
    });
  });

  group('fetchLabelPreset(id)', () {
    test('returns parsed single preset', () async {
      when(
        () => dio.get<Map<String, dynamic>>(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _resp<Map<String, dynamic>>(_presetJson()));

      final result = await repo.fetchLabelPreset('preset-1');
      expect(result.id, 'preset-1');
      expect(result.paperSize, PaperSize.custom);
    });

    test('throws NotFoundException on 404', () async {
      when(
        () => dio.get<Map<String, dynamic>>(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(404, {'error': 'not found'}));

      await expectLater(
        repo.fetchLabelPreset('missing'),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('createLabelPreset', () {
    test(
      'parses 201 response into LabelPreset with id and timestamps',
      () async {
        Map<String, dynamic>? captured;
        when(
          () => dio.post<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((invocation) async {
          captured = invocation.namedArguments[#data] as Map<String, dynamic>;
          return _resp<Map<String, dynamic>>(
            _presetJson(id: 'new-id'),
            status: 201,
          );
        });

        final result = await repo.createLabelPreset(
          const LabelPresetCreate(
            name: 'Drawer Labels',
            paperSize: PaperSize.custom,
            widthMm: 70.0,
            heightMm: 50.0,
          ),
        );
        expect(result.id, 'new-id');
        expect(captured!['name'], 'Drawer Labels');
        expect(captured!['paperSize'], 'custom');
        expect(captured!['widthMm'], 70.0);
        expect(captured!['heightMm'], 50.0);
      },
    );

    test(
      'throws ValidationException with backend message on 422 custom-missing-dims',
      () async {
        when(
          () => dio.post<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(
          _dioError(422, {
            'error': 'paperSize custom requires widthMm and heightMm',
          }),
        );

        await expectLater(
          repo.createLabelPreset(
            const LabelPresetCreate(name: 'X', paperSize: PaperSize.custom),
          ),
          throwsA(
            isA<ValidationException>().having(
              (e) => e.message,
              'message',
              contains('widthMm'),
            ),
          ),
        );
      },
    );

    test('throws ValidationException on 422 duplicate name', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        _dioError(422, {
          'error': 'label preset name already exists in this group',
        }),
      );

      await expectLater(
        repo.createLabelPreset(
          const LabelPresetCreate(name: 'X', paperSize: PaperSize.a4),
        ),
        throwsA(
          isA<ValidationException>().having(
            (e) => e.message,
            'message',
            contains('already exists'),
          ),
        ),
      );
    });
  });

  group('updateLabelPreset', () {
    test('parses 200 response', () async {
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<Map<String, dynamic>>(
          _presetJson(id: 'preset-1', name: 'Updated'),
        ),
      );

      final result = await repo.updateLabelPreset(
        'preset-1',
        const LabelPresetUpdate(name: 'Updated', paperSize: PaperSize.a4),
      );
      expect(result.name, 'Updated');
    });

    test('throws NotFoundException on 404', () async {
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(404, {'error': 'not found'}));

      await expectLater(
        repo.updateLabelPreset(
          'missing',
          const LabelPresetUpdate(name: 'X', paperSize: PaperSize.a4),
        ),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('throws ValidationException on 422', () async {
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioError(422, {'error': 'invalid'}));
      await expectLater(
        repo.updateLabelPreset(
          'preset-1',
          const LabelPresetUpdate(name: 'X', paperSize: PaperSize.custom),
        ),
        throwsA(isA<ValidationException>()),
      );
    });
  });

  group('deleteLabelPreset', () {
    test('completes on 204', () async {
      when(
        () => dio.delete<void>(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _resp<void>(null, status: 204));

      await repo.deleteLabelPreset('preset-1');
    });

    test('throws NotFoundException on 404', () async {
      when(
        () => dio.delete<void>(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(_dioError(404, {'error': 'not found'}));

      await expectLater(
        repo.deleteLabelPreset('missing'),
        throwsA(isA<NotFoundException>()),
      );
    });
  });
}
