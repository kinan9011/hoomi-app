import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/logging/logs.dart';
import '../models/auth_models.dart';
import 'auth_repository.dart';

/// Where the browser hands control back after a provider sign-in (A1) or an
/// account link (PR6). The backend only accepts the `hoomi://` scheme.
const socialLoginRedirectUri = 'hoomi://auth/callback';
const authLinkRedirectUri = 'hoomi://auth/linked';

/// PKCE (RFC 7636, S256). The backend requires it for `hoomi://` redirects, so
/// another app that registers the scheme can't redeem an intercepted code.
class Pkce {
  Pkce._(this.verifier);

  /// 32 random bytes → a 43-char base64url verifier.
  factory Pkce.generate([Random? random]) {
    final rng = random ?? Random.secure();
    final bytes = List<int>.generate(32, (_) => rng.nextInt(256));
    return Pkce._(_base64Url(bytes));
  }

  final String verifier;

  String get challenge =>
      _base64Url(sha256.convert(ascii.encode(verifier)).bytes);

  static String _base64Url(List<int> bytes) =>
      base64UrlEncode(bytes).replaceAll('=', '');
}

/// Label for this device in the sessions list (PR4), e.g. `Hoomi app · Android`.
/// ponytail: platform name only; no device-model plugin in pubspec.
String hoomiDeviceLabel() {
  final platform = switch (defaultTargetPlatform) {
    TargetPlatform.android => 'Android',
    TargetPlatform.iOS => 'iOS',
    TargetPlatform.macOS => 'macOS',
    TargetPlatform.windows => 'Windows',
    TargetPlatform.linux => 'Linux',
    TargetPlatform.fuchsia => 'Fuchsia',
  };
  return kIsWeb ? 'Hoomi web' : 'Hoomi app · $platform';
}

/// Opens [uri] in the external browser. A provider so tests can fake it.
final externalUrlLauncherProvider = Provider<Future<bool> Function(Uri)>(
  (ref) => (uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      printLog('[externalUrlLauncher] $uri: $e');
      return false;
    }
  },
);

/// Sign-in providers the server offers (from `GET /status`). Empty when the
/// server has none or can't be reached — the login form still works.
final socialAuthProvidersProvider =
    FutureProvider.autoDispose<List<AuthProviderInfo>>((ref) async {
      try {
        return await ref.watch(authRepositoryProvider).fetchAuthProviders();
      } catch (e) {
        printLog('[socialAuthProviders] $e');
        return const [];
      }
    });
