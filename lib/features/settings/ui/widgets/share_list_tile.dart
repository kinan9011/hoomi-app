import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/shares_controller.dart';
import '../../models/settings_models.dart';
import 'link_sheet.dart';

/// One public share link. Tapping the row copies the link.
class ShareListTile extends ConsumerWidget {
  const ShareListTile({super.key, required this.share, this.canDelete = false});

  final GroupShare share;
  final bool canDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final isDeleting =
        ref.watch(sharesControllerProvider).deletingId == share.id;
    final dateFormat = DateFormat.yMMMd(l10n.localeName);
    final expiresAt = share.expiresAt?.toLocal();
    final expired = expiresAt != null && expiresAt.isBefore(DateTime.now());
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );
    final link = serverLink(ref, 'shared/${share.shareToken}');

    return ListTile(
      leading: Icon(
        expired ? Icons.link_off : Icons.link_outlined,
        color: expired ? colorScheme.error : colorScheme.secondary,
      ),
      title: Text(
        share.scope == 'all' ? l10n.shareScopeAll : l10n.shareScopeFiltered,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.createdOn(dateFormat.format(share.createdAt.toLocal())),
            style: muted,
          ),
          Text(
            expiresAt == null
                ? l10n.shareNoExpiry
                : expired
                ? l10n.shareExpired
                : l10n.shareExpiresOn(dateFormat.format(expiresAt)),
            style: expired
                ? theme.textTheme.bodySmall?.copyWith(color: colorScheme.error)
                : muted,
          ),
        ],
      ),
      onTap: expired
          ? null
          : () => copyLink(context, link, l10n.shareLinkCopied),
      trailing: !canDelete
          ? null
          : isDeleting
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : IconButton(
              icon: Icon(Icons.delete_outline, color: colorScheme.error),
              onPressed: () => _confirmRevoke(context, ref),
              tooltip: l10n.shareRevokeTooltip,
            ),
    );
  }

  Future<void> _confirmRevoke(BuildContext context, WidgetRef ref) async {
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
        onConfirm: () =>
            ref.read(sharesControllerProvider.notifier).revokeShare(share.id),
      ),
    );
  }
}
