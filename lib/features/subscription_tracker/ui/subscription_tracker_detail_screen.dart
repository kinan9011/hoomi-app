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
import '../../../core/widgets/section_header.dart';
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

    // ─── State guards ─────────────────────────────────────────────────────────

    if (state.status == SubscriptionTrackerDetailStatus.loading &&
        state.detail == null) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: LoadingView(message: l10n.subTrackerLoadingDetail),
        ),
      );
    }

    if (state.status == SubscriptionTrackerDetailStatus.failure &&
        state.detail == null) {
      return Scaffold(
        appBar: AppBar(),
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
        appBar: AppBar(),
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

    // ─── Component builders ───────────────────────────────────────────────────

    final statusBanner = Semantics(
      label: 'Status: $statusLabel',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        color: bannerColor,
        child: Row(
          children: [
            Icon(statusIcon, color: bannerTextColor, size: 18),
            const SizedBox(width: HoomiSpacing.sm),
            Text(
              statusLabel,
              style: TextStyle(
                color: bannerTextColor,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );

    final insightsBundle = state.insights != null
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RenewalForecastHeader(forecast: state.insights!.renewalForecast),
              CancelReminderBanner(deadline: state.insights!.cancelReminder),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.xs,
                ),
                child: Row(
                  children: [
                    Text(
                      l10n.subTrackerPaymentHealthHeader,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    PaymentHealthPill(health: state.insights!.paymentHealth),
                  ],
                ),
              ),
              TagsChipRow(tags: sub.tags),
              DocumentsSummaryTile(
                summary: state.insights!.documents,
                onTap: () => showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => SubscriptionDocumentsSheet(
                    subscriptionId: subscriptionId,
                  ),
                ),
              ),
              if (state.insights!.priceHistory.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ),
                  child: Text(
                    l10n.subTrackerPriceHistoryHeader,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                PriceHistoryList(events: state.insights!.priceHistory),
              ],
              if (state.insights!.activity.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.md),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ),
                  child: Text(
                    l10n.subTrackerActivityHeader,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                ActivityTimeline(events: state.insights!.activity),
              ],
              const SizedBox(height: HoomiSpacing.md),
            ],
          )
        : const SizedBox.shrink();

    final infoSection = Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(label: l10n.subTrackerModule),
          _InfoRow(label: l10n.subTrackerAmount, value: amountFormatted),
          _InfoRow(
            label: l10n.subTrackerBillingCycle,
            value: _cycleLabel(sub.billingCycle, l10n),
          ),
          _InfoRow(label: l10n.subTrackerCategory, value: sub.category),
          if (sub.provider.isNotEmpty)
            _InfoRow(label: l10n.subTrackerProvider, value: sub.provider),
          _InfoRow(
            label: l10n.subTrackerNextBilling,
            value: fmtDate(sub.nextBilling),
          ),
          _InfoRow(
            label: l10n.subTrackerStartedAt,
            value: fmtDate(sub.startedAt),
          ),
          _InfoRow(
            label: l10n.subTrackerAutoRenew,
            value: sub.autoRenew ? 'Yes' : 'No',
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

          const SizedBox(height: HoomiSpacing.lg),

          // ─── Lifecycle actions (D-02) ─────────────────────────────
          if (isOwner) ...[
            SectionHeader(label: l10n.subTrackerActionsHeader),
            const SizedBox(height: HoomiSpacing.sm),
            _LifecycleActions(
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
                            content: Text(l10n.subTrackerResumedSuccess),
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
                            content: Text(l10n.subTrackerReactivatedSuccess),
                          ),
                        );
                      }
                    });
              },
            ),
          ],

          const SizedBox(height: HoomiSpacing.xl2),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(sub.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        backgroundColor: colors.bgRaised,
        actions: [
          if (isOwner)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.subTrackerEditTooltip,
              onPressed: () => context.push(
                Routes.subscriptionTrackerEdit_(id: subscriptionId),
              ),
            ),
          if (isOwner)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.subTrackerDeleteTooltip,
              onPressed: isSubmitting
                  ? null
                  : () => _showDeleteSheet(context, ref, l10n, sub),
            ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        statusBanner,
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: HoomiSpacing.md,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 3, child: infoSection),
                              const SizedBox(width: HoomiSpacing.xl2),
                              Expanded(flex: 2, child: insightsBundle),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: SingleChildScrollView(
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [statusBanner, insightsBundle, infoSection],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─── Info row ──────────────────────────────────────────────────────────────────

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: textTheme.bodyMedium?.copyWith(color: colors.ink),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Lifecycle actions (D-02) ─────────────────────────────────────────────────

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
    const minSize = Size(double.infinity, 44);

    switch (status) {
      case _SubscriptionStatus.active:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OutlinedButton(
              style: OutlinedButton.styleFrom(minimumSize: minSize),
              onPressed: isSubmitting ? null : onPause,
              child: Text(l10n.subTrackerPause),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: minSize,
                foregroundColor: colors.danger,
                side: BorderSide(color: colors.danger),
              ),
              onPressed: isSubmitting ? null : onCancel,
              child: Text(l10n.subTrackerCancel),
            ),
          ],
        );

      case _SubscriptionStatus.paused:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: minSize),
              onPressed: isSubmitting ? null : onResume,
              child: Text(l10n.subTrackerResume),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: minSize,
                foregroundColor: colors.danger,
                side: BorderSide(color: colors.danger),
              ),
              onPressed: isSubmitting ? null : onCancel,
              child: Text(l10n.subTrackerCancel),
            ),
          ],
        );

      case _SubscriptionStatus.cancelled:
        return FilledButton(
          style: FilledButton.styleFrom(minimumSize: minSize),
          onPressed: isSubmitting ? null : onReactivate,
          child: Text(l10n.subTrackerReactivate),
        );
    }
  }
}
