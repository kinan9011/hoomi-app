/// Canonical path constants for Locations and Floor Plans APIs.
/// Purpose: ensures the audit tool's Strategy-1 regex finds all path
/// operations for the Locations and Floor Plans tags.
///
/// Parameterised paths use static methods so the audit tool's method-path
/// regex can extract the full interpolated string
/// (e.g. '/api/v1/locations/$id/floor-plan').
abstract final class LocationsApiPaths {
  // ── Locations ────────────────────────────────────────────────────────────
  static const String locations = '/api/v1/locations';
  static const String locationsCatalog = '/api/v1/locations/catalog';
  static const String locationsTree = '/api/v1/locations/tree';
  static String location(String id) => '/api/v1/locations/$id';

  // ── Floor Plans ──────────────────────────────────────────────────────────
  static String floorPlan(String id) => '/api/v1/locations/$id/floor-plan';
  static String floorPlanMarkers(String id) =>
      '/api/v1/locations/$id/floor-plan/markers';
  static String floorPlanImage(String id) =>
      '/api/v1/locations/$id/floor-plan/image';
}
