// 3D Printing module REST API path constants.

// ignore_for_file: prefer_single_quotes

abstract final class PrintingApiPaths {
  // --- Materials (legacy: "filaments") ---
  // ponytail: backend route is `/printing/materials/*` even though internal types
  // and the `Filament` table name still use the legacy word. Divergence #9.

  /// List / create materials (filaments).
  static const String materials = '/api/v1/printing/materials';

  /// GET / PUT / DELETE a single material.
  static String material(String id) => '/api/v1/printing/materials/$id';

  // --- Spools ---

  /// List / create spools.
  static const String spools = '/api/v1/printing/spools';

  /// Low-stock spools (<10% remaining).
  static const String spoolsLow = '/api/v1/printing/spools/low';

  /// GET / PUT / DELETE a single spool.
  static String spool(String id) => '/api/v1/printing/spools/$id';

  /// PATCH manual weight adjustment for a spool.
  static String spoolAdjustWeight(String id) =>
      '/api/v1/printing/spools/$id/adjust-weight';

  /// POST atomic consumption by weight OR length.
  static String spoolUse(String id) => '/api/v1/printing/spools/$id/use';

  /// PUT record gross scale reading.
  static String spoolMeasure(String id) =>
      '/api/v1/printing/spools/$id/measure';

  // --- Print Jobs ---

  /// List / create print jobs for a spool.
  static String spoolJobs(String spoolId) =>
      '/api/v1/printing/spools/$spoolId/jobs';

  /// GET / PUT / DELETE a single print job.
  static String printJob(String id) => '/api/v1/printing/jobs/$id';

  // --- Stats & Analytics ---

  /// Job statistics summary.
  static const String stats = '/api/v1/printing/stats';

  /// Analytics KPI summary.
  static const String analyticsSummary = '/api/v1/printing/analytics/summary';

  /// Monthly consumption data.
  static const String analyticsConsumption =
      '/api/v1/printing/analytics/consumption';

  /// Material breakdown + quarterly spend.
  static const String analyticsBreakdown =
      '/api/v1/printing/analytics/breakdown';

  /// Print-time aggregates by material + per-printer.
  /// `byPrinter` is always present (possibly empty); `hasPrinters` is the
  /// truth signal (divergence #24).
  static const String analyticsTime = '/api/v1/printing/analytics/time';

  /// Cost metrics per material family (avg $/g, total spend, spool count).
  static const String analyticsCosts = '/api/v1/printing/analytics/costs';

  // --- Labelmaker ---

  /// Spool label PNG image.
  static String spoolLabel(String id) => '/api/v1/labelmaker/spool/$id';

  /// Item label PNG image (Vue parity). Returns PNG bytes.
  static String itemLabel(String id) => '/api/v1/labelmaker/item/$id';

  /// Asset label PNG image (Vue parity). Returns PNG bytes.
  static String assetLabel(String id) => '/api/v1/labelmaker/asset/$id';

  // --- Manufacturers ---

  /// List / create manufacturers.
  static const String manufacturers = '/api/v1/printing/manufacturers';

  /// GET / PUT / DELETE a single manufacturer.
  static String manufacturer(String id) => '/api/v1/printing/manufacturers/$id';

  /// Manufacturers list/create and item — same filename slot kept
  /// for controllers that prefer the historical name.
  static String filament(String id) => material(id);
  static const String filaments = materials;

  // --- Extra Field Definitions (FOUND-01) ---

  /// List / create extra-field definitions for a given entity.
  /// Query: ?entity=manufacturer|filament|spool (see divergence #21 for inline error shape).
  static const String extraFieldDefs = '/api/v1/printing/extra-field-defs';

  /// GET / PUT / DELETE a single extra-field definition.
  static String extraFieldDef(String id) =>
      '/api/v1/printing/extra-field-defs/$id';

  // --- Printers (Phase 89) ---

  static const String printers = '/api/v1/printing/printers';

  static String printer(String id) => '/api/v1/printing/printers/$id';

