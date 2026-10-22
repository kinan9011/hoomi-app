import 'package:flutter/foundation.dart' show TargetPlatform;

enum ServerUrlStatus { validHttps, validHttpInsecure, invalid }

class ServerUrlValidationResult {
  const ServerUrlValidationResult({
    required this.status,
    required this.input,
    this.normalizedValue,
  });

  final ServerUrlStatus status;
  final String input;
  final String? normalizedValue;

  bool get isValid => status != ServerUrlStatus.invalid;
  bool get isInsecure => status == ServerUrlStatus.validHttpInsecure;
}

ServerUrlValidationResult validateServerUrl(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) {
    return ServerUrlValidationResult(
      status: ServerUrlStatus.invalid,
      input: value,
    );
  }

  final normalized = _normalizeServerUrl(trimmed);
  final uri = Uri.tryParse(normalized);
  if (uri == null ||
      !uri.hasScheme ||
      !uri.hasAuthority ||
      (uri.scheme != 'http' && uri.scheme != 'https') ||
      // A base URL must name a host and must not carry a query or fragment:
      // Dio appends request paths to it verbatim.
      uri.host.isEmpty ||
      uri.host.contains('%') ||
      uri.port > 65535 ||
      uri.hasQuery ||
      uri.hasFragment) {
    return ServerUrlValidationResult(
      status: ServerUrlStatus.invalid,
      input: value,
    );
  }

  return ServerUrlValidationResult(
    status: uri.scheme == 'https'
        ? ServerUrlStatus.validHttps
        : ServerUrlStatus.validHttpInsecure,
    input: value,
    normalizedValue: normalized,
  );
}

String normalizeServerUrl(String value) => _normalizeServerUrl(value.trim());

String _normalizeServerUrl(String value) {
  var result = value;
  while (result.endsWith('/')) {
    result = result.substring(0, result.length - 1);
  }
  return result;
}

/// What to do about an entered server URL's transport security.
enum InsecureServerPolicy {
  /// https, or http to a local-network host.
  ok,

  /// http to a host that is not on the local network: allowed (Android),
  /// with an "unencrypted connection" warning.
  warnPublicHttp,

  /// http to a non-local host on iOS, where App Transport Security refuses
  /// the connection anyway.
  blockedOnIos,
}

/// True for `localhost`, loopback / private-LAN / link-local IP literals and
/// local-only names (`.local`, unqualified single-label names).
///
/// [strictAts] limits the answer to what iOS App Transport Security's
/// "allows local networking" exemption covers, i.e. drops the conventional
/// but non-ATS suffixes `.lan`, `.home`, `.internal` and `.home.arpa`.
bool isLocalNetworkHost(String host, {bool strictAts = false}) {
  var h = host.trim().toLowerCase();
  if (h.startsWith('[') && h.endsWith(']')) {
    h = h.substring(1, h.length - 1);
  }
  if (h.isEmpty) return false;
  if (h == 'localhost' || h.endsWith('.localhost')) return true;

  final v4 = RegExp(
    r'^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$',
  ).firstMatch(h);
  if (v4 != null) {
    final o = [for (var i = 1; i <= 4; i++) int.parse(v4.group(i)!)];
    if (o.any((n) => n > 255)) return false;
    return o[0] == 10 ||
        o[0] == 127 ||
        (o[0] == 172 && o[1] >= 16 && o[1] <= 31) ||
        (o[0] == 192 && o[1] == 168) ||
        (o[0] == 169 && o[1] == 254);
  }

  if (h.contains(':')) {
    // IPv6 literal: loopback, unique-local (fc00::/7), link-local (fe80::/10).
    return h == '::1' ||
        h.startsWith('fc') ||
        h.startsWith('fd') ||
        h.startsWith('fe8') ||
        h.startsWith('fe9') ||
        h.startsWith('fea') ||
        h.startsWith('feb');
  }

  if (!h.contains('.')) return true; // unqualified, e.g. "homeserver"
  if (h.endsWith('.local')) return true;
  if (strictAts) return false;
  return h.endsWith('.lan') ||
      h.endsWith('.home') ||
      h.endsWith('.internal') ||
      h.endsWith('.home.arpa');
}

/// Transport-security policy for [result] on [platform].
InsecureServerPolicy insecureServerPolicy(
  ServerUrlValidationResult result, {
  required TargetPlatform platform,
}) {
  if (!result.isInsecure) return InsecureServerPolicy.ok;
  final host = Uri.tryParse(result.normalizedValue ?? '')?.host ?? '';
  if (isLocalNetworkHost(host)) {
    // Local .lan/.home names are fine to warn about on Android but ATS does
    // not exempt them on iOS.
    if (platform == TargetPlatform.iOS &&
        !isLocalNetworkHost(host, strictAts: true)) {
      return InsecureServerPolicy.blockedOnIos;
    }
    return InsecureServerPolicy.ok;
  }
  return platform == TargetPlatform.iOS
      ? InsecureServerPolicy.blockedOnIos
      : InsecureServerPolicy.warnPublicHttp;
}
