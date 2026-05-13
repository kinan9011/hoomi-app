import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/secure_storage_provider.dart';
import '../env.dart';

final authTokenStoreProvider = Provider<AuthTokenStore>((ref) {
  return AuthTokenStore(ref.read(secureStorageProvider));
});

class AuthTokenStore {
  const AuthTokenStore(this._storage);

  final dynamic _storage;

  Future<String?> readToken() {
    return _storage.read(key: Env.authTokenKey) as Future<String?>;
  }

  Future<void> writeToken(String token) {
    return _storage.write(key: Env.authTokenKey, value: token) as Future<void>;
  }

  Future<void> clearToken() {
    return _storage.delete(key: Env.authTokenKey) as Future<void>;
  }
}
