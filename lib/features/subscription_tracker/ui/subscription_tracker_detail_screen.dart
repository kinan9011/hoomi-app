import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/auth/is_owner_provider.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/utils/subscription_http_url.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/meta_chip.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../expenses/data/expense_quick_log.dart';
import '../data/subscription_tracker_detail_controller.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/billing_cycle_badge.dart';
import 'widgets/category_badge.dart';
import 'widgets/insights_widgets.dart';
import 'widgets/pause_subscription_sheet.dart';
import 'widgets/subscription_list_enums.dart';
import 'widgets/subscription_tracker_sheets.dart';

enum _MenuAction { logExpense, openWebsite, documents, delete }

/// Localized billing cycle, with the interval for custom cycles.
String subscriptionCycleText(
  AppLocalizations l10n,
  String cycle,
  int? customDays,
) {
  if (cycle == 'custom' && customDays != null && customDays > 0) {
    return l10n.stFormEveryDays(customDays);
  }
  return subscriptionCycleLabel(l10n, cycle);
}

class SubscriptionTrackerDetailScreen extends ConsumerWidget {
  const SubscriptionTrackerDetailScreen({
    super.key,
    required this.subscriptionId,
  });

  final String subscriptionId;

  AutoDisposeStateNotifierProvider<
    SubscriptionTrackerDetailController,
    SubscriptionTrackerDetailState
  >
  get _provider => subscriptionTrackerDetailControllerProvider(subscriptionId);

  // ─── Actions ─────────────────────────────────────────────────────────────────

  void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// Runs a lifecycle write and reports the outcome.
  Future<bool> _run(
    BuildContext context,
    WidgetRef ref,
    Future<bool> Function(SubscriptionTrackerDetailController c) action,
    String success,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(_provider.notifier);
    final ok = await action(notifier);
    if (!context.mounted) return ok;
    final error = ref.read(_provider).error;
    notifier.clearMutationFeedback();
    _snack(
      context,
      ok
          ? success
          : subscriptionWriteErrorMessage(
              l10n,
              error,
              l10n.subTrackerMutationError,
            ),
    );
    // A conflict means the status changed elsewhere: show the server's.
    if (error is ConflictException) notifier.reloadIfPresent();
    return ok;
  }

