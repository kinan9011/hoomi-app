import 'dart:math' show pow;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../controllers/subscription_controller.dart';
import '../models/settings_models.dart';
import 'widgets/settings_error_text.dart';
import 'widgets/settings_row_icon.dart';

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

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: notifier.load,
        children: [
          BigTitle(title: l10n.subscriptionTitle),
          ...state.subscriptionData.when(
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (error, _) => [
              ErrorView(
                message: settingsErrorText(
                  l10n,
                  error,
                  fallback: l10n.subscriptionLoadError,
                ),
                onRetry: notifier.load,
              ),
            ],
            data: (value) => [
              _PlanCard(
                subscription: value,
                onUpgrade: () => context.push(Routes.billingRoot_),
              ),
              SecTitle(title: l10n.subscriptionUsageSection),
              switch (state.usageData) {
                AsyncData(value: final usage) => _UsageSection(
                  usage: usage,
                  subscription: value,
                ),
                AsyncError() => Text(
                  l10n.subscriptionUsageLoadError,
                  style: hText(context, 14.5, color: context.glass.inkSoft),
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
        ],
      ),
    );
  }

  Future<void> _onCancelSubscription(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.cancel_outlined,
      title: l10n.subscriptionCancelTitle,
      description: l10n.subscriptionCancelBody,
      destructiveLabel: l10n.subscriptionCancelConfirm,
      keepLabel: l10n.cancel,
    );
    if (!confirmed || !context.mounted) return;
    final ok = await ref
        .read(subscriptionControllerProvider.notifier)
        .cancelSubscription();
    if (!context.mounted) return;
    showHToast(
      context,
      ok
          ? l10n.subscriptionCancelSuccess
          : settingsErrorText(
              l10n,
              ref.read(subscriptionControllerProvider).sectionError,
              fallback: l10n.subscriptionCancelError,
            ),
      icon: ok ? Icons.check_circle_rounded : Icons.error_rounded,
    );
  }
}

String _tierLabel(AppLocalizations l10n, String slug) => switch (slug) {
  'free' || '' => l10n.subscriptionPlanFree,
  'premium' => l10n.subscriptionPlanPremium,
  'selfHost' || 'self_host' || 'self-host' => l10n.subscriptionPlanSelfHost,
  _ => '${slug[0].toUpperCase()}${slug.substring(1)}',
};

/// Plan card: tier name, status pill, renewal date, overdue banner, Upgrade.
class _PlanCard extends StatelessWidget {
  const _PlanCard({required this.subscription, required this.onUpgrade});

  /// Null = no subscription (free).
  final UserSubscriptionDetail? subscription;
  final VoidCallback onUpgrade;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final sub = subscription;
    final active = sub?.isActive ?? true;
    final format = DateFormat.yMMMd(l10n.localeName);
    final (statusLabel, statusTone) = switch (sub?.status) {
      null || 'active' => (l10n.subscriptionActive, HTone.ok),
      'trial' => (l10n.subscriptionStatusTrial, HTone.info),
      'expired' => (l10n.subscriptionStatusExpired, HTone.danger),
      'cancelled' => (l10n.subscriptionStatusCancelled, HTone.warn),
      'suspended' => (l10n.subscriptionStatusSuspended, HTone.danger),
      _ => (l10n.subscriptionInactive, HTone.danger),
    };
    final periodEnd = sub?.currentPeriodEnd ?? sub?.expiresAt;
    final isFree = sub == null || sub.tierSlug == 'free';

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.subscriptionCurrentPlan,
            style: hText(
              context,
              13.5,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _tierLabel(l10n, sub?.tierSlug ?? 'free'),
            style: hText(context, 30, weight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              HPill(label: statusLabel, tone: statusTone),
              if (periodEnd != null)
                Text(
                  '${active ? l10n.subscriptionRenewsLabel : l10n.subscriptionExpiresLabel}: '
                  '${format.format(periodEnd.toLocal())}',
                  style: hText(context, 14, color: g.inkSoft),
                ),
            ],
          ),
          if (sub != null &&
              (sub.isInGracePeriod ||
                  sub.paymentStatus == 'past_due' ||
                  sub.paymentStatus == 'unpaid'))
            HBanner(
              tone: HTone.danger,
              icon: Icons.error_outline_rounded,
              title: l10n.subscriptionPaymentOverdue,
              margin: const EdgeInsets.only(top: 14),
            ),
          if (isFree || !active) ...[
            const SizedBox(height: 16),
            HButton(
              full: true,
              label: l10n.subscriptionUpgradeCta,
              onPressed: onUpgrade,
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
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _UsageMeter(
            label: l10n.subscriptionUsageCollections,
            used: usage.collectionCount,
            max: sub?.maxCollections,
          ),
          const SizedBox(height: 16),
          _UsageMeter(
            label: l10n.subscriptionUsageStorageMb,
            used: usage.storageUsedMb,
            max: sub?.storageLimitMb,
          ),
          const SizedBox(height: 16),
          _UsageMeter(
            label: l10n.subscriptionUsageAiCalls,
            used: usage.aiCallsThisPeriod,
            max: sub?.aiCallsPerMonth,
          ),
        ],
      ),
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
    final g = context.glass;
    final limit = max;
    final unlimited = limit == null || limit <= 0;
    final full = !unlimited && used >= limit;
    final value = unlimited
        ? l10n.subscriptionUsageUnlimited
        : l10n.subscriptionUsageValue('$used', '$limit');

    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 10,
            children: [
              Text(label, style: hText(context, 15, weight: FontWeight.w700)),
              Text(
                value,
                style: hText(
                  context,
                  14.5,
                  weight: FontWeight.w700,
                  color: full ? g.danger.fg : g.inkSoft,
                ),
              ),
            ],
          ),
          if (!unlimited) ...[
            const SizedBox(height: 8),
            // Over 1 paints the danger fill: a full quota reads as one.
            HBar(value: full ? 1.01 : used / limit),
          ],
        ],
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
    final g = context.glass;
    final date = DateFormat.yMMMd(l10n.localeName);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: l10n.settingsBillingHistoryTitle),
        GlassList(
          children: [
            for (final e in entries)
              HRow(
                leading: SettingsRowIcon(
                  e.status == 'failed'
                      ? Icons.error_outline_rounded
                      : Icons.receipt_long_outlined,
                  danger: e.status == 'failed',
                ),
                title: Text(
                  e.description.isEmpty
                      ? l10n.settingsBillingPayment
                      : e.description,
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
                        style: hText(
                          context,
                          15,
                          weight: FontWeight.w700,
                          color: g.ink,
                        ),
                      ),
              ),
          ],
        ),
      ],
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
    final g = context.glass;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: l10n.subscriptionCancelTitle),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.subscriptionCancelBody,
                style: hText(context, 14.5, color: g.inkSoft, height: 1.4),
              ),
              const SizedBox(height: 14),
              HButton.danger(
                full: true,
                loading: isSubmitting,
                label: l10n.subscriptionCancelTitle,
                onPressed: isSubmitting ? null : onCancel,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
