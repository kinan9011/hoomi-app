import 'package:dio/dio.dart';

import '../auth_token_store.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required AuthTokenStore tokenStore,
    required Future<String?> Function() readActiveToken,
  }) : _tokenStore = tokenStore,
       _readActiveToken = readActiveToken;

  final AuthTokenStore _tokenStore;
  final Future<String?> Function() _readActiveToken;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final inMemoryToken = await _readActiveToken();
    final storedToken = inMemoryToken ?? await _tokenStore.readToken();

    if (storedToken != null && storedToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $storedToken';
    }

    handler.next(options);
  }
}
