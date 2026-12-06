import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/printing_api_paths.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

RequestOptions _options() => RequestOptions(path: '', extra: const {});

Response<T> _resp<T>(T data, {int status = 200}) =>
    Response<T>(requestOptions: _options(), data: data, statusCode: status);

DioException _dioErr(int status) => DioException(
  requestOptions: _options(),
  response: Response<dynamic>(requestOptions: _options(), statusCode: status),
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

  group('fetchSpoolLabel', () {
    test('no query param by default', () async {
      Map<String, dynamic>? capturedQuery;
      String? capturedPath;
      when(
        () => dio.get<List<int>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedPath = invocation.positionalArguments[0] as String;
        capturedQuery =
            invocation.namedArguments[#queryParameters]
                as Map<String, dynamic>?;
        return _resp<List<int>>(<int>[0x89, 0x50, 0x4E, 0x47]);
      });

      final bytes = await repo.fetchSpoolLabel('spool-1');
      expect(bytes, isA<Uint8List>());
      expect(bytes.length, 4);
      expect(capturedPath, PrintingApiPaths.spoolLabel('spool-1'));
      expect(capturedQuery, isNull);
    });

    test('print:true appends ?print=true', () async {
      Map<String, dynamic>? capturedQuery;
      when(
        () => dio.get<List<int>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedQuery =
            invocation.namedArguments[#queryParameters]
                as Map<String, dynamic>?;
        return _resp<List<int>>(<int>[0x01, 0x02]);
      });

      final bytes = await repo.fetchSpoolLabel('spool-1', print: true);
      expect(bytes, isA<Uint8List>());
      expect(capturedQuery, isNotNull);
      expect(capturedQuery!['print'], 'true');
    });

    test('print:false omits query param', () async {
      Map<String, dynamic>? capturedQuery;
      when(
        () => dio.get<List<int>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedQuery =
            invocation.namedArguments[#queryParameters]
                as Map<String, dynamic>?;
        return _resp<List<int>>(<int>[0x01]);
      });

      await repo.fetchSpoolLabel('spool-1', print: false);
      expect(capturedQuery, isNull);
    });

    test('uses bytes response type', () async {
      Options? capturedOptions;
      when(
        () => dio.get<List<int>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedOptions = invocation.namedArguments[#options] as Options?;
        return _resp<List<int>>(<int>[0x89]);
      });

      await repo.fetchSpoolLabel('spool-1');
      expect(capturedOptions?.responseType, ResponseType.bytes);
    });

    test('401 propagates as AppException', () async {
      when(
        () => dio.get<List<int>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioErr(401));

      expect(
        () => repo.fetchSpoolLabel('spool-1'),
        throwsA(isA<AppException>()),
      );
    });
  });

  group('fetchItemLabel', () {
    test('GET /labelmaker/item/{id} returns Uint8List', () async {
      String? capturedPath;
      when(
        () => dio.get<List<int>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedPath = invocation.positionalArguments[0] as String;
        return _resp<List<int>>(<int>[0xCA, 0xFE, 0xBA, 0xBE]);
      });

      final bytes = await repo.fetchItemLabel('item-42');
      expect(bytes, isA<Uint8List>());
      expect(bytes.length, 4);
      expect(capturedPath, PrintingApiPaths.itemLabel('item-42'));
    });

    test('401 propagates', () async {
      when(
        () => dio.get<List<int>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioErr(401));

      expect(
        () => repo.fetchItemLabel('item-42'),
        throwsA(isA<AppException>()),
      );
    });
  });

  group('fetchAssetLabel', () {
    test('GET /labelmaker/asset/{id} returns Uint8List', () async {
      String? capturedPath;
      when(
        () => dio.get<List<int>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedPath = invocation.positionalArguments[0] as String;
        return _resp<List<int>>(<int>[0xDE, 0xAD, 0xBE, 0xEF]);
      });

      final bytes = await repo.fetchAssetLabel('asset-7');
      expect(bytes, isA<Uint8List>());
      expect(bytes.length, 4);
      expect(capturedPath, PrintingApiPaths.assetLabel('asset-7'));
    });

    test('404 propagates', () async {
      when(
        () => dio.get<List<int>>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_dioErr(404));

      expect(
        () => repo.fetchAssetLabel('asset-7'),
        throwsA(isA<AppException>()),
      );
    });
  });
}
