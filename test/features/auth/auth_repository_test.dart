import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/data/social_login.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';

class _CapturedRequest {
  const _CapturedRequest({
    required this.path,
    required this.method,
    required this.headers,
    this.body,
  });

  final String path;
  final String method;
  final Map<String, dynamic> headers;
  final Object? body;
}

class _RecordingAdapter implements HttpClientAdapter {
  _CapturedRequest? lastRequest;
  int statusCode = 200;
  Object? responseData;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = _CapturedRequest(
      path: options.path,
      method: options.method,
      headers: Map<String, dynamic>.from(options.headers),
      body: options.data,
    );

    final payload = responseData == null ? '' : jsonEncode(responseData);

    return ResponseBody.fromString(
      payload,
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  late Dio dio;
  late _RecordingAdapter adapter;
  late AuthRepository repository;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    repository = AuthRepository(dio);
  });

  test('login sends username payload to backend login endpoint', () async {
    adapter.responseData = {
      'token': 'Bearer final',
      'expiresAt': '2026-05-09T12:34:56.000Z',
      'twoFactorRequired': false,
    };

    final response = await repository.login(
      email: 'user@example.com',
      password: 'secret',
      stayLoggedIn: true,
    );

    expect(adapter.lastRequest?.path, '/api/v1/users/login');
    expect(adapter.lastRequest?.method, 'POST');
    expect(adapter.lastRequest?.body, {
      'username': 'user@example.com',
      'password': 'secret',
      'stayLoggedIn': true,
      'deviceLabel': hoomiDeviceLabel(),
    });
    expect(response.token, 'Bearer final');
  });

  test('register sends optional group token as token', () async {
    adapter.statusCode = 204;

    await repository.register(
      const RegisterRequest(
        token: 'group-token',
        name: 'A User',
        email: 'user@example.com',
        password: 'secret',
      ),
    );

    expect(adapter.lastRequest?.path, '/api/v1/users/register');
    expect(adapter.lastRequest?.body, {
      'token': 'group-token',
      'name': 'A User',
      'email': 'user@example.com',
      'password': 'secret',
    });
  });

  test('currentUser unwraps item payload', () async {
    adapter.responseData = {
      'item': {
        'id': 'user-1',
        'name': 'Test User',
        'email': 'user@example.com',
        'isSuperuser': false,
        'isBlocked': false,
        'defaultGroupId': 'group-1',
        'groupIds': <String>[],
        'isOwner': false,
        'oidcIssuer': null,
        'oidcSubject': null,
        'permissions': <String>[],
        'groupRole': '',
      },
    };

    final user = await repository.currentUser();

    expect(adapter.lastRequest?.path, '/api/v1/users/self');
    expect(user.email, 'user@example.com');
  });

  test(
    'verifyTwoFactor sends pending token and recovery method exactly',
    () async {
      adapter.responseData = {
        'token': 'Bearer verified',
        'expiresAt': '2026-05-09T12:34:56.000Z',
        'twoFactorRequired': false,
      };

      await repository.verifyTwoFactor(
        pendingToken: 'Bearer pending',
        method: 'recovery',
        code: 'ABCD-EFGH',
      );

      expect(adapter.lastRequest?.path, '/api/v1/users/self/2fa/verify');
      expect(adapter.lastRequest?.headers['Authorization'], 'Bearer pending');
      expect(adapter.lastRequest?.body, {
        'method': 'recovery',
        'code': 'ABCD-EFGH',
        'deviceLabel': hoomiDeviceLabel(),
      });
    },
  );

  test('checkServerStatus calls the status endpoint', () async {
    adapter.responseData = {'status': 'ok'};

    final connected = await repository.checkServerStatus();

    expect(adapter.lastRequest?.path, '/api/v1/status');
    expect(connected, isTrue);
  });

  group('social login (A1)', () {
    test('providers come from GET /status, instance OIDC first', () async {
      adapter.responseData = {
        'oidc': {'enabled': true, 'buttonText': 'Company SSO'},
        'authProviders': [
          {'slug': 'google', 'displayName': 'Google', 'buttonText': ''},
          {'displayName': 'no slug'},
        ],
      };

      final providers = await repository.fetchAuthProviders();

      expect(adapter.lastRequest?.path, '/api/v1/status');
      expect(providers.map((p) => p.slug), ['oidc', 'google']);
      expect(providers.first.buttonText, 'Company SSO');
      expect(providers.last.displayName, 'Google');
    });

    test('no providers when OIDC is off and the list is missing', () async {
      adapter.responseData = {
        'oidc': {'enabled': false},
      };
      expect(await repository.fetchAuthProviders(), isEmpty);
    });

    test('login URL carries the app redirect and the S256 challenge', () {
      dio.options.baseUrl = 'https://hoomi.test/';
      final uri = repository.socialLoginUri('google', codeChallenge: 'abc');

      expect(uri.path, '/api/v1/users/login/google');
      expect(uri.queryParameters, {
        'redirect_uri': 'hoomi://auth/callback',
        'code_challenge': 'abc',
        'code_challenge_method': 'S256',
      });
    });

    test('exchange posts code + code_verifier', () async {
      adapter.responseData = {
        'token': 'Bearer social',
        'expiresAt': '2026-05-09T12:34:56.000Z',
      };

      final response = await repository.exchangeLoginCode(
        code: 'one-time',
        codeVerifier: 'verifier',
      );

      expect(adapter.lastRequest?.path, '/api/v1/users/login/exchange');
      expect(adapter.lastRequest?.body, {
        'code': 'one-time',
        'code_verifier': 'verifier',
      });
      expect(response.token, 'Bearer social');
    });
  });

  test('PKCE: 43-char base64url verifier, challenge = b64url(sha256)', () {
    final pkce = Pkce.generate(Random(1));

    expect(pkce.verifier, matches(RegExp(r'^[A-Za-z0-9_-]{43}$')));
    expect(
      pkce.challenge,
      base64UrlEncode(
        sha256.convert(ascii.encode(pkce.verifier)).bytes,
      ).replaceAll('=', ''),
    );
    expect(pkce.challenge, hasLength(43));
    expect(Pkce.generate().verifier, isNot(pkce.verifier));
  });
}
