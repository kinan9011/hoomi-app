import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../env.dart';
import 'auth_token_store.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/group_header_interceptor.dart';
import '../../features/settings/controllers/active_group_notifier.dart';
import 'server_config_provider.dart';

final activeAuthTokenProvider = StateProvider<String?>((ref) => null);

final dioProvider = Provider<Dio>((ref) {
  final baseUrl = ref.watch(currentBaseUrlProvider);
  final tokenStore = ref.watch(authTokenStoreProvider);
  final timeout = Duration(seconds: Env.requestTimeoutSeconds);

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
      tokenStore: tokenStore,
      readActiveToken: () async => ref.read(activeAuthTokenProvider),
    ),
  );
  dio.interceptors.add(
    GroupHeaderInterceptor(
      readGroupId: () => ref.read(activeGroupIdProvider),
    ),
  );
  dio.interceptors.add(ErrorInterceptor());

  if (kDebugMode) {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }

  return dio;
});
