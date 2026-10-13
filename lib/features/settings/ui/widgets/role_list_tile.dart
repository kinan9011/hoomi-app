import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/roles_controller.dart';
import '../../models/settings_models.dart';
import 'role_display.dart';

/// One collection role. A system role keeps its name and can't be deleted,
/// but its permissions are editable — except Owner, which is fully locked.
/// A custom role can be deleted once nobody holds it.
class RoleListTile extends ConsumerWidget {
  const RoleListTile({
    super.key,
    required this.role,
    this.onEdit,
    this.canDelete = false,
  });

  final GroupRole role;
  final VoidCallback? onEdit;
  final bool canDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final isDeleting = ref.watch(rolesControllerProvider).deletingId == role.id;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );
    final meta = [
      if (role.isSystem) l10n.roleSystemLabel,
      l10n.roleMemberCount(role.userCount),
    ].join(' · ');

    return ListTile(
      leading: Icon(
        role.isSystem ? Icons.lock_outlined : Icons.shield_outlined,
        color: colorScheme.secondary,
      ),
      title: Text(
        roleDisplayName(l10n, role.name),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (role.description.isNotEmpty)
            Text(
              role.description,
              style: muted,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          Text(meta, style: muted),
        ],
      ),
      onTap: role.isSystem && role.name == 'Owner' ? null : onEdit,
      trailing: role.isSystem || !canDelete
          ? null
          : isDeleting
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : IconButton(
              icon: Icon(Icons.delete_outline, color: colorScheme.error),
              onPressed: () => _confirmDelete(context, ref),
              tooltip: l10n.roleDeleteTooltip,
            ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    if (role.userCount > 0) {
      // The backend refuses (409) while members still hold the role.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.roleDeleteInUse(role.userCount))),
      );
      return;
    }
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.roleDeleteTitle,
        description: l10n.roleDeleteBody(role.name),
        destructiveLabel: l10n.roleDeleteAction,
        keepLabel: l10n.cancel,
        onConfirm: () =>
            ref.read(rolesControllerProvider.notifier).deleteRole(role.id),
      ),
    );
  }
}
