import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/subscription_tiers_controller.dart';
import '../../models/admin_models.dart';
import 'admin_feedback.dart';

/// Billing intervals the backend accepts (`subscriptiontier.BillingInterval`).
const adminBillingIntervals = ['monthly', 'quarterly', 'annual', 'lifetime'];

String adminBillingIntervalLabel(String? interval, AppLocalizations l10n) =>
    switch (interval) {
      'monthly' => l10n.adminBillingMonthly,
      'quarterly' => l10n.adminBillingQuarterly,
      'annual' => l10n.adminBillingAnnual,
      'lifetime' => l10n.adminBillingLifetime,
      _ => l10n.adminBillingNone,
    };

/// "Free", "$9.99" or "$9.99 · Monthly".
String adminTierPriceLabel(AdminSubscriptionTier tier, AppLocalizations l10n) {
  if (tier.priceCents <= 0) return l10n.adminTierFree;
  final currency = tier.currency.trim().isEmpty
      ? 'USD'
      : tier.currency.trim().toUpperCase();
  final price = NumberFormat.simpleCurrency(
    locale: l10n.localeName,
    name: currency,
  ).format(tier.priceCents / 100);
  if (tier.billingInterval == null) return price;
  return l10n.adminTierPriceInterval(
    price,
    adminBillingIntervalLabel(tier.billingInterval, l10n),
  );
}

class TierListTile extends ConsumerWidget {
  const TierListTile({super.key, required this.tier, required this.onEdit});

  final AdminSubscriptionTier tier;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;
    final isDeleting = ref.watch(
      subscriptionTiersControllerProvider.select(
        (state) => state.deletingId == tier.id,
      ),
    );
    final dangerColor = hoomiColors?.danger ?? colorScheme.error;
    String limit(int value) => value <= 0
        ? l10n.adminTierUnlimited
        : NumberFormat.decimalPattern(l10n.localeName).format(value);

    return HoomiCard(
      onTap: onEdit,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(top: HoomiSpacing.xs),
            child: Icon(
              Icons.layers_outlined,
              color: tier.isActive
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tier.name,
                  style: theme.textTheme.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  adminTierPriceLabel(tier, l10n),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                if (tier.description.trim().isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    tier.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.sm),
                Wrap(
                  spacing: HoomiSpacing.xs,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    if (!tier.isActive)
                      HoomiStatusPill(
                        label: l10n.adminTierBadgeInactive,
                        color: dangerColor,
                      ),
                    if (tier.isDefault)
                      HoomiStatusPill(
                        label: l10n.adminTierBadgeDefault,
                        color: colorScheme.primary,
                      ),
                    if (tier.isTrial)
                      HoomiStatusPill(
                        label: l10n.adminTierBadgeTrial,
                        color: hoomiColors?.info ?? colorScheme.tertiary,
                      ),
                    HoomiStatusPill(
                      label: l10n.adminTierLimitValue(
                        l10n.adminTierLimitCollections,
                        limit(tier.maxCollections),
                      ),
                    ),
                    HoomiStatusPill(
                      label: l10n.adminTierLimitValue(
                        l10n.adminTierLimitMembers,
                        limit(tier.maxMembersPerCollection),
                      ),
                    ),
                    HoomiStatusPill(
                      label: l10n.adminTierLimitValue(
                        l10n.adminTierLimitStorageMb,
                        limit(tier.storageLimitMb),
                      ),
                    ),
                    HoomiStatusPill(
                      label: l10n.adminTierLimitValue(
                        l10n.adminTierLimitAiCalls,
                        limit(tier.aiCallsPerMonth),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (isDeleting)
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
            PopupMenuButton<String>(
              tooltip: l10n.moreOptions,
              icon: const Icon(Icons.more_vert),
              onSelected: (value) => _onAction(context, ref, l10n, value),
              itemBuilder: (_) => [
                PopupMenuItem<String>(
                  value: 'edit',
                  child: Row(
                    children: [
                      const Icon(Icons.edit_outlined),
                      const SizedBox(width: HoomiSpacing.sm),
                      Flexible(child: Text(l10n.adminEditTier)),
                    ],
                  ),
                ),
                // Delete only deactivates; an inactive tier has nothing left
                // to delete (reactivate it from the editor).
                if (tier.isActive)
                  PopupMenuItem<String>(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete_outline, color: dangerColor),
                        const SizedBox(width: HoomiSpacing.sm),
                        Flexible(
                          child: Text(
                            l10n.adminDeleteTier,
                            style: TextStyle(color: dangerColor),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Future<void> _onAction(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String value,
  ) async {
    switch (value) {
      case 'edit':
        onEdit();
      case 'delete':
        final confirmed = await confirmAdminAction(
          context,
          title: l10n.adminDeleteTierNamedTitle(tier.name),
          body: l10n.adminDeleteTierSoftBody,
          confirmLabel: l10n.adminDelete,
          destructive: true,
        );
        if (!confirmed || !context.mounted) return;
        final ok = await ref
            .read(subscriptionTiersControllerProvider.notifier)
            .deleteTier(tier.id);
        if (!context.mounted) return;
        showAdminSnackBar(
          context,
          ok ? l10n.adminTierDeactivated : l10n.adminTierActionError,
        );
    }
  }
}
