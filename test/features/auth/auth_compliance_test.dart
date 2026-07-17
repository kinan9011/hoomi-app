import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_api_paths.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/profile/data/security_repository.dart';

/// Minimal Dio adapter that captures the last request path and returns a
/// fixed JSON body with HTTP 200. Used to assert which URL the repository calls.
class _CapturingAdapter implements HttpClientAdapter {
  String? lastPath;
  final Map<String, dynamic> _body;

  _CapturingAdapter(this._body);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastPath = options.path;
    final bytes = utf8.encode(json.encode(_body));
    return ResponseBody.fromBytes(
      bytes,
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Minimal TokenResponse-compatible JSON for refreshToken.
final _tokenJson = {
  'token': 'tok_abc',
  'expiresAt': DateTime(2030).toIso8601String(),
  'attachmentToken': null,
  'twoFactorRequired': false,
};

/// Minimal WebAuthnRegisterOptions-compatible JSON for beginWebAuthnRegistration.
final _webauthnBeginJson = <String, dynamic>{};

/// Void response adapter.
class _VoidAdapter implements HttpClientAdapter {
  String? lastPath;
  String? lastMethod;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastPath = options.path;
    lastMethod = options.method;
    return ResponseBody.fromBytes([], 204);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('AuthApiPaths constants', () {
    test('refresh path matches backend spec', () {
      expect(AuthApiPaths.refresh, equals('/api/v1/users/refresh'));
    });

    test('webauthn begin path matches backend spec', () {
      expect(
        AuthApiPaths.webauthnBegin,
        equals('/api/v1/users/self/webauthn/register/begin'),
      );
    });

    test('public tiers path matches backend spec', () {
      expect(AuthApiPaths.publicTiers, equals('/api/v1/tiers'));
    });

    test('landing page path matches backend spec', () {
      expect(AuthApiPaths.landingPage, equals('/api/v1/landing-page'));
    });
  });

  group('AuthRepository refresh path', () {
    test('refreshToken calls POST /api/v1/users/refresh', () async {
      final adapter = _CapturingAdapter(_tokenJson);
      final dio = Dio(BaseOptions(baseUrl: 'https://test.local'));
      dio.httpClientAdapter = adapter;
      final repo = AuthRepository(dio);

      await repo.refreshToken();

      expect(adapter.lastPath, equals(AuthApiPaths.refresh));
    });
  });

  group('SecurityRepository WebAuthn stubs', () {
    test(
      'beginWebAuthnRegistration calls POST /api/v1/users/self/webauthn/register/begin',
      () async {
        final adapter = _CapturingAdapter(_webauthnBeginJson);
        final dio = Dio(BaseOptions(baseUrl: 'https://test.local'));
        dio.httpClientAdapter = adapter;
        final repo = SecurityRepository(dio);

        await repo.beginWebAuthnRegistration();

        expect(adapter.lastPath, equals(AuthApiPaths.webauthnBegin));
      },
    );

    test('deleteWebAuthnCredential calls DELETE with credential id', () async {
      final adapter = _VoidAdapter();
      final dio = Dio(BaseOptions(baseUrl: 'https://test.local'));
      dio.httpClientAdapter = adapter;
      final repo = SecurityRepository(dio);

      await repo.deleteWebAuthnCredential('cred-123');

      expect(adapter.lastMethod, equals('DELETE'));
      expect(
        adapter.lastPath,
        equals('${AuthApiPaths.webauthnDelete}cred-123'),
      );
    });
  });
}