  /// Probe endpoint — POST with {url, apiKey?} to test connectivity
  /// *without* saving a printer. Always returns HTTP 200 with a
  /// `success` flag in the body (divergence #4).
  static const String printerTestProbe = '/api/v1/printing/printers/test';

  static String printerTest(String id) => '/api/v1/printing/printers/$id/test';

  static String printerToggle(String id) =>
      '/api/v1/printing/printers/$id/toggle';

  /// GET the printer's slots (Bambu AMS trays); PUT `/{idx}` assigns a spool.
  static String printerSlots(String id) =>
      '/api/v1/printing/printers/$id/slots';

  static String printerSlot(String id, int idx) =>
      '/api/v1/printing/printers/$id/slots/$idx';

  // --- Auto-tracked usage: pending queue + review ---

  /// GET usage that no spool could be charged for.
  static const String pendingUsages = '/api/v1/printing/pending-usages';

  /// DELETE = dismiss.
  static String pendingUsage(String id) =>
      '/api/v1/printing/pending-usages/$id';

  /// POST {spoolId} → 201 PrintJob.
  static String pendingUsageAssign(String id) =>
      '/api/v1/printing/pending-usages/$id/assign';

  /// GET jobs with a `reviewReason`. Literal path next to `/jobs/{id}`.
  static const String jobsReview = '/api/v1/printing/jobs/review';

  static String printJobConfirm(String id) =>
      '/api/v1/printing/jobs/$id/confirm';

  static String printJobReassign(String id) =>
      '/api/v1/printing/jobs/$id/reassign';

  // --- Settings + Dashboard-config (Phase 90) ---

  static const String settings = '/api/v1/printing/settings';

  static const String dashboardConfig = '/api/v1/printing/dashboard-config';

  // --- Backup (Phase 92) ---

  static const String backupExport = '/api/v1/printing/backup/export';

  static const String backupImport = '/api/v1/printing/backup/import';

  // --- Spool Bulk + Batch + Weight History (Phase 91) ---

  static const String spoolsBulk = '/api/v1/printing/spools/bulk';

  static const String spoolsBatch = '/api/v1/printing/spools/batch';

  static String spoolWeightHistory(String id) =>
      '/api/v1/printing/spools/$id/weight-history';

  // --- External Catalog (Phase 152) ---

  /// Browse the cached, global external filament catalog.
  static const String externalFilaments = '/api/v1/printing/external/filaments';

  /// Alias path for the same cached catalog (per D-02; the first screen uses
  /// `externalFilaments`; reserved for future routing).
  static const String externalMaterials = '/api/v1/printing/external/materials';

  /// POST to import one catalog entry into the current group.
  static String importExternalFilament(String id) =>
      '/api/v1/printing/external/filaments/$id/import';

  /// POST official SpoolmanDB synchronization.
  static const String externalSync = '/api/v1/printing/external/sync';

  /// POST one-time arbitrary public JSON preview.
  static const String externalJsonPreview =
      '/api/v1/printing/external/json/preview';

  /// POST normalized candidates for partial-success bulk import.
  static const String externalBulkImport =
      '/api/v1/printing/external/filaments/bulk-import';

  /// POST per-conflict resolutions returned by [CatalogConflict] (Vue parity).
  static const String externalBulkResolve =
      '/api/v1/printing/external/filaments/bulk-resolve';

  /// GET aggregate facet counts for the catalog filters (Vue parity).
  static const String externalFacets =
      '/api/v1/printing/external/filaments/facets';

  /// CRUD endpoints for user-managed catalog sources (Vue parity).
  static const String catalogSources = '/api/v1/printing/catalog/sources';

  static String catalogSourceById(String id) =>
      '/api/v1/printing/catalog/sources/$id';

  static String catalogSourceRefresh(String id) =>
      '/api/v1/printing/catalog/sources/$id/refresh';

  /// List / create label presets for the current group.
  static const String labelPresets = '/api/v1/printing/label-presets';

  /// GET / PUT / DELETE a single label preset.
  static String labelPresetById(String id) =>
      '/api/v1/printing/label-presets/$id';
}