  Future<bool> _confirm(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required String destructiveLabel,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    var confirmed = false;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: icon,
        title: title,
        description: description,
        destructiveLabel: destructiveLabel,
        keepLabel: l10n.subTrackerDismiss,
        onConfirm: () => confirmed = true,
      ),
    );
    return confirmed;
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    TrackedSubscriptionOut sub,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirm(
      context,
      icon: Icons.delete_outline,
      title: l10n.subTrackerDeleteConfirmTitleParam(sub.name),
      description: l10n.subTrackerConfirmDelete,
      destructiveLabel: l10n.subTrackerDelete,
    );
    if (!confirmed || !context.mounted) return;
    final ok = await _run(
      context,
      ref,
      (c) => c.delete(),
      l10n.subTrackerDeletedSuccess,
    );
    if (!ok || !context.mounted) return;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.subscriptionTrackerAll_);
    }
  }

  Future<void> _cancel(
    BuildContext context,
    WidgetRef ref,
    TrackedSubscriptionOut sub,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirm(
      context,
      icon: Icons.cancel_outlined,
      title: l10n.subTrackerCancelConfirmTitleParam(sub.name),
      description: l10n.subTrackerCancelConfirmBody,
      destructiveLabel: l10n.subTrackerCancelConfirmCta,
    );
    if (!confirmed || !context.mounted) return;
    await _run(
      context,
      ref,
      (c) => c.cancel(),
      l10n.subTrackerCancelledSuccess,
    );
  }

  void _pause(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PauseSubscriptionSheet(subscriptionId: subscriptionId),
    );
  }

  void _documents(BuildContext context, bool canEdit) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => SubscriptionDocumentsSheet(
        subscriptionId: subscriptionId,
        canEdit: canEdit,
      ),
    );
  }

  // ─── Build ───────────────────────────────────────────────────────────────────

  PreferredSizeWidget _plainAppBar(AppLocalizations l10n) =>
      AppBar(title: Text(l10n.subTrackerDetailTitle));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(_provider);
    final sub = state.detail;

    if (state.status == SubscriptionTrackerDetailStatus.notFound) {
      return Scaffold(
        appBar: _plainAppBar(l10n),
        body: HoomiFoldAwarePane(
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: EmptyStateView(
                  icon: Icons.search_off_outlined,
                  title: l10n.stFormNotFoundTitle,
                  subtitle: l10n.stFormNotFoundBody,
                  action: FilledButton(
                    onPressed: () => context.go(Routes.subscriptionTrackerAll_),
                    child: Text(l10n.stFormBackToList),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    if (sub == null) {
      final failed = state.status == SubscriptionTrackerDetailStatus.failure;
      return Scaffold(
        appBar: _plainAppBar(l10n),
        body: HoomiFoldAwarePane(
          child: SafeArea(
            child: failed
                ? ErrorView(
                    message: l10n.subTrackerErrorDetail,
                    retryLabel: l10n.retry,
                    onRetry: () => ref.read(_provider.notifier).load(),
                  )
                : LoadingView(message: l10n.subTrackerLoadingDetail),
          ),
        ),
      );
    }

    final isSubmitting =
        state.mutationStatus ==
        SubscriptionTrackerDetailMutationStatus.submitting;
    final isOwner = ref.watch(isOwnerProvider).valueOrNull ?? false;
    final canLogExpense = ref
        .watch(usableModulesProvider)
        .contains(HoomiModule.expenses.id);
    final url = sub.url?.trim() ?? '';
    final hasUrl = url.isNotEmpty && SubscriptionHttpUrl.isValid(url);
    final lifecycle = subscriptionLifecycle(sub);

    return Scaffold(
      appBar: AppBar(
        title: Text(sub.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          if (isOwner)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.subTrackerEditTooltip,
              onPressed: isSubmitting
                  ? null
                  : () => context.push(
                      Routes.subscriptionTrackerEdit_(id: subscriptionId),
                    ),
            ),
          PopupMenuButton<_MenuAction>(
            tooltip: l10n.stFormMoreActions,
            icon: const Icon(Icons.more_vert),
            enabled: !isSubmitting,
            onSelected: (action) {
              switch (action) {
                case _MenuAction.logExpense:
                  context.push(
                    expenseCreateUri(amount: sub.amount, comment: sub.name),
                  );
                case _MenuAction.openWebsite:
                  openSubscriptionLink(context, url);
                case _MenuAction.documents:
                  _documents(context, isOwner);
                case _MenuAction.delete:
                  _delete(context, ref, sub);
              }
            },
            itemBuilder: (_) => [
              if (hasUrl)
                _menuItem(
                  _MenuAction.openWebsite,
                  Icons.open_in_new,
                  l10n.stFormOpenWebsite,
                ),
              _menuItem(
                _MenuAction.documents,
                Icons.description_outlined,
                l10n.subTrackerDocumentsHeader,
              ),
              if (canLogExpense)
                _menuItem(
                  _MenuAction.logExpense,
                  Icons.receipt_long_outlined,
                  l10n.subTrackerLogExpenseTooltip,
                ),
              if (isOwner) ...[
                const PopupMenuDivider(),
                _menuItem(
                  _MenuAction.delete,
                  Icons.delete_outline,
                  l10n.subTrackerDelete,
                  destructive: true,
                  context: context,
                ),
              ],
            ],
          ),
        ],
      ),
      bottomNavigationBar: isOwner
          ? HoomiFoldAwarePane(
              child: HoomiOneUiBottomActionBar(
                maxWidth: HoomiOneUi.detailMaxContentWidth,
                child: _LifecycleActions(
                  lifecycle: lifecycle,
                  isSubmitting: isSubmitting,
                  onPause: () => _pause(context),
                  onResume: () => _run(
                    context,
                    ref,
                    (c) => c.resume(),
                    l10n.subTrackerResumedSuccess,
                  ),
                  onCancel: () => _cancel(context, ref, sub),
                  onReactivate: () => _run(
                    context,
                    ref,
                    (c) => c.reactivate(),
                    l10n.subTrackerReactivatedSuccess,
                  ),
                ),
              ),
            )
          : null,
      body: HoomiFoldAwarePane(
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: () => ref.read(_provider.notifier).load(),
            child: HoomiOneUiResponsiveContent(
              maxWidth: HoomiOneUi.detailMaxContentWidth,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final wide =
                      constraints.maxWidth > 800 &&
                      !HoomiOneUi.isLargeText(context);
                  final details = _DetailsCard(
                    sub: sub,
                    hasUrl: hasUrl,
                    onOpenUrl: () => openSubscriptionLink(context, url),
                  );
                  final insights = state.insights == null
                      ? null
                      : _InsightsCard(
                          sub: sub,
                          insights: state.insights!,
                          onDocuments: () => _documents(context, isOwner),
                        );
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _HeaderCard(sub: sub),
                        const SizedBox(height: HoomiSpacing.md),
                        _QuickStats(sub: sub),
                        const SizedBox(height: HoomiSpacing.md),
                        if (wide && insights != null)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 3, child: details),
                              const SizedBox(width: HoomiSpacing.md),
                              Expanded(flex: 2, child: insights),
                            ],
                          )
                        else ...[
                          details,
                          if (insights != null) ...[
                            const SizedBox(height: HoomiSpacing.md),
                            insights,
                          ],
                        ],
                        const SizedBox(height: HoomiSpacing.xl2),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  PopupMenuItem<_MenuAction> _menuItem(
    _MenuAction value,
    IconData icon,
    String label, {
    bool destructive = false,
    BuildContext? context,
  }) {
    final color = destructive && context != null
        ? Theme.of(context).colorScheme.error
        : null;
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: HoomiSpacing.md),
          Flexible(
            child: Text(label, style: TextStyle(color: color)),
          ),
        ],
      ),
    );
  }
}

