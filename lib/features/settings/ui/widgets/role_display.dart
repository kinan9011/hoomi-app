import '../../../../l10n/app_localizations.dart';

/// Localized name for a collection role. The backend seeds four system
/// roles with English names; custom roles are shown as typed.
String roleDisplayName(AppLocalizations l10n, String? name) => switch (name) {
  'Owner' => l10n.roleSystemOwner,
  'Admin' => l10n.roleSystemAdmin,
  'Member' => l10n.roleSystemMember,
  'Guest' => l10n.roleSystemGuest,
  null || '' => l10n.memberRoleUnknown,
  _ => name,
};

/// Localized name for a permission category from GET /api/v1/permissions.
String permissionCategoryName(AppLocalizations l10n, String name) =>
    switch (name.toLowerCase()) {
      'items' => l10n.permCategoryItems,
      'locations' => l10n.permCategoryLocations,
      'tags' => l10n.permCategoryTags,
      'labels' => l10n.permCategoryLabels,
      'financial' => l10n.permCategoryFinancial,
      'attachments' => l10n.permCategoryAttachments,
      'maintenance' => l10n.permCategoryMaintenance,
      'lending' => l10n.permCategoryLending,
      'shares' => l10n.permCategoryShares,
      'backups' => l10n.permCategoryBackups,
      'users' => l10n.permCategoryUsers,
      'roles' => l10n.permCategoryRoles,
      'settings' => l10n.permCategorySettings,
      'api keys' || 'api_keys' => l10n.permCategoryApiKeys,
      'reports' => l10n.permCategoryReports,
      'notifications' => l10n.permCategoryNotifications,
      _ => name,
    };

/// Localized action of a `resource:action` permission string.
String permissionActionName(AppLocalizations l10n, String permission) {
  final action = permission.split(':').last;
  return switch (action) {
    'view' => l10n.permActionView,
    'create' => l10n.permActionCreate,
    'edit' => l10n.permActionEdit,
    'delete' => l10n.permActionDelete,
    'invite' => l10n.permActionInvite,
    'remove' => l10n.permActionRemove,
    'restore' => l10n.permActionRestore,
    'manage' => l10n.permActionManage,
    _ => permission,
  };
}
