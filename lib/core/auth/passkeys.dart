import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:passkeys/authenticator.dart';
import 'package:passkeys/types.dart';

import '../api/app_exception.dart';

/// The platform passkey (WebAuthn) authenticator. Overridden in tests.
final passkeyAuthenticatorProvider = Provider<PasskeyAuthenticatorInterface>(
  (_) => PasskeyAuthenticator(),
);

/// Passkeys run on Android, iOS and the web build only.
bool get passkeysSupportedPlatform =>
    kIsWeb ||
    defaultTargetPlatform == TargetPlatform.android ||
    defaultTargetPlatform == TargetPlatform.iOS;

/// The server answers 503 `webauthn_not_configured` when it has no RP ID.
bool isPasskeyNotConfigured(Object error) =>
    error is AppException && error.code == 'webauthn_not_configured';

/// The user closed the system passkey sheet.
bool isPasskeyCancelled(Object error) => error is PasskeyAuthCancelledException;

/// Builds the platform request from the server's begin response. go-webauthn
/// wraps the options in `{publicKey: {...}}`.
Map<String, dynamic> passkeyOptions(Map<String, dynamic>? beginResponse) {
  final options = beginResponse?['publicKey'];
  if (options is! Map<String, dynamic>) {
    throw const FormatException('passkey begin: missing publicKey');
  }
  return options;
}