// ─── Cards ────────────────────────────────────────────────────────────────────

class _Card extends StatelessWidget {
  const _Card({required this.child, this.title});

  final Widget child;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      decoration: BoxDecoration(
        color: colors.bgRaised,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.ink,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
          child,
        ],
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.sub});

  final TrackedSubscriptionOut sub;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final lifecycle = subscriptionLifecycle(sub);
    final (fg, icon) = switch (lifecycle) {
      SubscriptionLifecycle.active => (
        colors.success,
        Icons.check_circle_outline,
      ),
      SubscriptionLifecycle.paused => (
        colors.warning,
        Icons.pause_circle_outline,
      ),
      SubscriptionLifecycle.cancelled => (colors.danger, Icons.cancel_outlined),
    };

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            sub.name,
            style: textTheme.headlineSmall?.copyWith(
              color: colors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (sub.provider.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              sub.provider,
              style: textTheme.titleSmall?.copyWith(color: colors.inkMuted),
            ),
          ],
          const SizedBox(height: HoomiSpacing.md),
          // Wrap, not Row: status, category and cycle never squeeze the name
          // into a one-letter-wide column at 320dp / large text.
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              HoomiStatusPill(
                label: subscriptionLifecycleLabel(l10n, lifecycle),
                icon: icon,
                foreground: fg,
                background: fg.withValues(alpha: 0.15),
              ),
              CategoryBadge(category: sub.category),
            ],
          ),
          const SizedBox(height: HoomiSpacing.lg),
          Wrap(
            spacing: HoomiSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              Text(
                formatSubscriptionMoney(context, sub.amount, sub.currency),
                style: textTheme.headlineMedium?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 4),
                child: Text(
                  '/ ${subscriptionCycleText(l10n, sub.billingCycle, sub.customDays)}',
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (lifecycle == SubscriptionLifecycle.paused &&
              sub.pausedUntil != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.stFormPausedUntil(
                formatSubscriptionDate(context, sub.pausedUntil!),
              ),
              style: textTheme.bodyMedium?.copyWith(color: colors.warning),
            ),
          ],
        ],
      ),
    );
  }
}

