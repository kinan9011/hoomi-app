import 'dart:math' show pow;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/subscription_controller.dart';
import '../models/settings_models.dart';
import 'widgets/settings_error_text.dart';

/// The user's plan (GET /users/self/subscription) and usage against its
/// limits (GET /users/self/usage). Reached from Settings only while
/// in-app payments are enabled.
class SubscriptionScreen extends ConsumerWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(subscriptionControllerProvider);
    final notifier = ref.read(subscriptionControllerProvider.notifier);

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.subscriptionTitle)),
      body: RefreshIndicator(
        onRefresh: notifier.load,
        child: state.subscriptionData.when(
          loading: () => const LoadingView(),
          error: (error, _) => ErrorView(
            message: settingsErrorText(
              l10n,
              error,
              fallback: l10n.subscriptionLoadError,
            ),
            onRetry: notifier.load,
          ),
          data: (value) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(HoomiSpacing.md),
            children: [
              _PlanCard(
                subscription: value,
                onUpgrade: () => context.push(Routes.billingRoot_),
              ),
              const SizedBox(height: HoomiOneUi.sectionSpacing),
              Semantics(
                header: true,
                child: Text(
                  l10n.subscriptionUsageSection,
                  style: HoomiOneUi.title(context),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              switch (state.usageData) {
                AsyncData(value: final usage) => _UsageSection(
                  usage: usage,
                  subscription: value,
                ),
                AsyncError() => Text(
                  l10n.subscriptionUsageLoadError,
                  style: HoomiOneUi.body(context),
                ),
                _ => const LinearProgressIndicator(),
              },
              if (state.billingData.valueOrNull case final billing?
                  when billing.isNotEmpty)
                _BillingSection(entries: billing),
              if (value != null && value.isActive && value.tierSlug != 'free')
                _CancelSection(
                  isSubmitting: state.isSubmitting,
                  onCancel: () => _onCancelSubscription(context, ref, l10n),
                ),
            ],
          ),
        ),
      ),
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
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            child: Text(l10n.subscriptionCancelConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await ref
        .read(subscriptionControllerProvider.notifier)
        .cancelSubscription();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? l10n.subscriptionCancelSuccess
              : settingsErrorText(
                  l10n,
                  ref.read(subscriptionControllerProvider).sectionError,
                  fallback: l10n.subscriptionCancelError,
                ),
        ),
      ),
    );
  }
}

String _tierLabel(AppLocalizations l10n, String slug) => switch (slug) {
  'free' || '' => l10n.subscriptionPlanFree,
  'premium' => l10n.subscriptionPlanPremium,
  'selfHost' || 'self_host' || 'self-host' => l10n.subscriptionPlanSelfHost,
  _ => '${slug[0].toUpperCase()}${slug.substring(1)}',
};

class _PlanCard extends StatelessWidget {
  const _PlanCard({required this.subscription, required this.onUpgrade});

  /// Null = no subscription (free).
  final UserSubscriptionDetail? subscription;
  final VoidCallback onUpgrade;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final sub = subscription;
    final active = sub?.isActive ?? true;
    final format = DateFormat.yMMMd(l10n.localeName);
    final statusLabel = switch (sub?.status) {
      null || 'active' => l10n.subscriptionActive,
      'trial' => l10n.subscriptionStatusTrial,
      'expired' => l10n.subscriptionStatusExpired,
      'cancelled' => l10n.subscriptionStatusCancelled,
      'suspended' => l10n.subscriptionStatusSuspended,
      _ => l10n.subscriptionInactive,
    };
    final periodEnd = sub?.currentPeriodEnd ?? sub?.expiresAt;
    final isFree = sub == null || sub.tierSlug == 'free';

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiOneUi.internalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.subscriptionCurrentPlan,
            style: HoomiOneUi.subList(context),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            _tierLabel(l10n, sub?.tierSlug ?? 'free'),
            style: HoomiOneUi.title(
              context,
            )?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Icon(
                Icons.circle,
                size: 10,
                color: active ? colors.success : colors.danger,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(statusLabel, style: HoomiOneUi.subList(context)),
              ),
            ],
          ),
          if (periodEnd != null) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              '${active ? l10n.subscriptionRenewsLabel : l10n.subscriptionExpiresLabel}: '
              '${format.format(periodEnd.toLocal())}',
              style: HoomiOneUi.subList(context),
            ),
          ],
          if (sub != null &&
              (sub.isInGracePeriod ||
                  sub.paymentStatus == 'past_due' ||
                  sub.paymentStatus == 'unpaid')) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.subscriptionPaymentOverdue,
              style: HoomiOneUi.body(context)?.copyWith(color: colors.danger),
            ),
          ],
          if (isFree || !active) ...[
            const SizedBox(height: HoomiSpacing.md),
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

class _UsageSection extends StatelessWidget {
  const _UsageSection({required this.usage, required this.subscription});

  final UserUsage usage;
  final UserSubscriptionDetail? subscription;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final sub = subscription;
    return Column(
      children: [
        _UsageMeter(
          label: l10n.subscriptionUsageCollections,
          used: usage.collectionCount,
          max: sub?.maxCollections,
        ),
        _UsageMeter(
          label: l10n.subscriptionUsageStorageMb,
          used: usage.storageUsedMb,
          max: sub?.storageLimitMb,
        ),
        _UsageMeter(
          label: l10n.subscriptionUsageAiCalls,
          used: usage.aiCallsThisPeriod,
          max: sub?.aiCallsPerMonth,
        ),
      ],
    );
  }
}

