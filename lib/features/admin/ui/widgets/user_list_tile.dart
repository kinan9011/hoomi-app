import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/users_controller.dart';
import '../../models/admin_models.dart';

class UserListTile extends ConsumerWidget {
  const UserListTile({super.key, required this.user});

  final AdminUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(usersControllerProvider);
    final isActioning = state.actionUserId == user.id;

    return ListTile(
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: colorScheme.primaryContainer,
        child: Text(
          _initials(user.name, user.email),
          style: TextStyle(color: colorScheme.onPrimaryContainer),
        ),
      ),
      title: Text(
        user.name,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        style: theme.textTheme.bodyLarge,
      ),
      subtitle: Text(
        user.email,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: isActioning
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) => _onAction(
                context,
                ref,
                l10n,
                hoomiColors,
                colorScheme,
                value,
              ),
              itemBuilder: (_) => _buildItems(l10n, hoomiColors, colorScheme),
            ),
    );
  }

  String _initials(String name, String email) {
    final parts = name.trim().split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) {
      return email.isNotEmpty ? email[0].toUpperCase() : '?';
    }
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  List<PopupMenuEntry<String>> _buildItems(
    AppLocalizations l10n,
    HoomiColors? hoomiColors,
    ColorScheme colorScheme,
  ) {
    final dangerColor = hoomiColors?.danger ?? colorScheme.error;
    final successColor = hoomiColors?.success ?? Colors.green.shade800;

    return [
      if (!user.isBlocked)
        PopupMenuItem<String>(
          value: 'block',
          child: Row(
            children: [
              Icon(Icons.block, color: dangerColor),
              const SizedBox(width: 8),
              Text(l10n.adminBlock, style: TextStyle(color: dangerColor)),
            ],
          ),
        ),
      if (user.isBlocked)
        PopupMenuItem<String>(
          value: 'unblock',
          child: Row(
            children: [
              Icon(Icons.lock_open, color: successColor),
              const SizedBox(width: 8),
              Text(l10n.adminUnblock, style: TextStyle(color: successColor)),
            ],
          ),
        ),
      PopupMenuItem<String>(
        value: 'assign_role',
        child: Row(
          children: [
            const Icon(Icons.badge_outlined),
            const SizedBox(width: 8),
            Text(l10n.adminAssignRoleTitle),
          ],
        ),
      ),
      PopupMenuItem<String>(
        value: 'delete',
        child: Row(
          children: [
            Icon(Icons.delete_outline, color: dangerColor),
            const SizedBox(width: 8),
            Text(l10n.adminDelete, style: TextStyle(color: dangerColor)),
          ],
        ),
      ),
    ];
  }

  Future<void> _onAction(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors? hoomiColors,
    ColorScheme colorScheme,
    String value,
  ) async {
    final notifier = ref.read(usersControllerProvider.notifier);
    switch (value) {
      case 'block':
        final confirmed = await _showConfirmDialog(
          context,
          l10n,
          hoomiColors,
          colorScheme,
          title: l10n.adminBlockUserTitle,
          body: l10n.adminBlockUserBody,
          confirmLabel: l10n.adminBlock,
        );
        if (confirmed == true) {
          await notifier.blockUser(user.id);
        }
      case 'unblock':
        await notifier.unblockUser(user.id);
      case 'assign_role':
        if (context.mounted) {
          await _showRoleDialog(context, ref, l10n);
        }
      case 'delete':
        final confirmed = await _showConfirmDialog(
          context,
          l10n,
          hoomiColors,
          colorScheme,
          title: l10n.adminDeleteUserTitle,
          body: l10n.adminDeleteUserBody,
          confirmLabel: l10n.adminDelete,
        );
        if (confirmed == true) {
          await notifier.deleteUser(user.id);
        }
    }
  }

  Future<bool?> _showConfirmDialog(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors? hoomiColors,
    ColorScheme colorScheme, {
    required String title,
    required String body,
    required String confirmLabel,
  }) {
    final dangerColor = hoomiColors?.danger ?? colorScheme.error;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: dangerColor),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }

  Future<void> _showRoleDialog(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    String selectedRole = user.role;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setStateLocal) => AlertDialog(
          title: Text(l10n.adminAssignRoleTitle),
          content: DropdownButtonFormField<String>(
            initialValue: selectedRole,
            items: ['owner', 'editor', 'viewer']
                .map(
                  (role) => DropdownMenuItem<String>(
                    value: role,
                    child: Text(_capitalize(role)),
                  ),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) setStateLocal(() => selectedRole = v);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(ctx);
                ref
                    .read(usersControllerProvider.notifier)
                    .assignRole(user.id, selectedRole);
              },
              child: Text(l10n.adminAssign),
            ),
          ],
        ),
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}
