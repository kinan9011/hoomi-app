import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_api_paths.dart';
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

/// `GET /users/self/webauthn` body with one passkey.
final _webauthnListJson = <String, dynamic>{
  'items': [
    {'id': 'cred-1', 'name': 'Pixel', 'createdAt': '2026-10-01T10:00:00Z'},
  ],
};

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

  group('SecurityRepository passkeys (PR5)', () {
    test('fetchPasskeys calls GET /api/v1/users/self/webauthn', () async {
      final adapter = _CapturingAdapter(_webauthnListJson);
      final dio = Dio(BaseOptions(baseUrl: 'https://test.local'));
      dio.httpClientAdapter = adapter;
      final repo = SecurityRepository(dio);

      final passkeys = await repo.fetchPasskeys();

      expect(adapter.lastPath, equals(AuthApiPaths.webauthnList));
      expect(passkeys.single.id, 'cred-1');
    });

    test('deletePasskey calls DELETE with credential id', () async {
      final adapter = _VoidAdapter();
      final dio = Dio(BaseOptions(baseUrl: 'https://test.local'));
      dio.httpClientAdapter = adapter;
      final repo = SecurityRepository(dio);

      await repo.deletePasskey('cred-123');

      expect(adapter.lastMethod, equals('DELETE'));
      expect(
        adapter.lastPath,
        equals('${AuthApiPaths.webauthnDelete}cred-123'),
      );
    });
  });
}
