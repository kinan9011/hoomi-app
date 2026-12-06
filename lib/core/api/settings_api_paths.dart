/// Centralised path constants for user-account settings endpoints.
///
/// v7.5 Phase 123: replaces inline '/api/v1/...' string literals in
/// [SettingsRepository]. Settings covers user self-management, group
/// administration, API keys, backups, notifiers, shares, trash, and
/// subscription.
library;

// Re-export the currencies path so SettingsRepository has a single import.
export 'currencies_api_paths.dart' show CurrenciesApiPaths;

class SettingsApiPaths {
  SettingsApiPaths._();

  // ── User self ─────────────────────────────────────────────────────────
  static const String usersSelf = '/api/v1/users/self';
  static const String usersChangePassword =
      '/api/v1/users/self/change-password';
  static const String usersSelfPayments = '/api/v1/users/self/payments';
  static const String usersSelfSubscription = '/api/v1/users/self/subscription';
  static const String usersSelfUsage = '/api/v1/users/self/usage';

  // ── API keys ──────────────────────────────────────────────────────────
  static const String apiKeys = '/api/v1/api-keys';
  static String apiKey(String id) => '/api/v1/api-keys/$id';

  // ── Backups ───────────────────────────────────────────────────────────
  static const String backupsExport = '/api/v1/backups/export';
  static const String backupsImport = '/api/v1/backups/import';

  // ── Groups ────────────────────────────────────────────────────────────
  static const String groups = '/api/v1/groups';
  static const String groupsAll = '/api/v1/groups/all';
  static const String groupsInvitations = '/api/v1/groups/invitations';
  static String groupsInvitation(String id) => '/api/v1/groups/invitations/$id';
  static const String groupsMembers = '/api/v1/groups/members';
  static const String groupsMembersRoles = '/api/v1/groups/members/roles';
  static String groupsMember(String id) => '/api/v1/groups/members/$id';
  static String groupsMemberRole(String id) =>
      '/api/v1/groups/members/$id/role';
  static const String groupsStorage = '/api/v1/groups/storage';

  // ── Notifiers ─────────────────────────────────────────────────────────
  static const String notifiers = '/api/v1/notifiers';
  static String notifier(String id) => '/api/v1/notifiers/$id';
  static const String notifierTest = '/api/v1/notifiers/test';

  // ── Permissions / Roles ───────────────────────────────────────────────
  static const String permissions = '/api/v1/permissions';
  static const String roles = '/api/v1/roles';
  static String role(String id) => '/api/v1/roles/$id';

  // ── Shares ────────────────────────────────────────────────────────────
  static const String shares = '/api/v1/shares';
  static String share(String id) => '/api/v1/shares/$id';

  // ── Subscription ──────────────────────────────────────────────────────
  static const String subscriptionCancel = '/api/v1/subscription/cancel';

  // ── Trash ─────────────────────────────────────────────────────────────
  static const String trash = '/api/v1/trash/items';
  static String trashRestore(String id) => '/api/v1/trash/items/$id/restore';
  static String trashPermanent(String id) =>
      '/api/v1/trash/items/$id/permanent';
}
