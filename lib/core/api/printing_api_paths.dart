// 3D Printing module REST API path constants.

// ignore_for_file: prefer_single_quotes

abstract final class PrintingApiPaths {
  // --- Filaments ---

  /// List / create filaments (materials).
  static const String filaments = '/api/v1/printing/filaments';

  /// GET / PUT / DELETE a single filament.
  static String filament(String id) => '/api/v1/printing/filaments/$id';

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

  // --- Labelmaker ---

  /// Spool label PNG image.
  static String spoolLabel(String id) => '/api/v1/labelmaker/spool/$id';
}
