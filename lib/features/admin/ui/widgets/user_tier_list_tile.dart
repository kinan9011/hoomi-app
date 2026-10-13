import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/user_subscriptions_controller.dart';
import '../../models/admin_models.dart';

/// One user on the subscriptions "Users" tab: a selection checkbox for bulk
/// assignment, their tier and status, and a manage button.
class UserTierListTile extends ConsumerWidget {
  const UserTierListTile({
    super.key,
    required this.userSub,
    required this.tiers,
    required this.onManage,
  });

  final UserSubscription userSub;

  /// Every tier, inactive ones included, to name the user's current tier.
  final List<AdminSubscriptionTier> tiers;
  final VoidCallback onManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();
    final selected = ref.watch(
      userSubscriptionsControllerProvider.select(
        (state) => state.selectedUserIds.contains(userSub.userId),
      ),
    );
    final busy = ref.watch(
      userSubscriptionsControllerProvider.select((state) => state.isBusy),
    );
    final assigning = ref.watch(
      userSubscriptionsControllerProvider.select(
        (state) => state.assigningUserId == userSub.userId,
      ),
    );
    final name = userSub.userName.trim().isEmpty
        ? userSub.userEmail
        : userSub.userName;
    final sub = userSub.subscription;
    String? tierName;
    if (sub != null) {
      for (final tier in tiers) {
        if (tier.id == sub.tierId) tierName = tier.name;
      }
      tierName ??= sub.tier?.name;
    }

    final pills = <Widget>[
      HoomiStatusPill(
        icon: Icons.layers_outlined,
        label: sub == null ? l10n.adminNoSubscription : (tierName ?? '—'),
        color: sub == null ? null : colorScheme.primary,
      ),
      if (sub != null && sub.status.isNotEmpty)
        HoomiStatusPill(
          label: _statusLabel(sub.status, l10n),
          color: switch (sub.status) {
            'active' => hoomiColors?.success ?? colorScheme.primary,
            'trial' => hoomiColors?.info ?? colorScheme.tertiary,
            'suspended' => hoomiColors?.warning ?? colorScheme.tertiary,
            _ => hoomiColors?.danger ?? colorScheme.error,
          },
        ),
      if (sub != null)
        HoomiStatusPill(
          icon: Icons.event_outlined,
          label: sub.expiresAt == null
              ? l10n.adminSubscriptionNeverExpires
              : l10n.adminSubscriptionExpires(
                  DateFormat.yMMMd(
                    l10n.localeName,
                  ).format(sub.expiresAt!.toLocal()),
                ),
        ),
      if (sub?.assignedBy == 'stripe')
        HoomiStatusPill(
          icon: Icons.credit_card,
          label: l10n.adminSubscriptionStripe,
        ),
    ];

    return InkWell(
      onTap: busy ? null : onManage,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          vertical: HoomiSpacing.sm,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: selected,
              semanticLabel: l10n.adminSelectUser(name),
              onChanged: busy
                  ? null
                  : (_) => ref
                        .read(userSubscriptionsControllerProvider.notifier)
                        .toggleSelect(userSub.userId),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(top: HoomiSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge,
                    ),
                    if (name != userSub.userEmail)
                      Text(
                        userSub.userEmail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Wrap(
                      spacing: HoomiSpacing.xs,
                      runSpacing: HoomiSpacing.xs,
                      children: pills,
                    ),
                  ],
                ),
              ),
            ),
            if (assigning)
              const SizedBox.square(
                dimension: 48,
                child: Center(
                  child: SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              )
            else
              IconButton(
                tooltip: l10n.adminManageSubscription,
                icon: const Icon(Icons.manage_accounts_outlined),
                onPressed: busy ? null : onManage,
              ),
          ],
        ),
      ),
    );
  }

  static String _statusLabel(String status, AppLocalizations l10n) =>
      switch (status) {
        'active' => l10n.adminSubStatusActive,
        'trial' => l10n.adminSubStatusTrial,
        'expired' => l10n.adminSubStatusExpired,
        'cancelled' => l10n.adminSubStatusCancelled,
        'suspended' => l10n.adminSubStatusSuspended,
        _ => status,
      };
}