class _UsageMeter extends StatelessWidget {
  const _UsageMeter({required this.label, required this.used, this.max});

  final String label;
  final int used;

  /// Null or 0 or less = unlimited.
  final int? max;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final limit = max;
    final unlimited = limit == null || limit <= 0;
    final value = unlimited
        ? l10n.subscriptionUsageUnlimited
        : l10n.subscriptionUsageValue('$used', '$limit');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Semantics(
        label: '$label: $value',
        excludeSemantics: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: HoomiSpacing.sm,
              children: [
                Text(label, style: HoomiOneUi.body(context)),
                Text(
                  value,
                  style: HoomiOneUi.subList(
                    context,
                  )?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
            if (!unlimited) ...[
              const SizedBox(height: HoomiSpacing.xs),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (used / limit).clamp(0.0, 1.0),
                  minHeight: 6,
                  backgroundColor: colors.accentSoft,
                  color: used >= limit ? colors.danger : colors.accent,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Past charges (GET /users/self/payments); hidden when there are none.
class _BillingSection extends StatelessWidget {
  const _BillingSection({required this.entries});

  final List<BillingEntry> entries;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final date = DateFormat.yMMMd(l10n.localeName);
    return Padding(
      padding: const EdgeInsets.only(top: HoomiOneUi.sectionSpacing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.settingsBillingHistoryTitle,
              style: HoomiOneUi.title(context),
            ),
          ),
          for (final e in entries)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                e.status == 'failed'
                    ? Icons.error_outline
                    : Icons.receipt_long_outlined,
                color: e.status == 'failed'
                    ? theme.colorScheme.error
                    : theme.colorScheme.onSurfaceVariant,
              ),
              title: Text(
                e.description.isEmpty
                    ? l10n.settingsBillingPayment
                    : e.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                e.status == 'failed'
                    ? l10n.settingsBillingFailed(
                        date.format(e.paidAt.toLocal()),
                      )
                    : date.format(e.paidAt.toLocal()),
              ),
              trailing: e.amount == null
                  ? null
                  : Text(
                      _formatAmount(e.amount!, e.currency, l10n.localeName),
                      style: HoomiOneUi.body(context),
                    ),
            ),
        ],
      ),
    );
  }
}

/// [minor] is in the currency's smallest unit (cents, or yen for JPY).
String _formatAmount(int minor, String? currency, String locale) {
  final format = NumberFormat.simpleCurrency(locale: locale, name: currency);
  return format.format(minor / pow(10, format.decimalDigits ?? 2));
}

class _CancelSection extends StatelessWidget {
  const _CancelSection({required this.isSubmitting, required this.onCancel});

  final bool isSubmitting;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: HoomiOneUi.sectionSpacing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.subscriptionCancelTitle, style: HoomiOneUi.title(context)),
          const SizedBox(height: HoomiSpacing.sm),
          Text(l10n.subscriptionCancelBody, style: HoomiOneUi.body(context)),
          const SizedBox(height: HoomiSpacing.md),
          OutlinedButton(
            onPressed: isSubmitting ? null : onCancel,
            style: OutlinedButton.styleFrom(
              foregroundColor: colorScheme.error,
              side: BorderSide(color: colorScheme.error),
            ),
            child: isSubmitting
                ? SizedBox.square(
                    dimension: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colorScheme.error,
                    ),
                  )
                : Text(l10n.subscriptionCancelTitle),
          ),
        ],
      ),
    );
  }
}
