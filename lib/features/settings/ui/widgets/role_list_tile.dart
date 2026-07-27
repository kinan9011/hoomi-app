import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/roles_controller.dart';
import '../../models/settings_models.dart';

class RoleListTile extends ConsumerWidget {
  const RoleListTile({
    super.key,
    required this.role,
    this.onEdit,
    this.canManage = true,
  });

  final GroupRole role;
  final VoidCallback? onEdit;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(rolesControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    final isDeleting = state.deletingId == role.id;

    return ListTile(
      leading: Icon(
        role.isSystem ? Icons.lock_outlined : Icons.shield_outlined,
        color: colorScheme.secondary,
      ),
      title: Text(role.name, style: theme.textTheme.bodyMedium),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            role.description,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Row(
            children: [
              if (role.isSystem)
                Chip(
                  label: Text(l10n.roleSystemLabel),
                  backgroundColor: colorScheme.secondaryContainer,
                  padding: EdgeInsets.zero,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  labelStyle: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSecondaryContainer,
                  ),
                ),
              const SizedBox(width: HoomiSpacing.xs),
              Text(
                l10n.roleMemberCount(role.userCount),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
      trailing: role.isSystem
          ? Icon(
              Icons.lock_outlined,
              color: colorScheme.onSurfaceVariant,
              size: 16,
            )
          : canManage
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onEdit != null)
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: onEdit,
                    tooltip: l10n.roleEditTooltip,
                  ),
                const SizedBox(width: HoomiSpacing.xs),
                isDeleting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : IconButton(
                        icon: Icon(
                          Icons.delete_outline,
                          color: colorScheme.error,
                        ),
                        onPressed: () => _confirmDelete(context, ref),
                        tooltip: l10n.roleDeleteTooltip,
                      ),
              ],
            )
          : null,
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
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