class _QuickStats extends StatelessWidget {
  const _QuickStats({required this.sub});

  final TrackedSubscriptionOut sub;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final next = _StatTile(
      icon: Icons.event_outlined,
      label: l10n.subTrackerNextBilling,
      value: formatSubscriptionDate(context, sub.nextBilling),
    );
    final renew = _StatTile(
      icon: Icons.autorenew_rounded,
      label: l10n.subTrackerAutoRenew,
      value: sub.autoRenew ? l10n.subTrackerYes : l10n.subTrackerNo,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 520 || HoomiOneUi.isLargeText(context)) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              next,
              const SizedBox(height: HoomiSpacing.md),
              renew,
            ],
          );
        }
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: next),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(child: renew),
            ],
          ),
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.bgRaised,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          border: Border.all(color: colors.hairlineSoft),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Icon(icon, color: colors.primary, size: 20),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: textTheme.titleSmall?.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({
    required this.sub,
    required this.hasUrl,
    required this.onOpenUrl,
  });

  final TrackedSubscriptionOut sub;
  final bool hasUrl;
  final VoidCallback onOpenUrl;

  String _contractLabel(String duration, AppLocalizations l10n) {
    return switch (duration) {
      'monthly' => l10n.subTrackerCycleMonthly,
      'quarterly' => l10n.subTrackerCycleQuarterly,
      'yearly' => l10n.subTrackerCycleYearly,
      '2yr' => l10n.subTrackerContract2yr,
      '3yr' => l10n.subTrackerContract3yr,
      _ => duration,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _Card(
      title: l10n.subTrackerDetailTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _InfoRow(
            label: l10n.subTrackerCategory,
            value: subscriptionCategoryLabel(l10n, sub.category),
          ),
          _InfoRow(
            label: l10n.subTrackerBillingCycle,
            value: subscriptionCycleText(
              l10n,
              sub.billingCycle,
              sub.customDays,
            ),
          ),
          _InfoRow(
            label: l10n.subTrackerStartedAt,
            value: formatSubscriptionDate(context, sub.startedAt),
          ),
          if (sub.paymentMethod?.isNotEmpty ?? false)
            _InfoRow(
              label: l10n.subTrackerPaymentMethod,
              value: sub.paymentMethod!,
            ),
          if (sub.contractDuration.isNotEmpty)
            _InfoRow(
              label: l10n.subTrackerContractDuration,
              value: _contractLabel(sub.contractDuration, l10n),
            ),
          if (sub.cancelBy != null)
            _InfoRow(
              label: l10n.subTrackerCancelBy,
              value: formatSubscriptionDate(context, sub.cancelBy!),
            ),
          if (sub.notes.isNotEmpty)
            _InfoRow(label: l10n.subTrackerNotes, value: sub.notes),
          if (hasUrl) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                onPressed: onOpenUrl,
                icon: const Icon(Icons.open_in_new),
                label: Text(l10n.stFormOpenWebsite),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InsightsCard extends StatelessWidget {
  const _InsightsCard({
    required this.sub,
    required this.insights,
    required this.onDocuments,
  });

  final TrackedSubscriptionOut sub;
  final SubscriptionDetailInsights insights;
  final VoidCallback onDocuments;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final labelStyle = Theme.of(
      context,
    ).textTheme.titleSmall?.copyWith(color: colors.inkMuted);
    return _Card(
      title: l10n.subTrackerInsightsLabel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RenewalForecastHeader(forecast: insights.renewalForecast),
          if (insights.cancelReminder != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            CancelReminderBanner(deadline: insights.cancelReminder),
          ],
          if (insights.paymentHealth.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.xs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(l10n.subTrackerPaymentHealthHeader, style: labelStyle),
                PaymentHealthPill(health: insights.paymentHealth),
              ],
            ),
          ],
          if (sub.tags.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            TagsChipRow(tags: sub.tags),
          ],
          const SizedBox(height: HoomiSpacing.md),
          DocumentsSummaryTile(summary: insights.documents, onTap: onDocuments),
          if (insights.priceHistory.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.lg),
            Text(l10n.subTrackerPriceHistoryHeader, style: labelStyle),
            const SizedBox(height: HoomiSpacing.sm),
            PriceHistoryList(events: insights.priceHistory),
          ],
          if (insights.activity.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.lg),
            Text(l10n.subTrackerActivityHeader, style: labelStyle),
            const SizedBox(height: HoomiSpacing.sm),
            ActivityTimeline(events: insights.activity),
          ],
        ],
      ),
    );
  }
}

