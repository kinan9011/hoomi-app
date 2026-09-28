// Pure header -> field_key auto-mapping for staged spreadsheet import
// (Wave 6, import.md). No I/O, no Dio — safe to unit test directly.

/// The field keys a spreadsheet column can be mapped to. A subset of
/// `fieldkey.go`'s full vocabulary — the ones the item edit form actually
/// has a control for (see wardrobe_item_form_screen.dart's prefill mapping).
const List<String> wardrobeImportFieldKeys = [
  'name',
  'brand',
  'category',
  'subcategory',
  'color',
  'pattern',
  'material',
  'size',
  'size_system',
  'fit',
  'price',
  'currency',
  'purchase_date',
  'store',
  'description',
  'ean',
  'sku',
];

/// Auto-maps one header cell to a field key, or `''` if none matches.
/// Handles the backend's documented `HB.field.<key>` convention (import.md)
/// plus a case/whitespace/hyphen-insensitive direct match against
/// [wardrobeImportFieldKeys].
String autoMapImportColumn(String header) {
  final trimmed = header.trim();
  const prefix = 'HB.field.';
  if (trimmed.startsWith(prefix)) {
    final key = trimmed.substring(prefix.length).trim().toLowerCase();
    return wardrobeImportFieldKeys.contains(key) ? key : '';
  }
  final normalized = trimmed.toLowerCase().replaceAll(RegExp(r'[\s-]+'), '_');
  return wardrobeImportFieldKeys.contains(normalized) ? normalized : '';
}
