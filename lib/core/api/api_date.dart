/// Central date-serialization helpers for API wire format.
///
/// Use these as [JsonKey.toJson] targets in Freezed models.
/// - [apiDateOnly] / [apiDateOnlyOrNull]: for OpenAPI `format: date` fields
///   (warranty, purchase, expiry, insurance, billing, maintenance dates).
///   Emits YYYY-MM-DD using the DateTime's own year/month/day — no UTC
///   conversion — so user-entered calendar dates are never shifted by timezone.
/// - [apiDateTime] / [apiDateTimeOrNull]: for OpenAPI `format: date-time`
///   fields (server timestamps, reading timestamps). Emits UTC ISO-8601.
library;

/// Formats a DateTime as a date-only string (YYYY-MM-DD).
String apiDateOnly(DateTime dt) =>
    '${dt.year.toString().padLeft(4, '0')}-'
    '${dt.month.toString().padLeft(2, '0')}-'
    '${dt.day.toString().padLeft(2, '0')}';

/// Formats a DateTime as a date-only string but appended with T00:00:00Z.
String apiDateWithMidnightUTC(DateTime dt) =>
    '${dt.year.toString().padLeft(4, '0')}-'
    '${dt.month.toString().padLeft(2, '0')}-'
    '${dt.day.toString().padLeft(2, '0')}T00:00:00Z';

/// Formats a DateTime as a full ISO-8601 UTC timestamp.
String apiDateTime(DateTime dt) => dt.toUtc().toIso8601String();

/// Nullable variant of [apiDateOnly] — returns null if [dt] is null.
String? apiDateOnlyOrNull(DateTime? dt) => dt == null ? null : apiDateOnly(dt);

/// Nullable variant of [apiDateWithMidnightUTC] — returns null if [dt] is null.
String? apiDateWithMidnightUTCOrNull(DateTime? dt) =>
    dt == null ? null : apiDateWithMidnightUTC(dt);

/// Nullable variant of [apiDateTime] — returns null if [dt] is null.
String? apiDateTimeOrNull(DateTime? dt) => dt == null ? null : apiDateTime(dt);
