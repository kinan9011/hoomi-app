import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/shares_controller.dart';
import '../../models/settings_models.dart';
import 'link_sheet.dart';
import 'settings_row_icon.dart';

/// One public share link. Tapping the row copies the link.
class ShareListTile extends ConsumerWidget {
  const ShareListTile({super.key, required this.share, this.canDelete = false});

  final GroupShare share;
  final bool canDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDeleting =
        ref.watch(sharesControllerProvider).deletingId == share.id;
    final dateFormat = DateFormat.yMMMd(l10n.localeName);
    final expiresAt = share.expiresAt?.toLocal();
    final expired = expiresAt != null && expiresAt.isBefore(DateTime.now());
    final link = serverLink(ref, 'shared/${share.shareToken}');

    return HRow(
      leading: SettingsRowIcon(
        expired ? Icons.link_off_rounded : Icons.link_rounded,
        danger: expired,
      ),
      title: Text(
        share.scope == 'all' ? l10n.shareScopeAll : l10n.shareScopeFiltered,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.createdOn(dateFormat.format(share.createdAt.toLocal()))),
          if (expired) ...[
            const SizedBox(height: 4),
            HPill(label: l10n.shareExpired, tone: HTone.danger),
          ] else
            Text(
              expiresAt == null
                  ? l10n.shareNoExpiry
                  : l10n.shareExpiresOn(dateFormat.format(expiresAt)),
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
          : HIconButton(
              icon: Icons.delete_outline_rounded,
              label: l10n.shareRevokeTooltip,
              onPressed: () => _confirmRevoke(context, ref),
            ),
    );
  }

  Future<void> _confirmRevoke(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    await ConfirmDeleteSheet.show(
      context,
      icon: Icons.link_off_rounded,
      title: l10n.shareRevokeTitle,
      description: l10n.shareRevokeBody,
      destructiveLabel: l10n.shareRevokeAction,
      keepLabel: l10n.cancel,
      onConfirm: () =>
          ref.read(sharesControllerProvider.notifier).revokeShare(share.id),
    );
  }
}
