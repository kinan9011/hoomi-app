import '../models/printing_models.dart';

/// Thrown by [qrPayloadsFor] when the requested [QRDisplayMode] requires a
/// URL URI but no [baseUrl] was supplied. Callers catch and render an inline
/// "Configure server URL in Settings" message — never crash.
class MissingBaseUrlException implements Exception {
  const MissingBaseUrlException(this.mode);

  final QRDisplayMode mode;

  @override
  String toString() =>
      'MissingBaseUrlException: QR mode "$mode" requires a baseUrl';
}

/// Resolves the [QRDisplayMode] + [spoolId] + [baseUrl] triple to a list
/// of URI strings to encode as QR codes. Empty list means "do not render
/// a QR" (mode == none). Modes that require a URL ([QRDisplayMode.url]
/// and [QRDisplayMode.both]) throw [MissingBaseUrlException] when
/// [baseUrl] is null or empty — callers must catch and render fallback.
///
/// Trailing slash on [baseUrl] is stripped before joining the path.
List<String> qrPayloadsFor({
  required QRDisplayMode mode,
  required String spoolId,
  String? baseUrl,
}) {
  final webscheme = 'WEB+HOOMI:S-$spoolId';
  switch (mode) {
    case QRDisplayMode.webscheme:
      return [webscheme];
    case QRDisplayMode.url:
      return [_spoolUrl(spoolId, baseUrl)];
    case QRDisplayMode.both:
      return [webscheme, _spoolUrl(spoolId, baseUrl)];
    case QRDisplayMode.none:
      return const <String>[];
  }
}

String _spoolUrl(String spoolId, String? baseUrl) {
  if (baseUrl == null || baseUrl.trim().isEmpty) {
    // ponytail: throw is the simplest control-flow for the caller; a sealed
    // Result would buy exhaustive switch but the single caller is a widget
    // that catches inline. Revisit if a second caller appears.
    throw const MissingBaseUrlException(QRDisplayMode.url);
  }
  final normalized = baseUrl.endsWith('/')
      ? baseUrl.substring(0, baseUrl.length - 1)
      : baseUrl;
  // Same form as server-printed labels and the web detail route (PRT4).
  return '$normalized/printing/$spoolId';
}