/// Label/value row. Side by side when there is room; stacked on narrow
/// screens and with large text so neither half collapses to a few letters.
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final labelText = Text(
      label,
      style: textTheme.bodyMedium?.copyWith(
        color: colors.inkMuted,
        fontWeight: FontWeight.w500,
      ),
    );
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final stacked =
                constraints.maxWidth < 360 || HoomiOneUi.isLargeText(context);
            final valueText = Text(
              value,
              textAlign: stacked ? TextAlign.start : TextAlign.end,
              style: textTheme.titleSmall?.copyWith(
                color: colors.ink,
                fontWeight: FontWeight.w600,
              ),
            );
            if (stacked) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [labelText, const SizedBox(height: 2), valueText],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: labelText),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(flex: 3, child: valueText),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LifecycleActions extends StatelessWidget {
  const _LifecycleActions({
    required this.lifecycle,
    required this.isSubmitting,
    required this.onPause,
    required this.onResume,
    required this.onCancel,
    required this.onReactivate,
  });

  final SubscriptionLifecycle lifecycle;
  final bool isSubmitting;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onCancel;
  final VoidCallback onReactivate;

  Widget _label(String text) =>
      Text(text, textAlign: TextAlign.center, maxLines: 2);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    const minSize = Size(64, 48);

    final cancel = OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: minSize,
        foregroundColor: colors.danger,
        side: BorderSide(color: colors.danger.withValues(alpha: 0.5)),
      ),
      onPressed: isSubmitting ? null : onCancel,
      child: _label(l10n.subTrackerCancel),
    );

    final Widget primary = switch (lifecycle) {
      SubscriptionLifecycle.active => FilledButton.tonal(
        style: FilledButton.styleFrom(minimumSize: minSize),
        onPressed: isSubmitting ? null : onPause,
        child: _label(l10n.subTrackerPause),
      ),
      SubscriptionLifecycle.paused => FilledButton(
        style: FilledButton.styleFrom(minimumSize: minSize),
        onPressed: isSubmitting ? null : onResume,
        child: _label(l10n.subTrackerResumeButton),
      ),
      SubscriptionLifecycle.cancelled => FilledButton(
        style: FilledButton.styleFrom(minimumSize: minSize),
        onPressed: isSubmitting ? null : onReactivate,
        child: _label(l10n.subTrackerReactivateButton),
      ),
    };

    if (lifecycle == SubscriptionLifecycle.cancelled) return primary;

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 480 || HoomiOneUi.isLargeText(context)) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              primary,
              const SizedBox(height: HoomiSpacing.sm),
              cancel,
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: cancel),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(child: primary),
          ],
        );
      },
    );
  }
}
