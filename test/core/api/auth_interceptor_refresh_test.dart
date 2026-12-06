import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/interceptors/auth_interceptor.dart';
import 'package:mocktail/mocktail.dart';

class _MockSecureStorage extends Mock implements FlutterSecureStorage {}

/// Answers by the Authorization header: [validToken] → 200, else 401.
class _Backend implements HttpClientAdapter {
  _Backend(this.validToken, {this.retryStatus});

  String validToken;
  final int? retryStatus;
  final seenTokens = <String?>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final token = options.headers['Authorization'] as String?;
    seenTokens.add(token);
    final status = token == validToken ? (retryStatus ?? 200) : 401;
    return ResponseBody.fromString(
      jsonEncode({'ok': status == 200}),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late String? activeToken;
  late int refreshCalls;
  late int logoutCalls;

  Dio buildDio(
    _Backend backend, {
    required Future<String?> Function() refresh,
  }) {
    final storage = _MockSecureStorage();
    when(
      () => storage.read(key: any(named: 'key')),
    ).thenAnswer((_) async => activeToken);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = backend;
    dio.interceptors.add(
      AuthInterceptor(
        dio: dio,
        tokenStore: AuthTokenStore(storage),
        readActiveToken: () async => activeToken,
        refreshToken: () async {
          refreshCalls++;
          return refresh();
        },
        onLogout: () async {
          // Mirrors forceLocalLogout(): the session is cleared.
          logoutCalls++;
          activeToken = null;
        },
      ),
    );
    return dio;
  }

  setUp(() {
    activeToken = 'Bearer old';
    refreshCalls = 0;
    logoutCalls = 0;
  });

  // Backend rotates tokens on refresh (old one revoked), so a second refresh
  // with the old token would 401 and log the user out.
  test('concurrent 401s share a single refresh and all succeed', () async {
    final backend = _Backend('Bearer new');
    final dio = buildDio(
      backend,
      refresh: () async {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        activeToken = 'Bearer new';
        return 'Bearer new';
      },
    );

    final responses = await Future.wait([
      for (var i = 0; i < 3; i++) dio.get<dynamic>('/api/v1/items/$i'),
    ]).timeout(const Duration(seconds: 5));

    expect(responses.map((r) => r.statusCode), everyElement(200));
    expect(refreshCalls, 1);
    expect(logoutCalls, 0);
  });

  // Regression: with the old QueuedInterceptor, a retry that 401'd queued
  // behind the onError awaiting it and the request never completed.
  test('a retry that still 401s completes without looping', () async {
    final backend = _Backend('never-valid');
    final dio = buildDio(backend, refresh: () async => 'Bearer new');

    final error = await dio
        .get<dynamic>('/api/v1/items')
        .then<Object?>((_) => null, onError: (Object e) => e)
        .timeout(const Duration(seconds: 5));

    expect((error as DioException?)?.response?.statusCode, 401);
    expect(refreshCalls, 1);
    expect(logoutCalls, 0);
  });

  test('a transient refresh failure keeps the session', () async {
    final backend = _Backend('Bearer new');
    final dio = buildDio(
      backend,
      refresh: () async => throw DioException.connectionError(
        requestOptions: RequestOptions(path: '/api/v1/users/refresh'),
        reason: 'offline',
      ),
    );

    await expectLater(
      dio.get<dynamic>('/api/v1/items'),
      throwsA(isA<DioException>()),
    );
    expect(logoutCalls, 0);
  });

  test(
    'a retry failing with 500 surfaces the 500 and keeps the session',
    () async {
      final backend = _Backend('Bearer new', retryStatus: 500);
      final dio = buildDio(
        backend,
        refresh: () async {
          activeToken = 'Bearer new';
          return 'Bearer new';
        },
      );

      final error = await dio
          .get<dynamic>('/api/v1/items')
          .then<Object?>((_) => null, onError: (Object e) => e);

      expect((error as DioException?)?.response?.statusCode, 500);
      expect(logoutCalls, 0);
    },
  );

  test('a rejected refresh logs out once', () async {
    final backend = _Backend('Bearer new');
    final dio = buildDio(
      backend,
      refresh: () async {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return null;
      },
    );

    await Future.wait([
      for (var i = 0; i < 2; i++)
        dio
            .get<dynamic>('/api/v1/items/$i')
            .catchError(
              (Object _) => Response<dynamic>(requestOptions: RequestOptions()),
            ),
    ]);

    expect(refreshCalls, 1);
    expect(logoutCalls, 1);
  });

  test('a caller-supplied Authorization header is not overwritten', () async {
    final backend = _Backend('Bearer pending-2fa');
    final dio = buildDio(backend, refresh: () async => 'Bearer new');

    await dio.post<dynamic>(
      '/api/v1/users/self/2fa/verify',
      options: Options(headers: {'Authorization': 'Bearer pending-2fa'}),
    );

    expect(backend.seenTokens, ['Bearer pending-2fa']);
    expect(refreshCalls, 0);
  });
}
