/// Canonical path constants for Items, Tags, Item Templates,
/// Items Attachments, Item Maintenance, Lending, Trash, and QR code APIs.
/// Purpose: ensures the audit tool's Strategy-1 regex finds all paths
/// in these tag sections.
///
/// Parameterised paths use static methods so the audit tool's method-path
/// regex can extract the full interpolated string (e.g. '/api/v1/items/$id/qrcode').
abstract final class ItemsApiPaths {
  // ── Items (non-parameterised) ─────────────────────────────────────────────
  static const String items             = '/api/v1/items';
  static const String itemsFields       = '/api/v1/items/fields';
  static const String itemsFieldsValues = '/api/v1/items/fields/values';
  static const String itemsBulkEdit     = '/api/v1/items/bulk-edit';
  static const String itemsExport       = '/api/v1/items/export';
  static const String itemsImport       = '/api/v1/items/import';

  // ── Items (parameterised — static methods for audit Strategy-1 detection) ──
  static String item(String id)                 => '/api/v1/items/$id';
  static String itemDuplicate(String id)        => '/api/v1/items/$id/duplicate';
  static String itemPath(String id)             => '/api/v1/items/$id/path';
  static String itemQrCode(String id)           => '/api/v1/items/$id/qrcode';
  static String itemActivity(String id)         => '/api/v1/items/$id/activity';
  static String itemConditionEntries(String id) => '/api/v1/items/$id/condition-entries';
  static String itemAttachments(String id)      => '/api/v1/items/$id/attachments';
  static String itemAttachment(String id, String aId) =>
      '/api/v1/items/$id/attachments/$aId';
  static String itemMaintenance(String id)      => '/api/v1/items/$id/maintenance';
  static String itemLending(String id)          => '/api/v1/items/$id/lending';

  // ── Assets ────────────────────────────────────────────────────────────────
  static String asset(String id)                => '/api/v1/assets/$id';

  // ── Barcode / QR code ─────────────────────────────────────────────────────
  static const String barcodeSearch             = '/api/v1/products/search-from-barcode';
  static const String qrcode                    = '/api/v1/qrcode';
  static const String ocrReceipt                = '/api/v1/ocr/receipt';

  // ── Labelmaker ────────────────────────────────────────────────────────────
  static String labelmakerItem(String id)       => '/api/v1/labelmaker/item/$id';
  static String labelmakerAsset(String id)      => '/api/v1/labelmaker/assets/$id';

  // ── Trash ─────────────────────────────────────────────────────────────────
  static const String trashItems                = '/api/v1/trash/items';
  static String trashItemPermanent(String id)   => '/api/v1/trash/items/$id/permanent';
  static String trashItemRestore(String id)     => '/api/v1/trash/items/$id/restore';

  // ── Tags ──────────────────────────────────────────────────────────────────
  static const String tags                      = '/api/v1/tags';
  static String tag(String id)                  => '/api/v1/tags/$id';

  // ── Item Templates ────────────────────────────────────────────────────────
  static const String templates                 = '/api/v1/templates';
  static String template(String id)             => '/api/v1/templates/$id';
  static String templateCreateItem(String id)   => '/api/v1/templates/$id/create-item';

  // ── Maintenance (top-level resource) ─────────────────────────────────────
  static const String maintenanceList            = '/api/v1/maintenance';
  static String maintenance(String id)          => '/api/v1/maintenance/$id';

  // ── Lending (top-level resource) ──────────────────────────────────────────
  static const String lendingActiveCount        = '/api/v1/lending/active-count';
  static String lending(String id)              => '/api/v1/lending/$id';
  static String lendingReturn(String id)        => '/api/v1/lending/$id/return';

  // ── Templates (additional) ───────────────────────────────────────────────
  static String templateDuplicate(String id)     => '/api/v1/templates/$id/duplicate';

  // ── Shared view ─────────────────────────────────────────────────────────
  static String shared(String token)            => '/api/v1/shared/$token';
}
