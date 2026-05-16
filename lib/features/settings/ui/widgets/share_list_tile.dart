import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../controllers/shares_controller.dart';
import '../../models/settings_models.dart';

class ShareListTile extends ConsumerWidget {
  const ShareListTile({super.key, required this.share});

  final GroupShare share;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(sharesControllerProvider);
    final notifier = ref.read(sharesControllerProvider.notifier);
    final isDeleting = state.deletingId == share.id;

    final tokenPreview = '${share.shareToken.substring(0, 8)}...';

    return ListTile(
      leading: Icon(Icons.link_outlined, color: colorScheme.secondary),
      title: Text(tokenPreview, style: theme.textTheme.bodyMedium),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Created ${DateFormat('MMM d, yyyy').format(share.createdAt)}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          if (share.expiresAt != null)
            _buildExpiryText(context, theme, colorScheme, share.expiresAt!),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildCopyButton(context, ref, colorScheme),
          const SizedBox(width: HoomiSpacing.xs),
          _buildRevokeButton(notifier, colorScheme, isDeleting),
        ],
      ),
    );
  }

  Widget _buildExpiryText(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    DateTime expiresAt,
  ) {
    final now = DateTime.now();
    if (expiresAt.isAfter(now)) {
      final diff = expiresAt.difference(now);
      final days = diff.inDays + (diff.inSeconds % 86400 > 0 ? 1 : 0);
      // TODO: l10n.shareExpiresIn(days)
      return Text(
        'Expires in $days day${days == 1 ? '' : 's'}',
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      );
    }
    // TODO: l10n.shareExpired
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
    final baseUrl = ref.read(dioProvider).options.baseUrl;
    final link = '$baseUrl/share/${share.shareToken}';
    await Clipboard.setData(ClipboardData(text: link));
    if (context.mounted) {
      // TODO: l10n.shareLinkCopied
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Link copied to clipboard')),
      );
    }
  }

  Widget _buildRevokeButton(
    SharesController notifier,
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
      onPressed: () => notifier.revokeShare(share.id),
      tooltip: 'Revoke share',
    );
  }
}
