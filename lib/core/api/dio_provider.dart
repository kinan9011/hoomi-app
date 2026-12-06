import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter/foundation.dart' show kReleaseMode, visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../env.dart';
import '../logging/logs.dart';
import '../offline/outbox_headers.dart';
import 'auth_api_paths.dart';
import '../network/server_reachability.dart';
import 'auth_token_store.dart';
import 'custom_headers.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/group_header_interceptor.dart';
import 'interceptors/logging_interceptor.dart';
import '../../features/settings/controllers/active_group_notifier.dart';
import 'server_config_provider.dart';
import '../../features/auth/auth_controller.dart';

final activeAuthTokenProvider = StateProvider<String?>((ref) => null);

final Provider<Dio> dioProvider = Provider<Dio>((ref) {
  final baseUrl = ref.watch(currentBaseUrlProvider);
  final tokenStore = ref.watch(authTokenStoreProvider);
  const timeout = Duration(seconds: Env.requestTimeoutSeconds);
  const connectTimeout = Duration(seconds: Env.connectTimeoutSeconds);

  printLog('[Dio] Creating instance with baseUrl: $baseUrl');
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: connectTimeout,
      sendTimeout: timeout,
      receiveTimeout: timeout,
      headers: const {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

  // First, so a known-unreachable server (or the force-offline switch) fails
  // every request instantly instead of waiting out a connect timeout.
  dio.interceptors.add(
    OfflineShortCircuitInterceptor(
      isForcedOffline: () => readForcedOffline(ref),
      reachability: () => ref.read(serverReachabilityProvider.notifier),
    ),
  );
  dio.interceptors.add(_customHeadersInterceptor(ref));
  dio.interceptors.add(
    AuthInterceptor(
      dio: dio,
      tokenStore: tokenStore,
      readActiveToken: () async => ref.read(activeAuthTokenProvider),
      refreshToken: () async {
        // A bare Dio (no AuthInterceptor) so a 401 from the refresh endpoint
        // cannot recurse into another refresh.
        final currentToken =
            ref.read(activeAuthTokenProvider) ?? await tokenStore.readToken();
        if (currentToken == null || currentToken.isEmpty) return null;

        final refreshDio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: connectTimeout,
            sendTimeout: timeout,
            receiveTimeout: timeout,
            headers: const {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          ),
        );
        refreshDio.interceptors.add(_customHeadersInterceptor(ref));
        _applyCertificatePinning(refreshDio);
        try {
          final response = await refreshDio.post<Map<String, dynamic>>(
            AuthApiPaths.refresh,
            options: Options(headers: {'Authorization': currentToken}),
          );
          final newToken = parseRefreshedToken(response.data);
          if (newToken == null) return null;
          ref.read(activeAuthTokenProvider.notifier).state = newToken;
          await tokenStore.writeToken(newToken);
          return newToken;
        } on DioException catch (e) {
          // Only a definitive 4xx rejection ends the session (null → logout).
          // Offline, timeouts, 408/429 and 5xx are rethrown as transient so
          // the user is not logged out by a network blip.
          final status = e.response?.statusCode;
          if (status != null &&
              status >= 400 &&
              status < 500 &&
              status != 408 &&
              status != 429) {
            return null;
          }
          rethrow;
        } finally {
          refreshDio.close();
        }
      },
      onLogout: () async {
        // forceLocalLogout() — no network call.
        // Token is already invalid when this fires (refresh failed), so the
        // backend POST /logout call is pointless.
        await ref.read(authControllerProvider.notifier).forceLocalLogout();
      },
    ),
  );
  dio.interceptors.add(
    GroupHeaderInterceptor(readGroupId: () => ref.read(activeGroupIdProvider)),
  );
  // Adds Idempotency-Key / If-Match to the write of an outbox dispatch
  // (see runWithOutboxHeaders); every other request passes untouched.
  dio.interceptors.add(OutboxHeadersInterceptor());
  dio.interceptors.add(LoggingInterceptor());
  dio.interceptors.add(ErrorInterceptor());

  // DioCacheInterceptor MUST be added LAST so the auth and group headers are
  // already present when [apiCacheKey] computes the key, preventing cross-user
  // and cross-group cache hits (threat T-75-04-01).
  final cacheStore = MemCacheStore(
    maxSize: 10485760, // 10 MB total
    maxEntrySize: 1048576, // 1 MB per entry
  );
  final cacheOptions = CacheOptions(
    store: cacheStore,
    hitCacheOnNetworkFailure: true,
    policy: CachePolicy.request,
    keyBuilder: apiCacheKey,
  );
  dio.interceptors.add(DioCacheInterceptor(options: cacheOptions));

  _applyCertificatePinning(dio);

  return dio;
});

