/// Canonical path constants for the /v1/actions/* server-side maintenance
/// and inventory-wipe endpoints (POST).
abstract final class ActionsApiPaths {
  static const String createMissingThumbnails =
      '/api/v1/actions/create-missing-thumbnails';
  static const String ensureAssetIds      = '/api/v1/actions/ensure-asset-ids';
  static const String ensureImportRefs    = '/api/v1/actions/ensure-import-refs';
  static const String setPrimaryPhotos    = '/api/v1/actions/set-primary-photos';
  static const String wipeInventory       = '/api/v1/actions/wipe-inventory';
  static const String zeroItemTimeFields  = '/api/v1/actions/zero-item-time-fields';
}
