import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/auth_api_paths.dart';
import 'package:hoomi_app/core/api/interceptors/error_interceptor.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';

/// Replays one canned response and records the request. The body is sent
/// verbatim, so `'null'` reproduces the backend's "no request yet" reply.
class _Adapter implements HttpClientAdapter {
  _Adapter({this.statusCode = 200, this.rawBody = '', this.headers = const {}});

  final int statusCode;
  final String rawBody;
  final Map<String, List<String>> headers;
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      rawBody,
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        ...headers,
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

AuthRepository _repo(_Adapter adapter) {
  // Same error mapping as the app's Dio, so status codes reach the repo as
  // the AppException subtypes the controller classifies.
  final dio = Dio(BaseOptions(baseUrl: 'http://localhost'))
    ..httpClientAdapter = adapter
    ..interceptors.add(ErrorInterceptor());
  return AuthRepository(dio);
}

void main() {
  group('unblock request contract (backend v1_ctrl_unblock_requests.go)', () {
    test('submit sends the text as `message`, not `reason`', () async {
      final adapter = _Adapter(statusCode: 201, rawBody: '{}');

      await _repo(adapter).submitUnblockRequest('please restore');

      expect(adapter.last!.method, 'POST');
      expect(adapter.last!.path, AuthApiPaths.unblockRequest);
      expect(adapter.last!.data, {'message': 'please restore'});
    });

    test('submit maps 409 (already pending) to ConflictException', () async {
      final adapter = _Adapter(
        statusCode: 409,
        rawBody: jsonEncode({
          'error': 'you already have a pending unblock request',
        }),
      );

      await expectLater(
        _repo(adapter).submitUnblockRequest('again'),
        throwsA(isA<ConflictException>()),
      );
    });

    test('fetch returns null for the JSON `null` "no request" reply', () async {
      final adapter = _Adapter(rawBody: 'null');

      expect(await _repo(adapter).fetchUnblockRequest(), isNull);
    });

    test(
      'fetch reads a denial and the admin note from `adminReason`',
      () async {
        final adapter = _Adapter(
          rawBody: jsonEncode({
            'id': 'r1',
            'status': 'denied',
            'message': 'please',
            'adminReason': 'Spam account',
          }),
        );

        final request = await _repo(adapter).fetchUnblockRequest();

        expect(request!.status, UnblockStatus.denied);
        expect(request.reason, 'Spam account');
        expect(request.message, 'please');
      },
    );

    test('fetch understands the `approved` status', () async {
      final adapter = _Adapter(
        rawBody: jsonEncode({'status': 'approved', 'adminReason': null}),
      );

      final request = await _repo(adapter).fetchUnblockRequest();

      expect(request!.status, UnblockStatus.approved);
      expect(request.reason, isNull);
    });
  });

  group('login error mapping', () {
    Future<Object> loginError(_Adapter adapter) async {
      try {
        await _repo(
          adapter,
        ).login(email: 'a@b.co', password: 'x', stayLoggedIn: false);
      } catch (e) {
        return e;
      }
      fail('login should have thrown');
    }

    test('429 carries the Retry-After wait', () async {
      final error = await loginError(
        _Adapter(
          statusCode: 429,
          rawBody: jsonEncode({'error': 'too many authentication attempts'}),
          headers: {
            'retry-after': ['42'],
          },
        ),
      );

      expect(error, isA<AuthRateLimitedException>());
      expect(
        (error as AuthRateLimitedException).retryAfter,
        const Duration(seconds: 42),
      );
      expect(authErrorKindFor(error, flow: 'login'), AuthErrorKind.rateLimited);
    });

    test('401 means wrong credentials', () async {
      final error = await loginError(
        _Adapter(statusCode: 401, rawBody: jsonEncode({'error': 'x'})),
      );

      expect(
        authErrorKindFor(error, flow: 'login'),
        AuthErrorKind.invalidCredentials,
      );
    });

    test('403 means local login is disabled', () async {
      final error = await loginError(
        _Adapter(
          statusCode: 403,
          rawBody: jsonEncode({'error': 'local login is not enabled'}),
        ),
      );

      expect(
        authErrorKindFor(error, flow: 'login'),
        AuthErrorKind.localLoginDisabled,
      );
    });
  });

  group('authErrorKindFor per flow', () {
    test('register: 403 is registration disabled unless local login is', () {
      expect(
        authErrorKindFor(
          const ForbiddenException(message: 'user registration disabled'),
          flow: 'register',
        ),
        AuthErrorKind.registrationDisabled,
      );
      expect(
        authErrorKindFor(
          const ForbiddenException(message: 'local login is not enabled'),
          flow: 'register',
        ),
        AuthErrorKind.localLoginDisabled,
      );
      expect(
        authErrorKindFor(
          const ValidationException(
            message: 'password must be at least 8 characters',
          ),
          flow: 'register',
        ),
        AuthErrorKind.passwordTooShort,
      );
    });

    test('twoFactor: 401 is a bad code; offline is network', () {
      expect(
        authErrorKindFor(
          const SessionExpiredException(message: ''),
          flow: 'twoFactor',
        ),
        AuthErrorKind.invalidCode,
      );
      expect(
        authErrorKindFor(
          const NetworkException(message: ''),
          flow: 'twoFactor',
        ),
        AuthErrorKind.network,
      );
    });

    test('anything unexpected falls back to server', () {
      expect(
        authErrorKindFor(TypeError(), flow: 'login'),
        AuthErrorKind.server,
      );
    });
  });
}
