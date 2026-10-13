import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/users_controller.dart';
import '../../models/admin_models.dart';
import 'admin_feedback.dart';

enum _UserAction { block, unblock, delete }

class UserListTile extends ConsumerWidget {
  const UserListTile({super.key, required this.user});

  final AdminUser user;

  String get _displayName => user.name.trim().isEmpty ? user.email : user.name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;
    final isActioning = ref.watch(
      usersControllerProvider.select((state) => state.actionUserId == user.id),
    );
    final isSelf = ref.watch(adminCurrentUserIdProvider) == user.id;
    final dangerColor = hoomiColors?.danger ?? colorScheme.error;
    final successColor = hoomiColors?.success ?? colorScheme.primary;

    final memberships = user.memberships.isEmpty
        ? l10n.adminUserNoCollections
        : user.memberships
              .map(
                (m) => l10n.adminUserMembership(
                  m.groupName,
                  _roleLabel(m.roleName, l10n),
                ),
              )
              .join(', ');

    final pills = <Widget>[
      if (isSelf) HoomiStatusPill(label: l10n.adminUserBadgeYou),
      if (user.isBlocked)
        HoomiStatusPill(
          icon: Icons.block,
          label: l10n.adminUsersFilterBlocked,
          color: dangerColor,
        ),
      if (user.isSuperuser)
        HoomiStatusPill(
          icon: Icons.admin_panel_settings_outlined,
          label: l10n.adminUserBadgeSuperuser,
          color: colorScheme.primary,
        ),
      if (user.has2fa)
        HoomiStatusPill(
          icon: Icons.verified_user_outlined,
          label: l10n.adminUserBadge2fa,
          color: successColor,
        ),
    ];

    return ListTile(
      contentPadding: const EdgeInsetsDirectional.only(start: 0, end: 0),
      leading: ExcludeSemantics(
        child: CircleAvatar(
          radius: 20,
          backgroundColor: user.isBlocked
              ? colorScheme.errorContainer
              : colorScheme.primaryContainer,
          foregroundColor: user.isBlocked
              ? colorScheme.onErrorContainer
              : colorScheme.onPrimaryContainer,
          child: Text(_initials(user.name, user.email)),
        ),
      ),
      title: Text(
        _displayName,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        style: theme.textTheme.bodyLarge,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (user.name.trim().isNotEmpty)
            Text(
              user.email,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          Text(
            memberships,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          if (pills.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: pills,
            ),
          ],
        ],
      ),
      isThreeLine: true,
      trailing: isActioning
          ? const SizedBox.square(
              dimension: 48,
              child: Center(
                child: SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          // The backend refuses to block or delete the signed-in admin.
          : isSelf
          ? null
          : PopupMenuButton<_UserAction>(
              tooltip: l10n.moreOptions,
              icon: const Icon(Icons.more_vert),
              onSelected: (action) => _onAction(context, ref, l10n, action),
              itemBuilder: (_) => [
                if (!user.isBlocked)
                  _menuItem(
                    _UserAction.block,
                    Icons.block,
                    l10n.adminBlock,
                    dangerColor,
                  ),
                if (user.isBlocked)
                  _menuItem(
                    _UserAction.unblock,
                    Icons.lock_open,
                    l10n.adminUnblock,
                    successColor,
                  ),
                _menuItem(
                  _UserAction.delete,
                  Icons.delete_outline,
                  l10n.adminDelete,
                  dangerColor,
                ),
              ],
            ),
    );
  }

  PopupMenuItem<_UserAction> _menuItem(
    _UserAction value,
    IconData icon,
    String label,
    Color color,
  ) {
    return PopupMenuItem<_UserAction>(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: HoomiSpacing.sm),
          Flexible(
            child: Text(label, style: TextStyle(color: color)),
          ),
        ],
      ),
    );
  }

  Future<void> _onAction(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    _UserAction action,
  ) async {
    final notifier = ref.read(usersControllerProvider.notifier);
    final name = _displayName;
    final (title, body, confirm, success) = switch (action) {
      _UserAction.block => (
        l10n.adminBlockUserNamedTitle(name),
        l10n.adminBlockUserNamedBody,
        l10n.adminBlock,
        l10n.adminUserBlocked,
      ),
      _UserAction.unblock => (
        l10n.adminUnblockUserNamedTitle(name),
        l10n.adminUnblockUserNamedBody,
        l10n.adminUnblock,
        l10n.adminUserUnblocked,
      ),
      _UserAction.delete => (
        l10n.adminDeleteUserNamedTitle(name),
        l10n.adminDeleteUserNamedBody,
        l10n.adminDelete,
        l10n.adminUserDeleted,
      ),
    };
    final confirmed = await confirmAdminAction(
      context,
      title: title,
      body: body,
      confirmLabel: confirm,
      destructive: action != _UserAction.unblock,
    );
    if (!confirmed) return;
    final ok = await switch (action) {
      _UserAction.block => notifier.blockUser(user.id),
      _UserAction.unblock => notifier.unblockUser(user.id),
      _UserAction.delete => notifier.deleteUser(user.id),
    };
    if (!context.mounted) return;
    showAdminSnackBar(context, ok ? success : l10n.adminUserActionError);
  }

  static String _initials(String name, String email) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) {
      return email.isNotEmpty ? email[0].toUpperCase() : '?';
    }
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  /// Built-in role names get a translated label; custom roles show as named.
  static String _roleLabel(String role, AppLocalizations l10n) =>
      switch (role.toLowerCase()) {
        'owner' => l10n.adminRoleOwner,
        'editor' => l10n.adminRoleEditor,
        'viewer' => l10n.adminRoleViewer,
        _ => role,
      };
}
