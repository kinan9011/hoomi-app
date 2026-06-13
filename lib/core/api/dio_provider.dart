import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../env.dart';
import 'auth_token_store.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/group_header_interceptor.dart';
import 'interceptors/logging_interceptor.dart';
import '../../features/settings/controllers/active_group_notifier.dart';
import 'server_config_provider.dart';
import '../../features/auth/auth_controller.dart';
import '../../features/auth/data/auth_repository.dart';

final activeAuthTokenProvider = StateProvider<String?>((ref) => null);

final Provider<Dio> dioProvider = Provider<Dio>((ref) {
  final baseUrl = ref.watch(currentBaseUrlProvider);
  final tokenStore = ref.watch(authTokenStoreProvider);
  final timeout = Duration(seconds: environment['REQUEST_TIMEOUT_SECONDS'] as int);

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
          final response = await ref.read(authRepositoryProvider).refreshToken();
          final newToken = response.token;
          ref.read(activeAuthTokenProvider.notifier).state = newToken;
          await tokenStore.writeToken(newToken);
          return newToken;
        } catch (_) {
          return null;
        }
      },
      onLogout: () async {
        try {
          await ref.read(authControllerProvider.notifier).logout();
        } catch (_) {
          ref.read(activeAuthTokenProvider.notifier).state = null;
          await tokenStore.clearToken();
        }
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

  return dio;
});