/// One-shot reachability probe: `GET /status` on a bare Dio (no auth, tenant
/// or short-circuit interceptors). Any HTTP answer means the server is up.
final serverProbeProvider = Provider<Future<bool> Function()>((ref) {
  return () async {
    final probe = Dio(
      BaseOptions(
        baseUrl: ref.read(currentBaseUrlProvider),
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
        sendTimeout: const Duration(seconds: 5),
        validateStatus: (_) => true,
      ),
    );
    probe.interceptors.add(_customHeadersInterceptor(ref));
    _applyCertificatePinning(probe);
    try {
      await probe.get<dynamic>(AuthApiPaths.status);
      return true;
    } on DioException {
      return false;
    } finally {
      probe.close();
    }
  };
});

CustomHeadersInterceptor _customHeadersInterceptor(Ref ref) =>
    CustomHeadersInterceptor(
      readHeaders: () => ref.read(customHeadersProvider),
      readBaseUrl: () => ref.read(currentBaseUrlProvider),
    );

/// Extracts the new session token from a `/users/refresh` response body.
///
/// Unlike login (`{"token": "Bearer <raw>"}`), refresh returns the backend's
/// `UserAuthTokenDetail`: the bare token under `raw`. It is normalised to the
/// same `Bearer <raw>` form the rest of the app stores and sends verbatim.
@visibleForTesting
String? parseRefreshedToken(Map<String, dynamic>? body) {
  final raw = body?['token'] ?? body?['raw'];
  if (raw is! String || raw.isEmpty) return null;
  return raw.startsWith('Bearer ') ? raw : 'Bearer $raw';
}

/// Cache key for [DioCacheInterceptor]. The package default keys on the URL
/// only, so with `hitCacheOnNetworkFailure` an offline request could be
/// answered with another account's or another group's cached response.
/// Scoping the key by the `Authorization` and `X-Tenant` headers prevents
/// that.
@visibleForTesting
String apiCacheKey({
  required Uri url,
  Map<String, String>? headers,
  Object? body,
}) {
  String? header(String name) {
    for (final entry in (headers ?? const <String, String>{}).entries) {
      if (entry.key.toLowerCase() == name) return entry.value;
    }
    return null;
  }

  final scope = '${header('authorization') ?? ''}|${header('x-tenant') ?? ''}';
  return sha256.convert(utf8.encode('$url|$scope')).toString();
}

/// Pins the leaf certificate of the default backend host in release builds.
///
/// Uses [IOHttpClientAdapter.validateCertificate], which runs on every
/// connection. `badCertificateCallback` only fires for certificates the OS
/// already rejected, so it cannot pin a CA-valid certificate. Self-hosted
/// servers (any other host) keep normal CA validation only.
void _applyCertificatePinning(Dio dio) {
  const pinned = Env.pinnedCertSha256;
  if (!kReleaseMode ||
      !Env.hasDefaultServer ||
      pinned.isEmpty ||
      pinned == 'REPLACE_WITH_PRODUCTION_CERT_SHA256') {
    return;
  }
  final pinnedHost = Uri.parse(Env.defaultBaseUrl).host;
  final expected = pinned.replaceAll(':', '').toLowerCase();
  dio.httpClientAdapter = IOHttpClientAdapter(
    validateCertificate: (cert, host, port) {
      if (host != pinnedHost) return true;
      return cert != null && sha256.convert(cert.der).toString() == expected;
    },
  );
}
