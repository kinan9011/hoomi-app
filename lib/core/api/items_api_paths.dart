/// Canonical path constants for Items, Tags, Item Templates,
/// Items Attachments, and Item Maintenance APIs.
/// Purpose: ensures the audit tool's Strategy-1 regex finds all paths
/// in these tag sections.
abstract final class ItemsApiPaths {
  // ── Items ─────────────────────────────────────────────────────────────────
  static const String items              = '/api/v1/items';
  static const String itemsFields        = '/api/v1/items/fields';
  static const String itemsFieldsValues  = '/api/v1/items/fields/values';
  static const String itemsBulkEdit      = '/api/v1/items/bulk-edit';
  static const String itemsExport        = '/api/v1/items/export';
  static const String itemsImport        = '/api/v1/items/import';
  static const String itemId             = '/api/v1/items/';      // + {id}
  static const String itemDuplicate      = '/api/v1/items/';      // + {id}/duplicate
  static const String itemPath           = '/api/v1/items/';      // + {id}/path
  static const String itemQrCode         = '/api/v1/items/';      // + {id}/qrcode
  static const String itemActivity       = '/api/v1/items/';      // + {id}/activity
  static const String itemConditionEntries = '/api/v1/items/';    // + {id}/condition-entries
  static const String itemAttachments    = '/api/v1/items/';      // + {id}/attachments
  static const String itemAttachmentId   = '/api/v1/items/';      // + {id}/attachments/{attachmentId}
  static const String itemMaintenance    = '/api/v1/items/';      // + {id}/maintenance
  static const String itemLending        = '/api/v1/items/';      // + {id}/lending

  // ── Assets ────────────────────────────────────────────────────────────────
  static const String assetId            = '/api/v1/assets/';     // + {id}

  // ── Tags ──────────────────────────────────────────────────────────────────
  static const String tags               = '/api/v1/tags';
  static const String tagId              = '/api/v1/tags/';        // + {id}

  // ── Item Templates ────────────────────────────────────────────────────────
  static const String templates          = '/api/v1/templates';
  static const String templateId         = '/api/v1/templates/';   // + {id}
  static const String templateCreateItem = '/api/v1/templates/';   // + {id}/create-item

  // ── Maintenance (top-level resource) ─────────────────────────────────────
  static const String maintenanceId      = '/api/v1/maintenance/'; // + {id}

  // ── Lending (top-level resource) ──────────────────────────────────────────
  static const String lendingId          = '/api/v1/lending/';     // + {id}
  static const String lendingReturn      = '/api/v1/lending/';     // + {id}/return
}
