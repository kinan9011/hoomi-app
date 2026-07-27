import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/subscription_controller.dart';
import '../models/settings_models.dart';
import '../../../core/widgets/responsive_scaffold.dart';

class SubscriptionScreen extends ConsumerWidget {
  const SubscriptionScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(subscriptionControllerProvider);

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(title: Text(l10n.subscriptionTitle)),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: _buildBody(context, ref, state, l10n, theme, colorScheme),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    SubscriptionState state,
    AppLocalizations l10n,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    final isAnyLoading =
        state.subscriptionData is AsyncLoading ||
        state.usageData is AsyncLoading ||
        state.paymentsData is AsyncLoading;

    if (isAnyLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final subValue = state.subscriptionData.valueOrNull;
    final usageValue = state.usageData.valueOrNull;
    final paymentsValue = state.paymentsData.valueOrNull;

    if (subValue == null || usageValue == null || paymentsValue == null) {
      return const SizedBox.shrink();
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Section 1: Current Plan
        _PlanCard(
          subscription: subValue,
          l10n: l10n,
          theme: theme,
          colorScheme: colorScheme,
          onUpgrade: () => context.push(Routes.billingRoot_),
        ),
        const SizedBox(height: 24),

        // Section 2: Usage
        Text(l10n.subscriptionUsageSection, style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        _UsageMeter(
          label: l10n.subscriptionUsageItems,
          used: usageValue.itemsUsed,
          max: usageValue.itemsMax,
          unlimitedLabel: l10n.subscriptionUsageUnlimited,
          valueLabel: (used, max) => l10n.subscriptionUsageValue(used, max),
        ),
        const SizedBox(height: 8),
        _UsageMeter(
          label: l10n.subscriptionUsageStorage,
          used: usageValue.storageUsedMb,
          max: usageValue.storageMaxMb,
          unlimitedLabel: l10n.subscriptionUsageUnlimited,
          valueLabel: (used, max) => l10n.subscriptionUsageValue(used, max),
        ),
        const SizedBox(height: 8),
        _UsageMeter(
          label: l10n.subscriptionUsageMembers,
          used: usageValue.membersUsed,
          max: usageValue.membersMax,
          unlimitedLabel: l10n.subscriptionUsageUnlimited,
          valueLabel: (used, max) => l10n.subscriptionUsageValue(used, max),
        ),
        const SizedBox(height: 24),

        // Section 3: Billing History
        Text(
          l10n.subscriptionBillingSection,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (paymentsValue.isEmpty)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.subscriptionBillingEmpty),
          )
        else
          ...paymentsValue
              .take(5)
              .map((p) => _PaymentTile(payment: p, theme: theme)),
        TextButton(
          onPressed: null,
          child: Text(l10n.subscriptionBillingViewAll),
        ),
        const SizedBox(height: 24),

        // Section 4: Cancel
        if (subValue.isActive && subValue.tier != 'free')
          _CancelSection(
            l10n: l10n,
            isSubmitting: state.isSubmitting,
            onCancel: () => _onCancelSubscription(context, ref, l10n),
            colorScheme: colorScheme,
          ),
      ],
    );
  }

  Future<void> _onCancelSubscription(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.subscriptionCancelTitle),
        content: Text(l10n.subscriptionCancelBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(l10n.subscriptionCancelConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await ref
        .read(subscriptionControllerProvider.notifier)
        .cancelSubscription();
    if (!context.mounted) return;
    final success =
        ref.read(subscriptionControllerProvider).sectionError == null;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? l10n.subscriptionCancelSuccess
              : l10n.subscriptionCancelError,
        ),
      ),
    );
  }
}

String _formatDate(String iso) {
  return DateFormat('MMM d, y').format(DateTime.parse(iso));
}

