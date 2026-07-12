/// Canonical path constants for admin collection member + role management.
///
/// Builds on top of the prefix-only constants in `group_api_paths.dart` and
/// provides parameterised builders so the audit tool's Strategy-1 regex can
/// extract the full interpolated path.
abstract final class AdminCollectionsApiPaths {
  /// GET /api/v1/admin/collections/{id}/members
  static String members(String collectionId) =>
      '/api/v1/admin/collections/$collectionId/members';

  /// DELETE /api/v1/admin/collections/{id}/members/{userId}
  static String member(String collectionId, String userId) =>
      '/api/v1/admin/collections/$collectionId/members/$userId';

  /// PUT /api/v1/admin/collections/{id}/members/{userId}/role
  static String memberRole(String collectionId, String userId) =>
      '/api/v1/admin/collections/$collectionId/members/$userId/role';

  /// GET /api/v1/admin/collections/{id}/roles
  static String roles(String collectionId) =>
      '/api/v1/admin/collections/$collectionId/roles';
}
