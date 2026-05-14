enum ScanResultType { hoomiMatch, barcodeMatch, notFound, unknown }

class ScanResult {
  const ScanResult._({required this.type, this.itemId, this.rawValue});

  const ScanResult.hoomiMatch(String itemId)
    : this._(type: ScanResultType.hoomiMatch, itemId: itemId);

  const ScanResult.barcodeMatch(String itemId, String rawValue)
    : this._(
        type: ScanResultType.barcodeMatch,
        itemId: itemId,
        rawValue: rawValue,
      );

  const ScanResult.notFound(String rawValue)
    : this._(type: ScanResultType.notFound, rawValue: rawValue);

  const ScanResult.unknown() : this._(type: ScanResultType.unknown);

  final ScanResultType type;
  final String? itemId;
  final String? rawValue;
}
