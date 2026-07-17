import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Provider for FlutterSecureStorage with platform-hardened options.
/// Android: uses custom cipher encryption (hardware-backed when available;
///   EncryptedSharedPreferences was deprecated in v10, data auto-migrates)
/// iOS: accessible only after first device unlock (survives app restart)
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return FlutterSecureStorage(
    aOptions: const AndroidOptions(),
    iOptions: const IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
  );
});
