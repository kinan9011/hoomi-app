import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/auth/is_owner_provider.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/utils/subscription_http_url.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../expenses/data/expense_quick_log.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/subscription_tracker_detail_controller.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/billing_cycle_badge.dart';
import 'widgets/category_badge.dart';
import 'widgets/insights_widgets.dart';
import 'widgets/pause_subscription_sheet.dart';
import 'widgets/subscription_list_enums.dart';
import 'widgets/subscription_row.dart';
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

/// "every month" under the hero price (`SubDetail`, `hoomi-details2.jsx:104`).
String _everyCycleText(AppLocalizations l10n, TrackedSubscriptionOut sub) {
  return switch (sub.billingCycle.toLowerCase()) {
    'weekly' => l10n.subsEveryWeek,
    'monthly' => l10n.subsEveryMonth,
    'quarterly' => l10n.subsEveryQuarter,
    'yearly' => l10n.subsEveryYear,
    _ => subscriptionCycleText(l10n, sub.billingCycle, sub.customDays),
  };
}

/// Subscription detail (`SubDetail`, `hoomi-details2.jsx:92`): hero with
/// price and cycle, next payment banner, facts, insights (renewal forecast,
/// payment health, documents, price history, activity) and the owner's
/// lifecycle bar (pause / resume, "I cancelled this" / reactivate).
///
/// Design-only, omitted (D8): the "Remind me N days before" toggle (no
/// reminder setting exists), "Paid so far" and the payments list (no
/// payment records are linked to a subscription).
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

  /// Loading / error / not-found keep a top bar with Back.
  Widget _stateScaffold(Widget child) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Column(
      children: [
        const GlassTopBar(leading: TopBarLeading.back, actions: []),
        Expanded(
          child: HoomiFoldAwarePane(child: SafeArea(top: false, child: child)),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(_provider);
    final sub = state.detail;

    if (state.status == SubscriptionTrackerDetailStatus.notFound) {
      return _stateScaffold(
        Center(
          child: SingleChildScrollView(
            child: EmptyStateView(
              icon: Icons.search_off_outlined,
              title: l10n.stFormNotFoundTitle,
              subtitle: l10n.stFormNotFoundBody,
              action: HButton(
                label: l10n.stFormBackToList,
                onPressed: () => context.go(Routes.subscriptionTrackerAll_),
              ),
            ),
          ),
        ),
      );
    }

    if (sub == null) {
      final failed = state.status == SubscriptionTrackerDetailStatus.failure;
      return _stateScaffold(
        failed
            ? ErrorView(
                message: l10n.subTrackerErrorDetail,
                retryLabel: l10n.retry,
                onRetry: () => ref.read(_provider.notifier).load(),
              )
            : LoadingView(message: l10n.subTrackerLoadingDetail),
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
    final insights = state.insights;

    final overflow = PopupMenuButton<_MenuAction>(
      tooltip: l10n.stFormMoreActions,
      icon: Icon(Icons.more_horiz_rounded, color: context.glass.ink),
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
      itemBuilder: (menuContext) => [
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
            color: Theme.of(menuContext).colorScheme.error,
          ),
        ],
      ],
    );

    final hero = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Hero(sub: sub),
        ?_banner(context, l10n, sub, lifecycle),
      ],
    );

    final body = <Widget>[
      SecTitle(title: l10n.subsDetailsSection),
      _FactsLayout(facts: _facts(context, l10n, sub, lifecycle, insights)),
      if (sub.notes.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: GlassCard(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.subTrackerNotes,
                  style: hText(
                    context,
                    13,
                    weight: FontWeight.w700,
                    color: context.glass.inkSoft,
                  ),
                ),
                const SizedBox(height: 6),
                Text(sub.notes, style: hText(context, 15, height: 1.4)),
              ],
            ),
          ),
        ),
      if (hasUrl)
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: HButton.tonal(
              icon: Icons.open_in_new_rounded,
              label: l10n.stFormOpenWebsite,
              onPressed: () => openSubscriptionLink(context, url),
            ),
          ),
        ),
      if (insights != null) ...[
        SecTitle(title: l10n.subTrackerInsightsLabel),
        _InsightsCard(
          sub: sub,
          insights: insights,
          onDocuments: () => _documents(context, isOwner),
        ),
        if (insights.priceHistory.isNotEmpty) ...[
          SecTitle(title: l10n.subTrackerPriceHistoryHeader),
          GlassCard(child: PriceHistoryList(events: insights.priceHistory)),
        ],
        if (insights.activity.isNotEmpty) ...[
          SecTitle(title: l10n.subTrackerActivityHeader),
          GlassCard(child: ActivityTimeline(events: insights.activity)),
        ],
      ],
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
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
        child: GlassScreen(
          bottomBar: false,
          onRefresh: () => ref.read(_provider.notifier).load(),
          top: GlassTopBar(
            leading: TopBarLeading.back,
            actions: [
              if (isOwner)
                HIconButton(
                  icon: Icons.edit_rounded,
                  label: l10n.subTrackerEditTooltip,
                  onPressed: isSubmitting
                      ? null
                      : () => context.push(
                          Routes.subscriptionTrackerEdit_(id: subscriptionId),
                        ),
                ),
              overflow,
            ],
          ),
          children: [
            if (isSubmitting)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: LinearProgressIndicator(minHeight: 2),
              ),
            DetailLayout(
              hero: Semantics(container: true, child: hero),
              body: [
                for (final child in body)
                  Semantics(container: true, child: child),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Next payment (design), or why there is none (paused / cancelled).
  Widget? _banner(
    BuildContext context,
    AppLocalizations l10n,
    TrackedSubscriptionOut sub,
    SubscriptionLifecycle lifecycle,
  ) {
    final method = sub.paymentMethod?.trim() ?? '';
    return switch (lifecycle) {
      SubscriptionLifecycle.active => HBanner(
        tone: subscriptionDaysUntil(sub.nextBilling) <= 7
            ? HTone.warn
            : HTone.info,
        icon: Icons.event_rounded,
        title: l10n.subsNextPayment(
          formatSubscriptionDate(context, sub.nextBilling),
        ),
        subtitle: method.isEmpty ? null : l10n.subsPaidFromBanner(method),
      ),
      SubscriptionLifecycle.paused => HBanner(
        tone: HTone.warn,
        icon: Icons.pause_circle_outline_rounded,
        title: sub.pausedUntil == null
            ? l10n.subTrackerStatusPaused
            : l10n.stFormPausedUntil(
                formatSubscriptionDate(context, sub.pausedUntil!),
              ),
      ),
      SubscriptionLifecycle.cancelled => null,
    };
  }

  List<HFact> _facts(
    BuildContext context,
    AppLocalizations l10n,
    TrackedSubscriptionOut sub,
    SubscriptionLifecycle lifecycle,
    SubscriptionDetailInsights? insights,
  ) {
    final annual = insights?.renewalForecast.annualizedAmount ?? 0;
    final yearly = annual > 0
        ? annual
        : subscriptionMonthlyAmount(
                sub.amount,
                sub.billingCycle,
                customDays: sub.customDays,
              ) *
              12;
    final method = sub.paymentMethod?.trim() ?? '';
    return [
      HFact(
        label: l10n.subsFactYearly,
        value: formatSubscriptionMoney(context, yearly, sub.currency),
        icon: Icons.calendar_today_rounded,
      ),
      if (method.isNotEmpty)
        HFact(
          label: l10n.subsFactPaidFrom,
          value: method,
          icon: Icons.account_balance_rounded,
        ),
      HFact(
        label: l10n.subsFactStarted,
        value: formatSubscriptionDate(context, sub.startedAt),
        icon: Icons.event_rounded,
      ),
      // Active subscriptions show the date in the banner.
      if (lifecycle != SubscriptionLifecycle.active)
        HFact(
          label: l10n.subTrackerNextBilling,
          value: formatSubscriptionDate(context, sub.nextBilling),
          icon: Icons.event_repeat_rounded,
        ),
      HFact(
        label: l10n.subTrackerCategory,
        value: subscriptionCategoryLabel(l10n, sub.category),
        icon: Icons.category_rounded,
      ),
      HFact(
        label: l10n.subTrackerAutoRenew,
        value: sub.autoRenew ? l10n.subTrackerYes : l10n.subTrackerNo,
        icon: Icons.autorenew_rounded,
      ),
      if (sub.contractDuration.isNotEmpty)
        HFact(
          label: l10n.subTrackerContractDuration,
          value: _contractLabel(sub.contractDuration, l10n),
          icon: Icons.description_rounded,
        ),
      if (sub.cancelBy != null)
        HFact(
          label: l10n.subTrackerCancelBy,
          value: formatSubscriptionDate(context, sub.cancelBy!),
          icon: Icons.event_busy_rounded,
        ),
    ];
  }

  static String _contractLabel(String duration, AppLocalizations l10n) {
    return switch (duration) {
      'monthly' => l10n.subTrackerCycleMonthly,
      'quarterly' => l10n.subTrackerCycleQuarterly,
      'yearly' => l10n.subTrackerCycleYearly,
      '2yr' => l10n.subTrackerContract2yr,
      '3yr' => l10n.subTrackerContract3yr,
      _ => duration,
    };
  }

  PopupMenuItem<_MenuAction> _menuItem(
    _MenuAction value,
    IconData icon,
    String label, {
    Color? color,
  }) {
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

// ─── Hero ─────────────────────────────────────────────────────────────────────

class _Hero extends StatelessWidget {
  const _Hero({required this.sub});

  final TrackedSubscriptionOut sub;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final lifecycle = subscriptionLifecycle(sub);
    final (tone, icon) = switch (lifecycle) {
      SubscriptionLifecycle.active => (HTone.ok, Icons.check_circle_rounded),
      SubscriptionLifecycle.paused => (
        HTone.warn,
        Icons.pause_circle_outline_rounded,
      ),
      SubscriptionLifecycle.cancelled => (HTone.danger, Icons.cancel_rounded),
    };
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          HThumb(
            icon: subscriptionCategoryIcon(sub.category),
            hue: HoomiModule.subscriptionTracker.hue,
            size: 72,
          ),
          const SizedBox(height: 14),
          Text(
            sub.name,
            textAlign: TextAlign.center,
            style: hText(context, 22, weight: FontWeight.w800),
          ),
          if (sub.provider.isNotEmpty)
            Text(
              sub.provider,
              textAlign: TextAlign.center,
              style: hText(context, 14.5, color: g.inkSoft),
            ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              formatSubscriptionMoney(context, sub.amount, sub.currency),
              maxLines: 1,
              style: hText(
                context,
                36,
                weight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),
          ),
          Text(
            _everyCycleText(l10n, sub),
            textAlign: TextAlign.center,
            style: hText(context, 15, color: g.inkSoft),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              HPill(
                tone: tone,
                icon: icon,
                label: subscriptionLifecycleLabel(l10n, lifecycle),
              ),
              CategoryBadge(category: sub.category),
            ],
          ),
        ],
      ),
    );
  }
}

