import '../../items/models/item_collection_match.dart';

enum ScanResultType {
  /// A Hoomi item label (UUID or asset ID) resolved in the current collection.
  hoomiMatch,

  /// A product barcode matched an item's barcode.
  barcodeMatch,

  /// A Hoomi location label — open the location.
  locationMatch,

  /// A 3D-printing spool label — open the spool.
  spoolMatch,

  /// A barcode with no matching item — offer to create one.
  notFound,

  /// A Hoomi item/asset label that does not resolve in the current
  /// collection (deleted, or it belongs to another collection).
  unavailable,

  /// A Hoomi item/asset label that is not in the current collection but is
  /// in other collections of this user — offer to switch ([matches]).
  otherCollection,

  /// The lookup failed (offline, server error) — the user can retry.
  lookupFailed,

  /// Not something Hoomi understands.
  unknown,
}

class ScanResult {
  const ScanResult._({
    required this.type,
    this.targetId,
    this.rawValue,
    this.matches = const [],
    this.itemName,
    this.locationName,
  });

  const ScanResult.hoomiMatch(
    String itemId, {
    String? itemName,
    String? locationName,
  }) : this._(
         type: ScanResultType.hoomiMatch,
         targetId: itemId,
         itemName: itemName,
         locationName: locationName,
       );

  const ScanResult.barcodeMatch(
    String itemId,
    String rawValue, {
    String? itemName,
    String? locationName,
  }) : this._(
         type: ScanResultType.barcodeMatch,
         targetId: itemId,
         rawValue: rawValue,
         itemName: itemName,
         locationName: locationName,
       );

  const ScanResult.locationMatch(String locationId)
    : this._(type: ScanResultType.locationMatch, targetId: locationId);

  const ScanResult.spoolMatch(String spoolId)
    : this._(type: ScanResultType.spoolMatch, targetId: spoolId);

  const ScanResult.notFound(String rawValue)
    : this._(type: ScanResultType.notFound, rawValue: rawValue);

  const ScanResult.unavailable(String rawValue)
    : this._(type: ScanResultType.unavailable, rawValue: rawValue);

  const ScanResult.otherCollection(
    List<ItemCollectionMatch> matches,
    String rawValue,
  ) : this._(
        type: ScanResultType.otherCollection,
        rawValue: rawValue,
        matches: matches,
      );

  const ScanResult.lookupFailed(String rawValue)
    : this._(type: ScanResultType.lookupFailed, rawValue: rawValue);

  const ScanResult.unknown([String? rawValue])
    : this._(type: ScanResultType.unknown, rawValue: rawValue);

  final ScanResultType type;

  /// The resolved item / location / spool ID, when [type] is a match.
  final String? targetId;
  final String? rawValue;

  /// Where the item is instead, for [ScanResultType.otherCollection].
  final List<ItemCollectionMatch> matches;

  /// Name and location of the matched item (hoomi/barcode matches), from the
  /// record the lookup already loaded; shown on the "Found it" card.
  final String? itemName;
  final String? locationName;

  /// The resolved item ID for [ScanResultType.hoomiMatch] and
  /// [ScanResultType.barcodeMatch]; `null` otherwise.
  String? get itemId => switch (type) {
    ScanResultType.hoomiMatch || ScanResultType.barcodeMatch => targetId,
    _ => null,
  };
}
