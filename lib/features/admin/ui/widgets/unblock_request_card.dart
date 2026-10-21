import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/unblock_requests_controller.dart';
import '../../models/admin_models.dart';
import 'admin_feedback.dart';

class UnblockRequestCard extends ConsumerWidget {
  const UnblockRequestCard({super.key, required this.request});

  final UnblockRequest request;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();
    final isActing = ref.watch(
      unblockRequestsControllerProvider.select(
        (state) => state.actionRequestId == request.id,
      ),
    );
    final anyActing = ref.watch(
      unblockRequestsControllerProvider.select(
        (state) => state.actionRequestId != null,
      ),
    );
    final name = request.userName.trim().isEmpty
        ? request.userEmail
        : request.userName;
    final requestedOn = DateFormat.yMMMd(
      l10n.localeName,
    ).add_jm().format(request.createdAt.toLocal());

    final (statusLabel, statusColor) = switch (request.status) {
      'approved' => (
        l10n.adminUnblockFilterApproved,
        hoomiColors?.success ?? colorScheme.primary,
      ),
      'denied' => (
        l10n.adminUnblockFilterDenied,
        hoomiColors?.danger ?? colorScheme.error,
      ),
      _ => (
        l10n.adminUnblockFilterPending,
        hoomiColors?.warning ?? colorScheme.tertiary,
      ),
    };
    final adminReason = request.adminReason?.trim() ?? '';

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: g.accentSoft,
                  ),
                  child: Text(
                    _initials(name),
                    style: hText(
                      context,
                      15,
                      weight: FontWeight.w800,
                      color: g.accentText,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (name != request.userEmail)
                      Text(
                        request.userEmail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      l10n.adminUnblockRequestedOn(requestedOn),
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          HoomiStatusPill(label: statusLabel, color: statusColor),
          if (request.message.trim().isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            SelectableText(request.message, style: textTheme.bodyMedium),
          ],
          if (adminReason.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.adminUnblockAdminReason(adminReason),
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          if (request.status == 'pending') ...[
            const SizedBox(height: HoomiSpacing.md),
            if (isActing)
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: SizedBox.square(
                  dimension: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            else
              OverflowBar(
                alignment: MainAxisAlignment.end,
                overflowAlignment: OverflowBarAlignment.end,
                spacing: HoomiSpacing.sm,
                overflowSpacing: HoomiSpacing.sm,
                children: [
                  HButton.danger(
                    icon: Icons.cancel_outlined,
                    label: l10n.adminDeny,
                    onPressed: anyActing ? null : () => _onDeny(context, ref),
                  ),
                  HButton(
                    icon: Icons.check_circle_outlined,
                    label: l10n.adminApprove,
                    onPressed: anyActing
                        ? null
                        : () => _onApprove(context, ref),
                  ),
                ],
              ),
          ],
        ],
      ),
    );
  }

  Future<void> _onApprove(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref
        .read(unblockRequestsControllerProvider.notifier)
        .approveRequest(request.id);
    if (!context.mounted) return;
    showAdminSnackBar(
      context,
      ok ? l10n.adminUnblockApprovedToast : l10n.adminUnblockActionError,
    );
  }

  Future<void> _onDeny(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const _DenyDialog(),
    );
    if (reason == null || !context.mounted) return;
    final ok = await ref
        .read(unblockRequestsControllerProvider.notifier)
        .denyRequest(request.id, reason);
    if (!context.mounted) return;
    showAdminSnackBar(
      context,
      ok ? l10n.adminUnblockDeniedToast : l10n.adminUnblockActionError,
    );
  }

  static String _initials(String userName) {
    final trimmed = userName.trim();
    if (trimmed.isEmpty) return '?';
    return trimmed[0].toUpperCase();
  }
}

/// Asks for an optional reason. Pops the reason (possibly empty) on deny,
/// null on cancel.
class _DenyDialog extends StatefulWidget {
  const _DenyDialog();

  @override
  State<_DenyDialog> createState() => _DenyDialogState();
}

class _DenyDialogState extends State<_DenyDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.adminDenyTitle),
      content: TextField(
        controller: _reason,
        autofocus: true,
        minLines: 2,
        maxLines: 4,
        maxLength: 500,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          labelText: l10n.adminUnblockOptionalReason,
          helperText: l10n.adminUnblockDenyHelper,
        ),
      ),
      actions: [
        HButton.ghost(
          label: l10n.cancel,
          onPressed: () => Navigator.pop(context),
        ),
        HButton.danger(
          label: l10n.adminDeny,
          onPressed: () => Navigator.pop(context, _reason.text.trim()),
        ),
      ],
    );
  }
}
