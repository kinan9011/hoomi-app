import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/subscription_tracker_detail_controller.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/pause_subscription_sheet.dart';
import 'widgets/insights_widgets.dart';
import 'widgets/subscription_tracker_sheets.dart';
import '../../../core/auth/is_owner_provider.dart';

// ─── Status enum (local) ──────────────────────────────────────────────────────

enum _SubscriptionStatus { active, paused, cancelled }

// ─── Screen ───────────────────────────────────────────────────────────────────

class SubscriptionTrackerDetailScreen extends ConsumerWidget {
  const SubscriptionTrackerDetailScreen({
    super.key,
    required this.subscriptionId,
  });

  final String subscriptionId;

  // ─── Status helpers ─────────────────────────────────────────────────────────

  _SubscriptionStatus _statusOf(TrackedSubscriptionOut sub) {
    if (sub.cancelledAt != null) return _SubscriptionStatus.cancelled;
    if (sub.isPaused) return _SubscriptionStatus.paused;
    return _SubscriptionStatus.active;
  }

  Color _statusBannerColor(_SubscriptionStatus s, HoomiColors c) {
    switch (s) {
      case _SubscriptionStatus.active:
        return c.success.withValues(alpha: 0.15);
      case _SubscriptionStatus.paused:
        return c.warning.withValues(alpha: 0.15);
      case _SubscriptionStatus.cancelled:
        return c.danger.withValues(alpha: 0.15);
    }
  }

  Color _statusBannerTextColor(_SubscriptionStatus s, HoomiColors c) {
    switch (s) {
      case _SubscriptionStatus.active:
        return c.success;
      case _SubscriptionStatus.paused:
        return c.warning;
      case _SubscriptionStatus.cancelled:
        return c.danger;
    }
  }

  IconData _statusIcon(_SubscriptionStatus s) {
    switch (s) {
      case _SubscriptionStatus.active:
        return Icons.check_circle_outline;
      case _SubscriptionStatus.paused:
        return Icons.pause_circle_outline;
      case _SubscriptionStatus.cancelled:
        return Icons.cancel_outlined;
    }
  }

  String _statusLabel(_SubscriptionStatus s, AppLocalizations l10n) {
    switch (s) {
      case _SubscriptionStatus.active:
        return l10n.subTrackerStatusActive;
      case _SubscriptionStatus.paused:
        return l10n.subTrackerStatusPaused;
      case _SubscriptionStatus.cancelled:
        return l10n.subTrackerStatusCancelled;
    }
  }

  String _cycleLabel(String billingCycle, AppLocalizations l10n) {
    switch (billingCycle) {
      case 'weekly':
        return l10n.subTrackerCycleWeekly;
      case 'monthly':
        return l10n.subTrackerCycleMonthly;
      case 'quarterly':
        return l10n.subTrackerCycleQuarterly;
      case 'yearly':
        return l10n.subTrackerCycleYearly;
      case 'custom':
        return l10n.subTrackerCycleCustom;
      default:
        return billingCycle;
    }
  }

  // ─── Sheet helpers ───────────────────────────────────────────────────────────

