import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/auth_controller.dart';
import '../../controllers/members_controller.dart';
import '../../controllers/roles_controller.dart';
import '../../models/settings_models.dart';
import 'role_display.dart';

enum _MemberAction { changeRole, remove }

/// One collection member: avatar, name, email and role. Actions live in an
/// overflow menu so the name keeps the row's width on a phone.
class MemberListTile extends ConsumerWidget {
  const MemberListTile({
    super.key,
    required this.member,
    this.canRemove = false,
    this.canChangeRole = false,
  });

  final GroupMember member;
  final bool canRemove;
  final bool canChangeRole;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(membersControllerProvider);
    final currentUserId = ref.watch(authControllerProvider).user?.id ?? '';
    final isSelf = member.id == currentUserId;
    final isRemoving = state.isRemoving && state.removingId == member.id;
    final actions = [
      if (canChangeRole && !isSelf) _MemberAction.changeRole,
      if (canRemove && !isSelf) _MemberAction.remove,
    ];
    final name = member.name.trim().isEmpty ? member.email : member.name;

    return ListTile(
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: colorScheme.primaryContainer,
        child: Text(
          _initials(member.name, member.email),
          style: theme.textTheme.labelLarge?.copyWith(
            color: colorScheme.onPrimaryContainer,
          ),
        ),
      ),
      title: Text(
        isSelf ? l10n.memberYou(name) : name,
        style: theme.textTheme.bodyLarge,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
      subtitle: Text(
        '${roleDisplayName(l10n, member.role)} · ${member.email}',
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
      ),
      trailing: isRemoving
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : actions.isEmpty
          ? null
          : PopupMenuButton<_MemberAction>(
              tooltip: l10n.settingsActionsFor(name),
              onSelected: (action) => switch (action) {
                _MemberAction.changeRole => _showRoleSheet(context, ref),
                _MemberAction.remove => _showRemoveSheet(context, ref),
              },
              itemBuilder: (_) => [
                for (final action in actions)
                  PopupMenuItem(
                    value: action,
                    child: switch (action) {
                      _MemberAction.changeRole => ListTile(
                        leading: const Icon(Icons.badge_outlined),
                        title: Text(l10n.memberChangeRole),
                        contentPadding: EdgeInsets.zero,
                      ),
                      _MemberAction.remove => ListTile(
                        leading: Icon(
                          Icons.person_remove_outlined,
                          color: colorScheme.error,
                        ),
                        title: Text(
                          l10n.memberRemoveConfirm,
                          style: TextStyle(color: colorScheme.error),
                        ),
                        contentPadding: EdgeInsets.zero,
                      ),
                    },
                  ),
              ],
            ),
    );
  }

  static String _initials(String name, String email) {
    final parts = name.trim().split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) {
      return email.isNotEmpty ? email[0].toUpperCase() : '?';
    }
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  Future<void> _showRoleSheet(BuildContext context, WidgetRef ref) async {
    final picked = await showModalBottomSheet<GroupRole>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _RolePickerSheet(member: member),
    );
    if (picked == null || picked.id == member.roleId) return;
    await ref
        .read(membersControllerProvider.notifier)
        .updateMemberRole(member.id, picked.id, roleName: picked.name);
  }

  void _showRemoveSheet(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.person_remove_outlined,
        title: l10n.memberRemoveTitle(
          member.name.trim().isEmpty ? member.email : member.name,
        ),
        description: l10n.memberRemoveBody,
        destructiveLabel: l10n.memberRemoveConfirm,
        keepLabel: l10n.cancel,
        onConfirm: () => ref
            .read(membersControllerProvider.notifier)
            .removeMember(member.id),
      ),
    );
  }
}

/// Lists the collection's roles (system and custom) to pick a new one.
class _RolePickerSheet extends ConsumerWidget {
  const _RolePickerSheet({required this.member});

  final GroupMember member;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final roles = ref.watch(rolesControllerProvider).roles;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            0,
            HoomiSpacing.md,
            HoomiSpacing.sm,
          ),
          child: Text(
            l10n.memberChangeRoleTitle(
              member.name.trim().isEmpty ? member.email : member.name,
            ),
            style: theme.textTheme.titleMedium,
          ),
        ),
        Flexible(
          child: roles.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(HoomiSpacing.lg),
              child: LoadingView(),
            ),
            error: (_, _) => ErrorView(
              message: l10n.rolesLoadError,
              onRetry: () => ref.read(rolesControllerProvider.notifier).load(),
            ),
            data: (roles) => RadioGroup<String>(
              groupValue: member.roleId,
              onChanged: (id) => Navigator.of(
                context,
              ).pop(roles.where((r) => r.id == id).firstOrNull),
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final role in roles)
                    RadioListTile<String>(
                      value: role.id,
                      title: Text(roleDisplayName(l10n, role.name)),
                      subtitle: role.description.isEmpty
                          ? null
                          : Text(
                              role.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
      ],
    );
  }
}
