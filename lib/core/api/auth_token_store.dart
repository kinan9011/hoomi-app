import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../auth/secure_storage_provider.dart';
import '../env.dart';

final authTokenStoreProvider = Provider<AuthTokenStore>((ref) {
  return AuthTokenStore(ref.read(secureStorageProvider));
});

class AuthTokenStore {
  const AuthTokenStore(this._storage);

  final FlutterSecureStorage _storage;

  Future<String?> readToken() {
    return _storage.read(key: environment['KEY_AUTH_TOKEN'] as String);
  }

  Future<void> writeToken(String token) {
    return _storage.write(key: environment['KEY_AUTH_TOKEN'] as String, value: token);
  }

  Future<void> clearToken() {
    return _storage.delete(key: environment['KEY_AUTH_TOKEN'] as String);
  }
}