// ---------------------------------------------------------------------------
// Plan Card
// ---------------------------------------------------------------------------

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.subscription,
    required this.l10n,
    required this.theme,
    required this.colorScheme,
    required this.onUpgrade,
  });

  final UserSubscriptionDetail subscription;
  final AppLocalizations l10n;
  final ThemeData theme;
  final ColorScheme colorScheme;
  final VoidCallback onUpgrade;

  @override
  Widget build(BuildContext context) {
    final tierLabel = switch (subscription.tier) {
      'premium' => l10n.subscriptionPlanPremium,
      'selfHost' => l10n.subscriptionPlanSelfHost,
      _ => l10n.subscriptionPlanFree,
    };

    final chipColor = switch (subscription.tier) {
      'premium' => colorScheme.primaryContainer,
      'selfHost' => colorScheme.secondaryContainer,
      _ => null,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.subscriptionCurrentPlan,
                  style: theme.textTheme.titleMedium,
                ),
                Chip(label: Text(tierLabel), backgroundColor: chipColor),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.circle,
                  size: 10,
                  color: subscription.isActive
                      ? Colors.green
                      : colorScheme.error,
                ),
                const SizedBox(width: 6),
                Text(
                  subscription.isActive
                      ? l10n.subscriptionActive
                      : l10n.subscriptionInactive,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            if (subscription.expiresAt != null) ...[
              const SizedBox(height: 6),
              Text(
                '${l10n.subscriptionExpiresLabel}: ${_formatDate(subscription.expiresAt!)}',
                style: theme.textTheme.bodySmall,
              ),
            ],
            if (subscription.renewsAt != null) ...[
              const SizedBox(height: 6),
              Text(
                '${l10n.subscriptionRenewsLabel}: ${_formatDate(subscription.renewsAt!)}',
                style: theme.textTheme.bodySmall,
              ),
            ],
            if (subscription.cancelledAt != null) ...[
              const SizedBox(height: 6),
              Text(
                '${l10n.subscriptionCancelledLabel}: ${_formatDate(subscription.cancelledAt!)}',
                style: theme.textTheme.bodySmall,
              ),
            ],
            if (subscription.tier == 'free' || !subscription.isActive) ...[
              const SizedBox(height: 12),
              FilledButton(
                onPressed: onUpgrade,
                child: Text(l10n.subscriptionUpgradeCta),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Usage Meter
// ---------------------------------------------------------------------------

class _UsageMeter extends StatelessWidget {
  const _UsageMeter({
    required this.label,
    required this.used,
    required this.max,
    required this.unlimitedLabel,
    required this.valueLabel,
  });

  final String label;
  final int used;
  final int? max;
  final String unlimitedLabel;
  final String Function(String used, String max) valueLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isUnlimited = max == null || max! == -1;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: theme.textTheme.bodyMedium),
              Text(
                isUnlimited ? unlimitedLabel : valueLabel('$used', '${max!}'),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: isUnlimited
                ? null
                : (used / max!.clamp(1, double.maxFinite)).clamp(0.0, 1.0),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Payment Tile
// ---------------------------------------------------------------------------

class _PaymentTile extends StatelessWidget {
  const _PaymentTile({required this.payment, required this.theme});

  final PaymentEntry payment;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        payment.status == 'success'
            ? Icons.check_circle_outline
            : Icons.error_outline,
      ),
      title: Text(payment.description),
      subtitle: Text(_formatDate(payment.paidAt.toIso8601String())),
      trailing: payment.amount > 0
          ? Text(
              '${payment.currency.toUpperCase()} ${payment.amount.toStringAsFixed(2)}',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            )
          : null,
    );
  }
}

// ---------------------------------------------------------------------------
// Cancel Section
// ---------------------------------------------------------------------------

class _CancelSection extends StatelessWidget {
  const _CancelSection({
    required this.l10n,
    required this.isSubmitting,
    required this.onCancel,
    required this.colorScheme,
  });

  final AppLocalizations l10n;
  final bool isSubmitting;
  final VoidCallback onCancel;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.subscriptionCancelTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(l10n.subscriptionCancelBody),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: isSubmitting ? null : onCancel,
          style: OutlinedButton.styleFrom(
            foregroundColor: colorScheme.error,
            side: BorderSide(color: colorScheme.error),
          ),
          child: isSubmitting
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: colorScheme.error,
                  ),
                )
              : Text(l10n.subscriptionCancelTitle),
        ),
      ],
    );
  }
}
