import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../env.dart';
import '../logging/logs.dart';
import 'app_exception.dart';
import 'auth_api_paths.dart';
import 'auth_token_store.dart';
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

  printLog('[Dio] Creating instance with baseUrl: $baseUrl');
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: timeout,
      sendTimeout: timeout,
      receiveTimeout: timeout,
      headers: const {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    AuthInterceptor(
      dio: dio,
      tokenStore: tokenStore,
      readActiveToken: () async => ref.read(activeAuthTokenProvider),
      refreshToken: () async {
        try {
          // Use a bare Dio with no AuthInterceptor to avoid a QueuedInterceptor
          // deadlock: AuthInterceptor.onError holds the queue lock, so any
          // request through the same Dio instance queues indefinitely.
          final currentToken =
              ref.read(activeAuthTokenProvider) ?? await tokenStore.readToken();
          if (currentToken == null || currentToken.isEmpty) return null;

          final refreshDio = Dio(
            BaseOptions(
              baseUrl: baseUrl,
              connectTimeout: timeout,
              receiveTimeout: timeout,
              headers: const {
                'Accept': 'application/json',
                'Content-Type': 'application/json',
              },
            ),
          );
          final response = await refreshDio.post<Map<String, dynamic>>(
            AuthApiPaths.refresh,
            options: Options(
              headers: {'Authorization': currentToken},
            ),
          );
          final newToken = response.data?['token'] as String?;
          if (newToken == null || newToken.isEmpty) return null;
          ref.read(activeAuthTokenProvider.notifier).state = newToken;
          await tokenStore.writeToken(newToken);
          return newToken;
        } catch (_) {
          return null;
        }
      },
      onLogout: () async {
        // forceLocalLogout() — no network call, no QueuedInterceptor deadlock.
        // Token is already invalid when this fires (refresh failed), so the
        // backend POST /logout call is pointless.
        await ref.read(authControllerProvider.notifier).forceLocalLogout();
      },
    ),
  );
  dio.interceptors.add(
    GroupHeaderInterceptor(
      readGroupId: () => ref.read(activeGroupIdProvider),
    ),
  );
  dio.interceptors.add(LoggingInterceptor());
  dio.interceptors.add(ErrorInterceptor());

  // DioCacheInterceptor MUST be added LAST so auth headers are already present
  // in the request when cache keys are computed, preventing cross-user cache
  // key collisions (threat T-75-04-01).
  final cacheStore = MemCacheStore(
    maxSize: 10485760, // 10 MB total
    maxEntrySize: 1048576, // 1 MB per entry
  );
  final cacheOptions = CacheOptions(
    store: cacheStore,
    hitCacheOnNetworkFailure: true,
    policy: CachePolicy.request,
  );
  dio.interceptors.add(DioCacheInterceptor(options: cacheOptions));

  const pinnedFingerprint = Env.pinnedCertSha256;
  final shouldPin = kReleaseMode &&
      pinnedFingerprint.isNotEmpty &&
      pinnedFingerprint != 'REPLACE_WITH_PRODUCTION_CERT_SHA256';

  if (shouldPin) {
    dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        final client = HttpClient();
        client.badCertificateCallback = (cert, host, port) {
          final digest = _sha256Hex(cert.der);
          if (digest == pinnedFingerprint.toLowerCase()) {
            return false; // fingerprint matches — allow
          }
          throw NetworkException(
            code: 'certificate_pinning_failed',
            message: 'Certificate fingerprint mismatch for $host:$port',
          );
        };
        return client;
      },
    );
  }

  return dio;
});

String _sha256Hex(List<int> bytes) => sha256.convert(bytes).toString();
