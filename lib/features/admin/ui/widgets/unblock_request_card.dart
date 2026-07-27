import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/unblock_requests_controller.dart';
import '../../models/admin_models.dart';

class UnblockRequestCard extends ConsumerWidget {
  const UnblockRequestCard({super.key, required this.request});

  final UnblockRequest request;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;
    final state = ref.watch(unblockRequestsControllerProvider);
    final notifier = ref.read(unblockRequestsControllerProvider.notifier);
    final isActing = state.actionRequestId == request.id;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                child: Text(_initials(request.userName)),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(request.userName, style: textTheme.titleMedium),
                    Text(
                      request.userEmail,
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
          Text(
            request.reason,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isActing)
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else ...[
                TextButton.icon(
                  onPressed: () =>
                      _onDeny(context, notifier, l10n, colorScheme),
                  icon: const Icon(Icons.cancel_outlined),
                  label: Text(l10n.adminDeny),
                  style: TextButton.styleFrom(
                    foregroundColor: colorScheme.error,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                FilledButton.icon(
                  onPressed: () => notifier.approveRequest(request.id),
                  icon: const Icon(Icons.check_circle_outlined),
                  label: Text(l10n.adminApprove),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _onDeny(
    BuildContext context,
    UnblockRequestsController notifier,
    AppLocalizations l10n,
    ColorScheme colorScheme,
  ) async {
    String reason = '';
    final result = await showDialog<String?>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminDenyTitle),
        content: StatefulBuilder(
          builder: (context, setState) => TextField(
            maxLines: 3,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(
                context,
              )!.adminUnblockOptionalReason,
            ),
            onChanged: (v) => setState(() => reason = v),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, reason),
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            child: Text(l10n.adminDeny),
          ),
        ],
      ),
    );
    if (result != null) {
      await notifier.denyRequest(request.id, result.isNotEmpty ? result : '');
    }
  }

  String _initials(String userName) {
    final trimmed = userName.trim();
    if (trimmed.isEmpty) return '?';
    return trimmed[0].toUpperCase();
  }
}
