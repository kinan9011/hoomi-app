import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_api/api.dart';
import '../features/settings/data/settings_repository.dart';
import '../features/authentication/data/auth_repository.dart';

class AuthClient extends http.BaseClient {
  final http.Client _inner;
  final Ref ref;

  AuthClient(this._inner, this.ref);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final token = ref.read(authTokenProvider);
    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    return _inner.send(request);
  }
}

final hoomiApiProvider = Provider<ApiClient>((ref) {
  final backendUrl = ref.watch(backendUrlProvider);
  final client = ApiClient(basePath: backendUrl);
  client.client = AuthClient(http.Client(), ref);
  return client;
});
