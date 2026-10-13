import '../../printing/data/printing_qr_parser.dart';

/// What a scanned (or typed) code points at, before any network lookup.
enum ScanPayloadKind {
  /// A Hoomi item UUID (`hoomi://items/<id>`, `hoomi://item/<id>`,
  /// `https://<host>/item/<id>` from the backend label maker, or a bare UUID
  /// from the in-app label maker).
  item,

  /// A Hoomi asset ID (`000-123`, `#000-123`, `123`, or
  /// `https://<host>/a/000-123`).
  assetId,

  /// A Hoomi location UUID (`hoomi://location/<id>`,
  /// `https://<host>/location/<id>`).
  location,

  /// A 3D-printing spool QR (`web+hoomi:S-<uuid>` or the HTTPS fallback).
  spool,

  /// A product/serial barcode that may match an item's barcode.
  barcode,

  /// Anything else (Wi-Fi configs, foreign URLs, free text, …).
  unknown,
}

/// Pure, side-effect free classification of a scanned value.
///
/// The host of an HTTP(S) label URL is deliberately not trusted: only the ID
/// is extracted and it is resolved against the current collection through
/// the app's own API, so a foreign host can never redirect the user.
class ScanPayload {
  const ScanPayload._(this.kind, this.value);

  final ScanPayloadKind kind;

  /// The normalised identifier for [kind] (UUID, digits-only asset ID,
  /// barcode), or the trimmed raw value for [ScanPayloadKind.unknown].
  final String value;

  static final RegExp _uuid = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  /// `000-123`, `#000-123`, `000123`, `#123` — the backend serialises asset
  /// IDs as zero-padded `XXX-XXX`, while bulk label sheets print plain ints.
  static final RegExp _assetId = RegExp(r'^#?(\d{3}-\d{3,}|\d{1,7})$');

  static final RegExp _barcode = RegExp(r'^[A-Za-z0-9]{8,80}$');

  static bool isUuid(String value) => _uuid.hasMatch(value);

  factory ScanPayload.parse(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return const ScanPayload._(ScanPayloadKind.unknown, '');
    }

    final spool = extractSpoolUuid(trimmed);
    if (spool != null) {
      return ScanPayload._(ScanPayloadKind.spool, spool);
    }

    if (_uuid.hasMatch(trimmed)) {
      return ScanPayload._(ScanPayloadKind.item, trimmed.toLowerCase());
    }

    final asset = _parseAssetId(trimmed);
    if (asset != null) {
      return ScanPayload._(ScanPayloadKind.assetId, asset);
    }

    final uri = Uri.tryParse(trimmed);
    if (uri != null && uri.hasScheme) {
      return _parseUri(uri, trimmed);
    }

    final compact = trimmed.replaceAll(RegExp(r'[\s-]'), '');
    if (_barcode.hasMatch(compact)) {
      return ScanPayload._(ScanPayloadKind.barcode, trimmed);
    }

    return ScanPayload._(ScanPayloadKind.unknown, trimmed);
  }

  static ScanPayload _parseUri(Uri uri, String trimmed) {
    final scheme = uri.scheme.toLowerCase();
    final List<String> segments;
    if (scheme == 'hoomi') {
      // hoomi://items/<id> → host "items", path "/<id>".
      segments = [uri.host.toLowerCase(), ...uri.pathSegments];
    } else if (scheme == 'http' || scheme == 'https') {
      segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    } else {
      return ScanPayload._(ScanPayloadKind.unknown, trimmed);
    }

    if (segments.length >= 2) {
      // Use the last `<kind>/<id>` pair so a sub-path deployment
      // (https://host/hoomi/item/<id>) still resolves.
      final kind = segments[segments.length - 2].toLowerCase();
      final id = segments.last;
      switch (kind) {
        case 'item' || 'items' when _uuid.hasMatch(id):
          return ScanPayload._(ScanPayloadKind.item, id.toLowerCase());
        case 'location' || 'locations' when _uuid.hasMatch(id):
          return ScanPayload._(ScanPayloadKind.location, id.toLowerCase());
        case 'a' || 'asset' || 'assets':
          final asset = _parseAssetId(id);
          if (asset != null) {
            return ScanPayload._(ScanPayloadKind.assetId, asset);
          }
      }
    }
    return ScanPayload._(ScanPayloadKind.unknown, trimmed);
  }

  /// Returns the digits-only asset ID (no leading zeros stripped — the
  /// backend parses it as an int) or `null` if [value] is not an asset ID.
  static String? _parseAssetId(String value) {
    if (!_assetId.hasMatch(value)) return null;
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty || int.tryParse(digits) == 0) return null;
    return digits;
  }
}
