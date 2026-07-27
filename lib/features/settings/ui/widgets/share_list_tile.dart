import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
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
            AppLocalizations.of(context)!.createdOn(
              DateFormat.yMMMd(
                AppLocalizations.of(context)!.localeName,
              ).format(share.createdAt),
            ),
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
          _buildRevokeButton(context, notifier, colorScheme, isDeleting),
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
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    if (expiresAt.isAfter(now)) {
      final diff = expiresAt.difference(now);
      final days = diff.inDays + (diff.inSeconds % 86400 > 0 ? 1 : 0);
      return Text(
        l10n.shareExpiresIn(days),
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      );
    }
    return Text(
      l10n.shareExpired,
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
      tooltip: AppLocalizations.of(context)!.copyLinkTooltip,
    );
  }

  Future<void> _copyLink(BuildContext context, WidgetRef ref) async {
    final baseUrl = ref.read(dioProvider).options.baseUrl;
    final link = '$baseUrl/share/${share.shareToken}';
    await Clipboard.setData(ClipboardData(text: link));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.shareLinkCopied)),
      );
    }
  }

  Widget _buildRevokeButton(
    BuildContext context,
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
      onPressed: () => _confirmRevoke(context, notifier),
      tooltip: AppLocalizations.of(context)!.shareRevokeTooltip,
    );
  }

  Future<void> _confirmRevoke(
    BuildContext context,
    SharesController notifier,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.link_off,
        title: l10n.shareRevokeTitle,
        description: l10n.shareRevokeBody,
        destructiveLabel: l10n.shareRevokeAction,
        keepLabel: l10n.cancel,
        onConfirm: () => notifier.revokeShare(share.id),
      ),
    );
  }
}
