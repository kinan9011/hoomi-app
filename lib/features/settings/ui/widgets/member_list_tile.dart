import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../auth/auth_controller.dart';
import '../../controllers/members_controller.dart';
import '../../models/settings_models.dart';

class MemberListTile extends ConsumerWidget {
  const MemberListTile({
    super.key,
    required this.member,
    this.canManage = true,
  });

  final GroupMember member;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(membersControllerProvider);
    final notifier = ref.read(membersControllerProvider.notifier);
    final currentUserId = ref.read(authControllerProvider).user?.id ?? '';
    final isSelf = member.id == currentUserId;
    final isRemoving = state.isRemoving && state.removingId == member.id;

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
        member.name,
        style: theme.textTheme.bodyMedium,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
      subtitle: Text(
        member.email,
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildRoleChip(context, notifier, colorScheme, theme, isSelf),
          if (canManage) ...[
            const SizedBox(width: HoomiSpacing.xs),
            _buildRemoveButton(
              context,
              notifier,
              colorScheme,
              isSelf,
              isRemoving,
            ),
          ],
        ],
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

  Widget _buildRoleChip(
    BuildContext context,
    MembersController notifier,
    ColorScheme colorScheme,
    ThemeData theme,
    bool isSelf,
  ) {
    final chip = Chip(
      label: Text(_capitalize(member.role ?? 'Member')),
      backgroundColor: colorScheme.secondaryContainer,
      labelStyle: theme.textTheme.bodySmall?.copyWith(
        fontWeight: FontWeight.w500,
        color: colorScheme.onSecondaryContainer,
      ),
      padding: EdgeInsets.zero,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );

    if (isSelf || !canManage) return chip;

    return PopupMenuButton<String>(
      onSelected: (role) => notifier.updateMemberRole(member.id, role),
      itemBuilder: (_) => ['owner', 'editor', 'viewer']
          .map(
            (role) => PopupMenuItem<String>(
              value: role,
              child: Text(_capitalize(role)),
            ),
          )
          .toList(),
      child: chip,
    );
  }

  Widget _buildRemoveButton(
    BuildContext context,
    MembersController notifier,
    ColorScheme colorScheme,
    bool isSelf,
    bool isRemoving,
  ) {
    if (isSelf) return const SizedBox.shrink();
    if (isRemoving) {
      return const SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    return IconButton(
      icon: Icon(Icons.person_remove_outlined, color: colorScheme.error),
      onPressed: () => _showRemoveDialog(context, notifier, colorScheme),
      tooltip: 'Remove Member',
    );
  }

  void _showRemoveDialog(
    BuildContext context,
    MembersController notifier,
    ColorScheme colorScheme,
  ) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Remove ${member.name}?'),
        content: const Text('This member will lose access to the collection.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Discard'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              notifier.removeMember(member.id);
            },
            style: TextButton.styleFrom(foregroundColor: colorScheme.error),
            child: const Text('Remove Member'),
          ),
        ],
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}
