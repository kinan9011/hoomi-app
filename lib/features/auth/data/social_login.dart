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

/// Opens [uri] for a browser sign-in / account link. A provider so tests can
/// fake it.
///
/// Prefers the in-app browser (Custom Tabs on Android, SFSafariViewController
/// on iOS) so the user is not thrown out to another app, which App Review
/// frowns on for login. If that is unavailable or throws, falls back to the
/// external browser. The `hoomi://auth/...` redirect comes back through app
/// links either way; the in-app view is closed again by [closeAuthBrowser].
final externalUrlLauncherProvider = Provider<Future<bool> Function(Uri)>(
  (ref) => (uri) async {
    try {
      if (await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) return true;
    } catch (e) {
      printLog('[externalUrlLauncher] in-app browser unavailable: $e');
    }
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      printLog('[externalUrlLauncher] $uri: $e');
      return false;
    }
  },
);

/// Dismisses the in-app browser (SFSafariViewController stays on top of the
/// app after a custom-scheme redirect; Custom Tabs close by themselves).
/// Safe to call when nothing is open or the platform has no such view.
Future<void> closeAuthBrowser() async {
  try {
    await closeInAppWebView();
  } catch (e) {
    printLog('[closeAuthBrowser] $e');
  }
}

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