/// [HFacts] tiles, or one full-width row per fact when two columns would
/// squeeze the labels (narrow phones, large text) — Pantry precedent.
class _FactsLayout extends StatelessWidget {
  const _FactsLayout({required this.facts});

  final List<HFact> facts;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return LayoutBuilder(
      builder: (context, constraints) {
        if ((constraints.maxWidth - 10) / 2 >= 120 * scale) {
          return HFacts(facts: facts);
        }
        final g = context.glass;
        return GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Column(
            children: [
              for (final (i, fact) in facts.indexed)
                MergeSemantics(
                  child: HRow(
                    divider: i > 0,
                    leading: Icon(fact.icon, color: g.inkSoft),
                    title: Text(fact.label),
                    subtitle: Text(
                      fact.value == null || fact.value!.isEmpty
                          ? '—'
                          : fact.value!,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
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
    final labelStyle = hText(
      context,
      13,
      weight: FontWeight.w700,
      color: context.glass.inkSoft,
    );
    return GlassCard(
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
        ],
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // "I cancelled this" (design): marks the subscription cancelled after a
    // confirmation; it can be reactivated later.
    final cancel = HButton.danger(
      full: true,
      icon: Icons.cancel_rounded,
      label: l10n.subsCancelledThis,
      onPressed: isSubmitting ? null : onCancel,
    );

    final Widget primary = switch (lifecycle) {
      SubscriptionLifecycle.active => HButton.tonal(
        full: true,
        icon: Icons.pause_rounded,
        label: l10n.subTrackerPause,
        onPressed: isSubmitting ? null : onPause,
      ),
      SubscriptionLifecycle.paused => HButton(
        full: true,
        icon: Icons.play_arrow_rounded,
        label: l10n.subTrackerResumeButton,
        onPressed: isSubmitting ? null : onResume,
      ),
      SubscriptionLifecycle.cancelled => HButton(
        full: true,
        icon: Icons.replay_rounded,
        label: l10n.subTrackerReactivateButton,
        onPressed: isSubmitting ? null : onReactivate,
      ),
    };

    if (lifecycle == SubscriptionLifecycle.cancelled) return primary;

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 480 || HoomiOneUi.isLargeText(context)) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [primary, const SizedBox(height: 8), cancel],
          );
        }
        return Row(
          children: [
            Expanded(child: primary),
            const SizedBox(width: 12),
            Expanded(child: cancel),
          ],
        );
      },
    );
  }
}
