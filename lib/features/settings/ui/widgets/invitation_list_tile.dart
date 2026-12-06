import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/invites_controller.dart';
import '../../models/settings_models.dart';
import 'settings_row_icon.dart';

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
    final l10n = AppLocalizations.of(context)!;
    final isDeleting =
        ref.watch(invitesControllerProvider).deletingId == invitation.id;
    final expiresAt = invitation.expiresAt?.toLocal();
    final expired = expiresAt != null && expiresAt.isBefore(DateTime.now());

    return HRow(
      leading: SettingsRowIcon(
        expired ? Icons.link_off_rounded : Icons.link_rounded,
        danger: expired,
      ),
      title: Text(l10n.invitationLinkLabel),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (expired) ...[
            HPill(label: l10n.inviteExpired, tone: HTone.danger),
            const SizedBox(height: 4),
          ] else if (expiresAt != null)
            Text(
              l10n.shareExpiresOn(
                DateFormat.yMMMd(l10n.localeName).add_jm().format(expiresAt),
              ),
            ),
          Text(l10n.inviteUsesLeft(invitation.uses)),
        ],
      ),
      trailing: !canDelete
          ? null
          : isDeleting
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : HIconButton(
              icon: Icons.delete_outline_rounded,
              label: l10n.deleteInvitationTooltip,
              onPressed: () => _confirmDelete(context, ref),
            ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    await ConfirmDeleteSheet.show(
      context,
      icon: Icons.mail_lock_outlined,
      title: l10n.deleteInvitationTitle,
      description: l10n.deleteInvitationBody,
      destructiveLabel: l10n.deleteInvitationAction,
      keepLabel: l10n.cancel,
      onConfirm: () => ref
          .read(invitesControllerProvider.notifier)
          .deleteInvitation(invitation.id),
    );
  }
}
