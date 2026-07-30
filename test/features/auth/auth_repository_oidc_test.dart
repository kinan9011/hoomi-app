import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';

/// Minimal Dio HttpClientAdapter that returns a pre-canned response.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter({required this.statusCode, required this.body});

  final int statusCode;
  final Object body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final encoded = utf8.encode(jsonEncode(body));
    return ResponseBody.fromBytes(
      encoded,
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Adapter that always throws a DioException (simulates network failure).
class _ErrorAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    throw DioException(
      requestOptions: options,
      type: DioExceptionType.connectionError,
      message: 'Connection refused',
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Adapter that returns a different body per request path and records hits.
class _RouterAdapter implements HttpClientAdapter {
  _RouterAdapter(this.routes);

  final Map<String, ({int statusCode, Object body})> routes;
  final List<String> hits = [];

  ResponseBody _body(int statusCode, Object body) => ResponseBody.fromBytes(
    utf8.encode(jsonEncode(body)),
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.path;
    hits.add(path);
    final route = routes[path];
    if (route == null) {
      return _body(404, {'error': 'not_found'});
    }
    return _body(route.statusCode, route.body);
  }

  @override
  void close({bool force = false}) {}
}

AuthRepository _repo(HttpClientAdapter adapter) {
  final dio = Dio(BaseOptions(baseUrl: 'http://localhost'));
  dio.httpClientAdapter = adapter;
  return AuthRepository(dio);
}

void main() {
  // OIDC-01: bare-list response
  test('fetchOidcProviders parses bare-list response (GREEN)', () async {
    final repo = _repo(
      _FakeAdapter(
        statusCode: 200,
        body: [
          {'id': 'google', 'name': 'Google', 'redirect_url': 'https://g.co'},
        ],
      ),
    );

    final providers = await repo.fetchOidcProviders();

    expect(providers, isA<List<OidcProvider>>());
    expect(providers.length, 1);
    expect(providers.first.id, 'google');
    expect(providers.first.redirectUrl, 'https://g.co');
  });

  // OIDC-01b: wrapped {items:[...]} response
  test(
    'fetchOidcProviders parses wrapped {items:[...]} response (GREEN)',
    () async {
      final repo = _repo(
        _FakeAdapter(
          statusCode: 200,
          body: {
            'items': [
              {
                'id': 'github',
                'name': 'GitHub',
                'redirect_url': 'https://gh.io',
              },
            ],
          },
        ),
      );

      final providers = await repo.fetchOidcProviders();

      expect(providers.length, 1);
      expect(providers.first.id, 'github');
    },
  );

  // OIDC-01c: network error returns [] (never throws)
  test('fetchOidcProviders returns [] on network error (GREEN)', () async {
    final repo = _repo(_ErrorAdapter());

    final providers = await repo.fetchOidcProviders();

    expect(providers, isEmpty);
  });

  // OIDC-02: skip /auth/providers when /status reports oidc.enabled=false
  test(
    'fetchOidcProviders skips providers endpoint when /status reports OIDC disabled (GREEN)',
    () async {
      final adapter = _RouterAdapter({
        '/api/v1/status': (
          statusCode: 200,
          body: {
            'oidc': {'enabled': false},
          },
        ),
      });
      final repo = _repo(adapter);

      final providers = await repo.fetchOidcProviders();

      expect(providers, isEmpty);
      expect(adapter.hits, ['/api/v1/status']);
      expect(adapter.hits, isNot(contains('/api/v1/auth/providers')));
    },
  );

  // OIDC-03: when /status fails, fall through to providers call
  test(
    'fetchOidcProviders falls through to providers endpoint when /status fails (GREEN)',
    () async {
      final adapter = _RouterAdapter({
        '/api/v1/auth/providers': (
          statusCode: 200,
          body: [
            {'id': 'google', 'name': 'Google', 'redirect_url': 'https://g.co'},
          ],
        ),
      });
      final repo = _repo(adapter);

      final providers = await repo.fetchOidcProviders();

      expect(providers.length, 1);
      expect(providers.first.id, 'google');
      expect(adapter.hits, contains('/api/v1/status'));
      expect(adapter.hits, contains('/api/v1/auth/providers'));
    },
  );

  // OIDC-04: when /status reports oidc.enabled=true, hit providers endpoint
  test(
    'fetchOidcProviders hits providers endpoint when /status reports OIDC enabled (GREEN)',
    () async {
      final adapter = _RouterAdapter({
        '/api/v1/status': (
          statusCode: 200,
          body: {
            'oidc': {'enabled': true},
          },
        ),
        '/api/v1/auth/providers': (
          statusCode: 200,
          body: [
            {'id': 'google', 'name': 'Google', 'redirect_url': 'https://g.co'},
          ],
        ),
      });
      final repo = _repo(adapter);

      final providers = await repo.fetchOidcProviders();

      expect(providers.length, 1);
      expect(providers.first.id, 'google');
      expect(adapter.hits, contains('/api/v1/status'));
      expect(adapter.hits, contains('/api/v1/auth/providers'));
    },
  );

  // OIDC-05: memoized skip on subsequent calls
  test(
    'fetchOidcProviders memoizes OIDC-disabled flag across calls (GREEN)',
    () async {
      final adapter = _RouterAdapter({
        '/api/v1/status': (
          statusCode: 200,
          body: {
            'oidc': {'enabled': false},
          },
        ),
      });
      final repo = _repo(adapter);

      await repo.fetchOidcProviders();
      await repo.fetchOidcProviders();

      // /status hit exactly once; /auth/providers never hit.
      expect(adapter.hits.where((p) => p == '/api/v1/status').length, 1);
      expect(adapter.hits, isNot(contains('/api/v1/auth/providers')));
    },
  );

  // FP-01: forgotPassword completes without throwing
  test('forgotPassword posts to forgot-password endpoint (GREEN)', () async {
    final repo = _repo(_FakeAdapter(statusCode: 200, body: {}));

    await expectLater(repo.forgotPassword('user@test.com'), completes);
  });

  // BLK-REP-01 / BLK-03: submitUnblockRequest completes without throwing
  test(
    'submitUnblockRequest posts reason to unblock-request endpoint (GREEN)',
    () async {
      final repo = _repo(_FakeAdapter(statusCode: 200, body: {}));

      await expectLater(repo.submitUnblockRequest('my reason'), completes);
    },
  );
}
