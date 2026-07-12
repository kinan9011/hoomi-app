/// Centralised path constants for admin endpoints.
///
/// v7.5 Phase 123: replaces inline '/api/v1/admin/...' string literals
/// scattered across [AdminRepository]. Importing this file gives a single
/// source of truth so path drift is caught at code-review time.
library;

class AdminApiPaths {
  AdminApiPaths._();

  // ── Users ─────────────────────────────────────────────────────────────
  static const String users = '/api/v1/admin/users';
  static String user(String userId) => '/api/v1/admin/users/$userId';
  static String userBlock(String userId) =>
      '/api/v1/admin/users/$userId/block';
  static String userUnblock(String userId) =>
      '/api/v1/admin/users/$userId/unblock';
  static String userRole(String userId) => '/api/v1/admin/users/$userId/role';

  // ── Unblock requests ──────────────────────────────────────────────────
  static const String unblockRequests = '/api/v1/admin/unblock-requests';
  static String unblockApprove(String requestId) =>
      '/api/v1/admin/unblock-requests/$requestId/approve';
  static String unblockDeny(String requestId) =>
      '/api/v1/admin/unblock-requests/$requestId/deny';

  // ── Subscription tiers ───────────────────────────────────────────────
  static const String subscriptionTiers = '/api/v1/admin/subscription/tiers';
  static String subscriptionTier(String id) =>
      '/api/v1/admin/subscription/tiers/$id';
  static const String subscriptionUsers = '/api/v1/admin/subscription/users';
  static String subscriptionUser(String userId) =>
      '/api/v1/admin/subscription/users/$userId';
  static const String subscriptionBulkAssign =
      '/api/v1/admin/subscription/users/bulk';

  // ── Collections ───────────────────────────────────────────────────────
  static const String collections = '/api/v1/admin/collections';
  static String collection(String collectionId) =>
      '/api/v1/admin/collections/$collectionId';

  // ── Modules ───────────────────────────────────────────────────────────
  static const String modules = '/api/v1/admin/modules';
  static String module(String id) => '/api/v1/admin/modules/$id';

  // ── Settings, MCP, landing ────────────────────────────────────────────
  static const String settings = '/api/v1/admin/settings';
  static const String mcpConfig = '/api/v1/admin/mcp/config';
  static const String landingPage = '/api/v1/admin/landing-page';

  // ── Auth providers (OIDC) ─────────────────────────────────────────────
  static const String authProviders = '/api/v1/admin/auth/providers';
  static String authProvider(String id) => '/api/v1/admin/auth/providers/$id';

  // ── Branding (cross-tag; lives under /admin/branding via admin endpoint) ─
  // NOTE: confirmed via grep — admin_repository.dart has 5 remaining inline
  // branding paths. They use /api/v1/branding (not /admin/branding).
  static const String branding = '/api/v1/branding';
  static const String brandingHelpLinks = '/api/v1/branding/help-links';
  static const String brandingLogo = '/api/v1/branding/logo';
  static const String brandingSupportLinks = '/api/v1/branding/support-links';
}