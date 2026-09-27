import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/subscription_controller.dart';
import '../models/settings_models.dart';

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
            Padding(
              padding: const EdgeInsets.only(
                left: HoomiOneUi.minimumSideMargin,
                right: HoomiOneUi.minimumSideMargin,
                top: HoomiOneUi.internalPadding,
              ),
              child: HoomiInlineErrorBanner(
                message: l10n.subscriptionLoadError,
                retryLabel: l10n.retry,
                onRetry: () =>
                    ref.read(subscriptionControllerProvider.notifier).load(),
              ),
            ),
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
      return const LoadingView();
    }

    final subValue = state.subscriptionData.valueOrNull;
    final usageValue = state.usageData.valueOrNull;
    final paymentsValue = state.paymentsData.valueOrNull;

    if (subValue == null || usageValue == null || paymentsValue == null) {
      return const SizedBox.shrink();
    }

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
      children: [
        // Optional title area for reachability
        HoomiOneUiViewingHeader(
          title: l10n.subscriptionTitle,
          subtitle: l10n.subscriptionCurrentPlan,
        ),

        // Section 1: Current Plan
        _PlanCard(
          subscription: subValue,
          l10n: l10n,
          theme: theme,
          colorScheme: colorScheme,
          onUpgrade: () => context.push(Routes.billingRoot_),
        ),
        const SizedBox(height: HoomiOneUi.sectionSpacing),

        // Section 2: Usage
        Text(l10n.subscriptionUsageSection, style: HoomiOneUi.title(context)),
        const SizedBox(height: HoomiSpacing.sm),
        _UsageMeter(
          label: l10n.subscriptionUsageItems,
          used: usageValue.itemsUsed,
          max: usageValue.itemsMax,
          unlimitedLabel: l10n.subscriptionUsageUnlimited,
          valueLabel: (used, max) => l10n.subscriptionUsageValue(used, max),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        _UsageMeter(
          label: l10n.subscriptionUsageStorage,
          used: usageValue.storageUsedMb,
          max: usageValue.storageMaxMb,
          unlimitedLabel: l10n.subscriptionUsageUnlimited,
          valueLabel: (used, max) => l10n.subscriptionUsageValue(used, max),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        _UsageMeter(
          label: l10n.subscriptionUsageMembers,
          used: usageValue.membersUsed,
          max: usageValue.membersMax,
          unlimitedLabel: l10n.subscriptionUsageUnlimited,
          valueLabel: (used, max) => l10n.subscriptionUsageValue(used, max),
        ),
        const SizedBox(height: HoomiOneUi.sectionSpacing),

        // Section 3: Billing History
        Text(l10n.subscriptionBillingSection, style: HoomiOneUi.title(context)),
        const SizedBox(height: HoomiSpacing.sm),
        if (paymentsValue.isEmpty)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              l10n.subscriptionBillingEmpty,
              style: HoomiOneUi.mainList(context),
            ),
          )
        else
          ...paymentsValue
              .take(5)
              .map((p) => _PaymentTile(payment: p, theme: theme)),
        if (paymentsValue.length > 5)
          TextButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              showDragHandle: true,
              builder: (_) => SafeArea(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    for (final p in paymentsValue)
                      _PaymentTile(payment: p, theme: theme),
                  ],
                ),
              ),
            ),
            child: Text(l10n.subscriptionBillingViewAll),
          ),
        const SizedBox(height: HoomiOneUi.sectionSpacing),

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
    final hoomiColors = theme.extension<HoomiColors>()!;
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

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiOneUi.internalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.subscriptionCurrentPlan,
                style: HoomiOneUi.title(
                  context,
                )?.copyWith(fontWeight: FontWeight.w600),
              ),
              Chip(
                label: Text(tierLabel),
                backgroundColor: chipColor,
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    HoomiOneUi.compactThumbnailRadius,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.circle,
                size: 10,
                color: subscription.isActive
                    ? hoomiColors.success
                    : hoomiColors.danger,
              ),
              const SizedBox(width: 6),
              Text(
                subscription.isActive
                    ? l10n.subscriptionActive
                    : l10n.subscriptionInactive,
                style: HoomiOneUi.subList(context),
              ),
            ],
          ),
          if (subscription.expiresAt != null) ...[
            const SizedBox(height: 6),
            Text(
              '${l10n.subscriptionExpiresLabel}: ${_formatDate(subscription.expiresAt!)}',
              style: HoomiOneUi.subList(context),
            ),
          ],
          if (subscription.renewsAt != null) ...[
            const SizedBox(height: 6),
            Text(
              '${l10n.subscriptionRenewsLabel}: ${_formatDate(subscription.renewsAt!)}',
              style: HoomiOneUi.subList(context),
            ),
          ],
          if (subscription.cancelledAt != null) ...[
            const SizedBox(height: 6),
            Text(
              '${l10n.subscriptionCancelledLabel}: ${_formatDate(subscription.cancelledAt!)}',
              style: HoomiOneUi.subList(context),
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
    final hoomiColors = theme.extension<HoomiColors>()!;
    final isUnlimited = max == null || max! == -1;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: HoomiOneUi.body(context)),
              Text(
                isUnlimited ? unlimitedLabel : valueLabel('$used', '${max!}'),
                style: HoomiOneUi.subList(
                  context,
                )?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: isUnlimited
                  ? null
                  : (used / max!.clamp(1, double.maxFinite)).clamp(0.0, 1.0),
              minHeight: 6,
              backgroundColor: hoomiColors.accentSoft,
              color: hoomiColors.accent,
            ),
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
    final colors = theme.extension<HoomiColors>()!;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        payment.status == 'success'
            ? Icons.check_circle_outline
            : Icons.error_outline,
        color: payment.status == 'success' ? colors.success : colors.danger,
      ),
      title: Text(payment.description, style: HoomiOneUi.mainList(context)),
      subtitle: Text(
        _formatDate(payment.paidAt.toIso8601String()),
        style: HoomiOneUi.subList(context),
      ),
      trailing: payment.amount > 0
          ? Text(
              '${payment.currency.toUpperCase()} ${payment.amount.toStringAsFixed(2)}',
              style: HoomiOneUi.body(
                context,
              )?.copyWith(fontWeight: FontWeight.w500),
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
        Text(l10n.subscriptionCancelTitle, style: HoomiOneUi.title(context)),
        const SizedBox(height: 8),
        Text(l10n.subscriptionCancelBody, style: HoomiOneUi.body(context)),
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
