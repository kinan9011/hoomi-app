import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/invites_controller.dart';
import '../../models/settings_models.dart';

/// One pending invitation. The backend never lists the token again, so the
/// row shows validity and remaining uses; the link itself is offered once,
/// right after creation.
class InvitationListTile extends ConsumerWidget {
  const InvitationListTile({
    super.key,
    required this.invitation,
    this.canDelete = false,
  });

  final GroupInvitation invitation;
  final bool canDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final isDeleting =
        ref.watch(invitesControllerProvider).deletingId == invitation.id;
    final expiresAt = invitation.expiresAt?.toLocal();
    final expired = expiresAt != null && expiresAt.isBefore(DateTime.now());
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return ListTile(
      leading: Icon(
        expired ? Icons.link_off : Icons.link,
        color: expired ? colorScheme.error : colorScheme.secondary,
      ),
      title: Text(l10n.invitationLinkLabel),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (expiresAt != null)
            Text(
              expired
                  ? l10n.inviteExpired
                  : l10n.shareExpiresOn(
                      DateFormat.yMMMd(
                        l10n.localeName,
                      ).add_jm().format(expiresAt),
                    ),
              style: expired
                  ? theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.error,
                    )
                  : muted,
            ),
          Text(l10n.inviteUsesLeft(invitation.uses), style: muted),
        ],
      ),
      trailing: !canDelete
          ? null
          : isDeleting
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : IconButton(
              icon: Icon(Icons.delete_outline, color: colorScheme.error),
              onPressed: () => _confirmDelete(context, ref),
              tooltip: l10n.deleteInvitationTooltip,
            ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.mail_lock_outlined,
        title: l10n.deleteInvitationTitle,
        description: l10n.deleteInvitationBody,
        destructiveLabel: l10n.deleteInvitationAction,
        keepLabel: l10n.cancel,
        onConfirm: () => ref
            .read(invitesControllerProvider.notifier)
            .deleteInvitation(invitation.id),
      ),
    );
  }
}
