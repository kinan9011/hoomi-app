/// Canonical path constants for Backups (files, jobs, schedules, modules,
/// destinations, validation).
///
/// Spec exposes paths under `/api/v1/backups/*` — NOT under `/api/v1/admin/*`.
/// Audit Strategy-1 regex relies on these constants being declared here.
abstract final class BackupsApiPaths {
  // ── Files ──────────────────────────────────────────────────────────────────
  static const String files                = '/api/v1/backups/files';
  static String file(String id)            => '/api/v1/backups/files/$id';

  // ── Jobs ───────────────────────────────────────────────────────────────────
  static const String jobs                 = '/api/v1/backups/jobs';
  static String job(String id)             => '/api/v1/backups/jobs/$id';
  static String cancelJob(String id)       => '/api/v1/backups/jobs/$id/cancel';

  // ── Import / Export / Validate / Modules ────────────────────────────────────
  static const String export               = '/api/v1/backups/export';
  static const String import_              = '/api/v1/backups/import';
  static const String validate             = '/api/v1/backups/validate';
  static const String modules              = '/api/v1/backups/modules';

  // ── Schedules ──────────────────────────────────────────────────────────────
  static const String schedules            = '/api/v1/backups/schedules';
  static String schedule(String id)        => '/api/v1/backups/schedules/$id';
  static String scheduleDestinations(String id) =>
      '/api/v1/backups/schedules/$id/test-destinations';
}