  void _showDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    TrackedSubscriptionOut sub,
  ) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.subTrackerDeleteConfirmTitleParam(sub.name),
        description: l10n.subTrackerConfirmDelete,
        destructiveLabel: l10n.subTrackerDelete,
        keepLabel: l10n.subTrackerDismiss,
        onConfirm: () {
          ref
              .read(
                subscriptionTrackerDetailControllerProvider(
                  subscriptionId,
                ).notifier,
              )
              .delete()
              .then((_) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.subTrackerDeletedSuccess)),
                  );
                  context.go(Routes.subscriptionTrackerAll_);
                }
              });
        },
      ),
    );
  }

  void _showCancelSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    TrackedSubscriptionOut sub,
  ) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.cancel_outlined,
        title: l10n.subTrackerCancelConfirmTitleParam(sub.name),
        description: l10n.subTrackerCancelConfirmBody,
        destructiveLabel: l10n.subTrackerCancelConfirmCta,
        keepLabel: l10n.subTrackerDismiss,
        onConfirm: () {
          ref
              .read(
                subscriptionTrackerDetailControllerProvider(
                  subscriptionId,
                ).notifier,
              )
              .cancel()
              .then((_) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.subTrackerCancelledSuccess)),
                  );
                }
              });
        },
      ),
    );
  }

  void _showPauseSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PauseSubscriptionSheet(subscriptionId: subscriptionId),
    );
  }

  // ─── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(
      subscriptionTrackerDetailControllerProvider(subscriptionId),
    );

    final isSubmitting =
        state.mutationStatus ==
        SubscriptionTrackerDetailMutationStatus.submitting;

    if (state.status == SubscriptionTrackerDetailStatus.loading &&
        state.detail == null) {
      return Scaffold(
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
        body: SafeArea(
          child: LoadingView(message: l10n.subTrackerLoadingDetail),
        ),
      );
    }

    if (state.status == SubscriptionTrackerDetailStatus.failure &&
        state.detail == null) {
      return Scaffold(
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
        body: SafeArea(
          child: ErrorView(
            message: l10n.subTrackerErrorDetail,
            onRetry: () => ref.invalidate(
              subscriptionTrackerDetailControllerProvider(subscriptionId),
            ),
          ),
        ),
      );
    }

    if (state.detail == null) {
      return Scaffold(
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
        body: const SafeArea(child: SizedBox.shrink()),
      );
    }

    final sub = state.detail!;
    final status = _statusOf(sub);
    final bannerColor = _statusBannerColor(status, colors);
    final bannerTextColor = _statusBannerTextColor(status, colors);
    final statusIcon = _statusIcon(status);
    final statusLabel = _statusLabel(status, l10n);
    final isOwner = ref.watch(isOwnerProvider).valueOrNull ?? false;

    final dateFormat = DateFormat('MMM d, y');
    String fmtDate(DateTime? d) => d != null ? dateFormat.format(d) : '—';
    final amountFormatted = NumberFormat.currency(
      symbol: sub.currency.toUpperCase(),
      decimalDigits: 2,
    ).format(sub.amount);

    Widget buildHeaderCard() {
      return Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        padding: const EdgeInsets.all(HoomiSpacing.xl),
        decoration: BoxDecoration(
          color: colors.bgRaised,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
          border: Border.all(color: colors.primary.withValues(alpha: 0.15)),
          boxShadow: [
            BoxShadow(
              color: colors.primary.withValues(alpha: 0.05),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sub.name,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: colors.ink,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      if (sub.provider.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            sub.provider,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: colors.inkMuted),
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: bannerColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(statusIcon, color: bannerTextColor, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        statusLabel,
                        style: TextStyle(
                          color: bannerTextColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xl),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  amountFormatted,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                    height: 1.0,
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: Text(
                    '/ ${_cycleLabel(sub.billingCycle, l10n)}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: colors.inkMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    Widget buildQuickStatCard(IconData icon, String label, String value) {
      return Expanded(
        child: Container(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          decoration: BoxDecoration(
            color: colors.bgRaised,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            border: Border.all(color: colors.ink.withValues(alpha: 0.05)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: colors.primary, size: 20),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    }

    Widget buildDetailsList() {
      return Container(
        margin: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        decoration: BoxDecoration(
          color: colors.bgRaised,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
          border: Border.all(color: colors.ink.withValues(alpha: 0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
              child: Text(
                l10n.subTrackerModule,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.ink,
                ),
              ),
            ),
            _InfoRow(label: l10n.subTrackerCategory, value: sub.category),
            _InfoRow(
              label: l10n.subTrackerStartedAt,
              value: fmtDate(sub.startedAt),
            ),
            if (sub.paymentMethod != null && sub.paymentMethod!.isNotEmpty)
              _InfoRow(
                label: l10n.subTrackerPaymentMethod,
                value: sub.paymentMethod!,
              ),
            if (sub.contractDuration.isNotEmpty)
              _InfoRow(
                label: l10n.subTrackerContractDuration,
                value: sub.contractDuration,
              ),
            if (sub.cancelBy != null)
              _InfoRow(
                label: l10n.subTrackerCancelBy,
                value: fmtDate(sub.cancelBy),
              ),
            if (sub.notes.isNotEmpty)
              _InfoRow(label: l10n.subTrackerNotes, value: sub.notes),
          ],
        ),
      );
    }

    Widget buildInsightsBundle() {
      if (state.insights == null) return const SizedBox.shrink();

      return Container(
        margin: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        decoration: BoxDecoration(
          color: colors.bgRaised,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
          border: Border.all(color: colors.ink.withValues(alpha: 0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
              child: Text(
                l10n.subTrackerInsightsLabel,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.ink,
                ),
              ),
            ),
            RenewalForecastHeader(forecast: state.insights!.renewalForecast),
            const SizedBox(height: HoomiSpacing.sm),
            CancelReminderBanner(deadline: state.insights!.cancelReminder),
            const SizedBox(height: HoomiSpacing.md),
            Row(
              children: [
                Text(
                  l10n.subTrackerPaymentHealthHeader,
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge?.copyWith(color: colors.inkMuted),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                PaymentHealthPill(health: state.insights!.paymentHealth),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (sub.tags.isNotEmpty) ...[
              TagsChipRow(tags: sub.tags),
              const SizedBox(height: HoomiSpacing.md),
            ],
            DocumentsSummaryTile(
              summary: state.insights!.documents,
              onTap: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) =>
                    SubscriptionDocumentsSheet(subscriptionId: subscriptionId),
              ),
            ),
            if (state.insights!.priceHistory.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.lg),
              Text(
                l10n.subTrackerPriceHistoryHeader,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(color: colors.inkMuted),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              PriceHistoryList(events: state.insights!.priceHistory),
            ],
            if (state.insights!.activity.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.lg),
              Text(
                l10n.subTrackerActivityHeader,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(color: colors.inkMuted),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              ActivityTimeline(events: state.insights!.activity),
            ],
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          sub.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            tooltip: l10n.subTrackerEditTooltip,
            onPressed: () => context.push(
              Routes.subscriptionTrackerEdit_(id: subscriptionId),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded),
            tooltip: l10n.subTrackerDeleteTooltip,
            onPressed: isSubmitting
                ? null
                : () => _showDeleteSheet(context, ref, l10n, sub),
          ),
          const SizedBox(width: HoomiSpacing.xs),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 800;

            final content = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildHeaderCard(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                    vertical: HoomiSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      buildQuickStatCard(
                        Icons.event_rounded,
                        l10n.subTrackerNextBilling,
                        fmtDate(sub.nextBilling),
                      ),
                      const SizedBox(width: HoomiSpacing.md),
                      buildQuickStatCard(
                        Icons.autorenew_rounded,
                        l10n.subTrackerAutoRenew,
                        sub.autoRenew ? 'Yes' : 'No',
                      ),
                    ],
                  ),
                ),
                if (isDesktop)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.sm,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: buildDetailsList()),
                        Expanded(flex: 2, child: buildInsightsBundle()),
                      ],
                    ),
                  )
                else ...[
                  buildDetailsList(),
                  buildInsightsBundle(),
                ],
                if (isOwner)
                  Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: _LifecycleActions(
                      status: status,
                      isSubmitting: isSubmitting,
                      onPause: () => _showPauseSheet(context),
                      onResume: () {
                        ref
                            .read(
                              subscriptionTrackerDetailControllerProvider(
                                subscriptionId,
                              ).notifier,
                            )
                            .resume()
                            .then((_) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      l10n.subTrackerResumedSuccess,
                                    ),
                                  ),
                                );
                              }
                            });
                      },
                      onCancel: () => _showCancelSheet(context, ref, l10n, sub),
                      onReactivate: () {
                        ref
                            .read(
                              subscriptionTrackerDetailControllerProvider(
                                subscriptionId,
                              ).notifier,
                            )
                            .reactivate()
                            .then((_) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      l10n.subTrackerReactivatedSuccess,
                                    ),
                                  ),
                                );
                              }
                            });
                      },
                    ),
                  ),
                const SizedBox(height: HoomiSpacing.xl2),
              ],
            );

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: SingleChildScrollView(child: content),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.inkMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: textTheme.titleSmall?.copyWith(
                color: colors.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LifecycleActions extends StatelessWidget {
  const _LifecycleActions({
    required this.status,
    required this.isSubmitting,
    required this.onPause,
    required this.onResume,
    required this.onCancel,
    required this.onReactivate,
  });

  final _SubscriptionStatus status;
  final bool isSubmitting;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onCancel;
  final VoidCallback onReactivate;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    const minSize = Size(double.infinity, 50);

    switch (status) {
      case _SubscriptionStatus.active:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.tonal(
              style: FilledButton.styleFrom(
                minimumSize: minSize,
                backgroundColor: colors.warning.withValues(alpha: 0.1),
                foregroundColor: colors.warning,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                ),
              ),
              onPressed: isSubmitting ? null : onPause,
              child: Text(
                l10n.subTrackerPause,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: minSize,
                foregroundColor: colors.danger,
                side: BorderSide(color: colors.danger.withValues(alpha: 0.5)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                ),
              ),
              onPressed: isSubmitting ? null : onCancel,
              child: Text(
                l10n.subTrackerCancel,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );

      case _SubscriptionStatus.paused:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: minSize,
                backgroundColor: colors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                ),
              ),
              onPressed: isSubmitting ? null : onResume,
              child: Text(
                l10n.subTrackerResume,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: minSize,
                foregroundColor: colors.danger,
                side: BorderSide(color: colors.danger.withValues(alpha: 0.5)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                ),
              ),
              onPressed: isSubmitting ? null : onCancel,
              child: Text(
                l10n.subTrackerCancel,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );

      case _SubscriptionStatus.cancelled:
        return FilledButton.tonal(
          style: FilledButton.styleFrom(
            minimumSize: minSize,
            backgroundColor: colors.primary.withValues(alpha: 0.1),
            foregroundColor: colors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            ),
          ),
          onPressed: isSubmitting ? null : onReactivate,
          child: Text(
            l10n.subTrackerReactivate,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        );
    }
  }
}
