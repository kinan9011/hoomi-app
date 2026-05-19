import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../controllers/invites_controller.dart';
import '../../models/settings_models.dart';

class InvitationListTile extends ConsumerWidget {
  const InvitationListTile({super.key, required this.invitation});

  final GroupInvitation invitation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(invitesControllerProvider);
    final notifier = ref.read(invitesControllerProvider.notifier);
    final isDeleting = state.deletingId == invitation.id;

    final hasToken = invitation.token.isNotEmpty;
    final tokenPreview = hasToken
        ? '${invitation.token.substring(0, invitation.token.length > 8 ? 8 : invitation.token.length)}...'
        : 'Invitation link';

    return ListTile(
      leading: Icon(Icons.link, color: colorScheme.secondary),
      title: Text(tokenPreview, style: theme.textTheme.bodyMedium),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasToken)
            Text(
              'Created ${DateFormat('MMM d, yyyy').format(invitation.createdAt)}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          if (invitation.expiresAt != null)
            _buildExpiryText(theme, colorScheme, invitation.expiresAt!),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildCopyButton(context, ref, colorScheme),
          const SizedBox(width: HoomiSpacing.xs),
          _buildDeleteButton(notifier, colorScheme, isDeleting),
        ],
      ),
    );
  }

  Widget _buildExpiryText(
    ThemeData theme,
    ColorScheme colorScheme,
    DateTime expiresAt,
  ) {
    final now = DateTime.now();
    if (expiresAt.isAfter(now)) {
      final diff = expiresAt.difference(now);
      final days = diff.inDays + (diff.inSeconds % 86400 > 0 ? 1 : 0);
      return Text(
        'Expires in $days days',
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      );
    }
    return Text(
      'Expired',
      style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.error),
    );
  }

  Widget _buildCopyButton(
    BuildContext context,
    WidgetRef ref,
    ColorScheme colorScheme,
  ) {
    return IconButton(
      icon: Icon(Icons.copy_outlined, color: colorScheme.secondary),
      onPressed: () => _copyLink(context, ref),
      tooltip: 'Copy link',
    );
  }

  Future<void> _copyLink(BuildContext context, WidgetRef ref) async {
    if (invitation.token.isEmpty) return;
    final baseUrl = ref.read(dioProvider).options.baseUrl;
    final link = '$baseUrl/invite/${invitation.token}';
    await Clipboard.setData(ClipboardData(text: link));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invitation link copied.')),
      );
    }
  }

  Widget _buildDeleteButton(
    InvitesController notifier,
    ColorScheme colorScheme,
    bool isDeleting,
  ) {
    if (isDeleting) {
      return const SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    return IconButton(
      icon: Icon(Icons.delete_outline, color: colorScheme.error),
      onPressed: () => notifier.deleteInvitation(invitation.id),
      tooltip: 'Delete Invitation',
    );
  }
}
