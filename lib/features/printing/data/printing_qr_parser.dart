// Pure URI parser for the printing QR payloads. Returns the lowercased spool
// UUID when the input matches one of the two accepted forms, or `null` for
// anything else. Used by both the printing scanner screen and the
// `web+hoomi://S-{uuid}` deep-link branch in `app.dart`, so any new payload
// shape must be added here once and surfaces everywhere (D-15).

/// Case-insensitive match for the custom payload form.
///
/// Examples accepted:
/// - `WEB+HOOMI:S-12345678-1234-1234-1234-123456789abc`
/// - `web+hoomi:s-12345678-1234-1234-1234-123456789abc` (trailing space ok)
final RegExp _webPlusHoomi = RegExp(
  r'^web\+hoomi:s-([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})\s*$',
  caseSensitive: false,
);

/// Case-insensitive match for the HTTPS fallback URL. Trailing slash is
/// tolerated; the host is intentionally not allow-listed (D-15 — the parser
/// must never trust arbitrary scanned hosts). Accepts both the app's
/// `/printing/spools/{uuid}` and the server label's `/printing/{uuid}`
/// (`GET /labelmaker/spool/{id}` encodes the web detail route).
final RegExp _httpsSpool = RegExp(
  r'^https?://[^/]+/printing/(?:spools/)?([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})/?\s*$',
  caseSensitive: false,
);

/// Extracts the spool UUID from a scanned payload or deep-link URI, or
/// returns `null` if the input does not match an accepted form. The UUID is
/// always lowercased so downstream code can compare it against backend
/// strings without case-sensitivity surprises.
String? extractSpoolUuid(String raw) {
  final trimmed = raw.trim();
  final m1 = _webPlusHoomi.firstMatch(trimmed);
  if (m1 != null) return m1.group(1)!.toLowerCase();
  final m2 = _httpsSpool.firstMatch(trimmed);
  if (m2 != null) return m2.group(1)!.toLowerCase();
  return null;
}
