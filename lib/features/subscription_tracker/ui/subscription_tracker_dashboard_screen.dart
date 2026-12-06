import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../data/subscription_tracker_repository.dart';
import '../data/subscription_tracker_stats_provider.dart';
import '../data/subscription_tracker_sync.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/spend_breakdown_chart.dart';
import 'widgets/subscription_list_enums.dart';
import 'widgets/subscription_row.dart';

/// Active (not cancelled) subscriptions for the root's "All subscriptions"
/// rows, soonest payment first. Separate from the list controller, which
/// keeps the `/all` screen's search and filters.
final subscriptionTrackerRootListProvider =
    FutureProvider.autoDispose<List<TrackedSubscriptionOut>>((ref) async {
      watchSubscriptionTrackerChanges(ref);
      final all = await ref
          .watch(subscriptionTrackerRepositoryProvider)
          .fetchAllSubscriptions(
            query: const SubscriptionListQuery(active: true),
          );
      return [
        for (final s in all)
          if (s.cancelledAt == null) s,
      ]..sort((a, b) => a.nextBilling.compareTo(b.nextBilling));
    });

/// Subscriptions branch root (`SubscriptionsScreen`,
/// `hoomi-screens3.jsx:123`): title, "You pay about" hero, renewing soon,
/// all subscriptions, spend by category and the module's tool links.
///
/// The shell draws the top bar with the menu button (manifest `show_drawer:
/// true`), so the links sit under the title (Pantry precedent).
class SubscriptionTrackerDashboardScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerDashboardScreen({super.key});

  @override
  ConsumerState<SubscriptionTrackerDashboardScreen> createState() =>
      _SubscriptionTrackerDashboardScreenState();
}

class _SubscriptionTrackerDashboardScreenState
    extends ConsumerState<SubscriptionTrackerDashboardScreen> {
  Future<void>? _refreshInFlight;

  Future<void> _handleRefresh() {
    return _refreshInFlight ??= _performRefresh().whenComplete(() {
      _refreshInFlight = null;
    });
  }

  Future<void> _performRefresh() async {
    ref.invalidate(subscriptionTrackerStatsProvider);
    ref.invalidate(subscriptionTrackerUpcomingProvider);
    ref.invalidate(subscriptionTrackerRootListProvider);
    ref.invalidate(subscriptionTrackerListControllerProvider);

    await Future.wait<void>([
      _settle(ref.read(subscriptionTrackerStatsProvider.future)),
      _settle(ref.read(subscriptionTrackerUpcomingProvider.future)),
      _settle(ref.read(subscriptionTrackerRootListProvider.future)),
    ]);
  }

  /// Errors stay in the provider state and render as a localized message.
  Future<void> _settle<T>(Future<T> future) async {
    try {
      await future;
    } catch (_) {}
  }

  void _openCreate() => context.push(Routes.subscriptionTrackerCreate_);
  void _openAll() => context.push(Routes.subscriptionTrackerAll_);
  void _openExpenses() => context.push(Routes.subscriptionTrackerExpenses_);
  void _openBudgets() => context.push(Routes.subscriptionTrackerBudgets_);
  void _openImport() => context.push(Routes.subscriptionTrackerImport_);

  /// `/subscription-tracker/calendar` only redirects back to this root (the
  /// module's own calendar is shelved); renewals live in the core calendar.
  void _openCalendar() => openModuleRoute(context, Routes.calendar_);

  void _openDetail(String id) =>
      context.push(Routes.subscriptionTrackerDetail_(id: id));

  @override
  Widget build(BuildContext context) {
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final upcomingAsync = ref.watch(subscriptionTrackerUpcomingProvider);
    final listAsync = ref.watch(subscriptionTrackerRootListProvider);
    final l10n = AppLocalizations.of(context)!;

    final stats = statsAsync.asData?.value;
    final upcoming = upcomingAsync.asData?.value;
    final isInitialLoading =
        stats == null &&
        upcoming == null &&
        (statsAsync.isLoading || upcomingAsync.isLoading);
    final hasCompleteFailure =
        stats == null &&
        upcoming == null &&
        (statsAsync.hasError || upcomingAsync.hasError) &&
        !isInitialLoading;
    final hasPartialFailure =
        (statsAsync.hasError && stats == null) ||
        (upcomingAsync.hasError && upcoming == null);
    final isFirstRun =
        stats != null &&
        upcoming != null &&
        stats.activeCount == 0 &&
        stats.cancelledCount == 0 &&
        upcoming.isEmpty;

    final List<Widget> body;
    if (isInitialLoading) {
      body = [
        Semantics(
          label: l10n.subscriptionsLoading,
          liveRegion: true,
          child: const _Skeleton(),
        ),
      ];
    } else if (hasCompleteFailure) {
      body = [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: ErrorView(
            message: l10n.subscriptionsErrorRefresh,
            retryLabel: l10n.subscriptionsRefresh,
            onRetry: _handleRefresh,
          ),
        ),
      ];
    } else if (isFirstRun) {
      body = [
        EmptyStateView(
          icon: Icons.receipt_long_rounded,
          title: l10n.subscriptionsEmptyTitle,
          subtitle: l10n.stListDashboardEmptyBody,
          action: Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              HButton(
                icon: Icons.add_rounded,
                label: l10n.subscriptionsAdd,
                onPressed: _openCreate,
              ),
              HButton.tonal(
                icon: Icons.file_upload_outlined,
                label: l10n.subTrackerImportTitle,
                onPressed: _openImport,
              ),
            ],
          ),
        ),
      ];
    } else {
      body = _content(
        context,
        l10n,
        stats: stats,
        statsLoading: statsAsync.isLoading,
        upcomingAsync: upcomingAsync,
        listAsync: listAsync,
        partialFailure: hasPartialFailure,
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: isFirstRun || isInitialLoading
          ? null
          : HFab(label: l10n.subscriptionsAdd, onPressed: _openCreate),
      body: GlassScreen(
        onRefresh: _handleRefresh,
        children: [
          _header(context, l10n, stats),
          // Room for the FAB under the last section.
          ...body,
          const SizedBox(height: 72),
        ],
      ),
    );
  }

  Widget _header(
    BuildContext context,
    AppLocalizations l10n,
    SubscriptionTrackerStats? stats,
  ) {
    final narrowLarge =
        MediaQuery.sizeOf(context).width < 400 &&
        MediaQuery.textScalerOf(context).scale(1) > 1.3;
    // Renewals live in the core calendar: no link when it isn't usable.
    final calendarUsable = ref
        .watch(usableModulesProvider)
        .contains(HoomiModule.calendar.id);
    final links = [
      (Icons.view_list_rounded, l10n.subscriptionsAll, _openAll),
      if (calendarUsable)
        (
          Icons.calendar_month_rounded,
          l10n.subTrackerCalendarTitle,
          _openCalendar,
        ),
      (Icons.savings_rounded, l10n.subTrackerBudgetsTitle, _openBudgets),
      (Icons.file_upload_outlined, l10n.subTrackerImportTitle, _openImport),
      (Icons.query_stats_rounded, l10n.subscriptionsExpenses, _openExpenses),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The 30 px title breaks long words at 320 px / 2x text: cap its
        // scale and drop the icon on narrow phones (Pantry precedent).
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.4,
          child: BigTitle(
            title: l10n.subscriptionsTitle,
            subtitle: stats == null
                ? l10n.subscriptionsDashboardSubtitle
                : l10n.subsRegularPayments(stats.activeCount),
            module: narrowLarge ? null : HoomiModule.subscriptionTracker,
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (icon, label, onTap) in links)
              // 48: the module's a11y matrix checks Android's 48 dp targets.
              HIconButton(icon: icon, label: label, size: 48, onPressed: onTap),
          ],
        ),
      ],
    );
  }

  List<Widget> _content(
    BuildContext context,
    AppLocalizations l10n, {
    required SubscriptionTrackerStats? stats,
    required bool statsLoading,
    required AsyncValue<List<TrackedSubscriptionOut>> upcomingAsync,
    required AsyncValue<List<TrackedSubscriptionOut>> listAsync,
    required bool partialFailure,
  }) {
    // The server sends the next 7 days; the cut-off is re-checked here so
    // the section never shows a later payment.
    final soon = [
      for (final s in upcomingAsync.asData?.value ?? const [])
        if (subscriptionDaysUntil(s.nextBilling) <= 7) s,
    ]..sort((a, b) => a.nextBilling.compareTo(b.nextBilling));
    final soonIds = {for (final s in soon) s.id};

    final renewing = <Widget>[
      SecTitle(title: l10n.stListRenewingSoon),
      if (upcomingAsync.hasValue)
        soon.isEmpty
            ? _quietCard(
                context,
                icon: Icons.event_available_rounded,
                title: l10n.subscriptionsNoUpcomingTitle,
                subtitle: l10n.subscriptionsNoUpcomingSubtitle,
              )
            : Semantics(
                container: true,
                label: l10n.subscriptionsUpcomingSemantics,
                child: GlassList(
                  children: [
                    for (final (i, s) in soon.indexed)
                      SubscriptionRow(
                        key: ValueKey('soon-${s.id}'),
                        subscription: s,
                        soon: true,
                        divider: i > 0,
                        onTap: () => _openDetail(s.id),
                      ),
                  ],
                ),
              )
      else if (upcomingAsync.isLoading)
        const _SkeletonBlock(height: 120)
      else
        GlassCard(
          child: ErrorView(
            message: l10n.subscriptionsErrorRefresh,
            onRetry: _handleRefresh,
          ),
        ),
    ];

    final rest = [
      for (final s in listAsync.asData?.value ?? const [])
        if (!soonIds.contains(s.id)) s,
    ];
    final all = <Widget>[
      if (listAsync.hasValue && rest.isNotEmpty) ...[
        SecTitle(
          title: l10n.subscriptionsAll,
          actionLabel: l10n.subscriptionsViewAll,
          onAction: _openAll,
        ),
        GlassList(
          children: [
            for (final (i, s) in rest.indexed)
              SubscriptionRow(
                key: ValueKey(s.id),
                subscription: s,
                divider: i > 0,
                onTap: () => _openDetail(s.id),
              ),
          ],
        ),
      ] else if (listAsync.isLoading) ...[
        SecTitle(title: l10n.subscriptionsAll),
        const _SkeletonBlock(height: 160),
      ] else if (listAsync.hasError) ...[
        SecTitle(
          title: l10n.subscriptionsAll,
          actionLabel: l10n.subscriptionsViewAll,
          onAction: _openAll,
        ),
        GlassCard(
          child: ErrorView(
            message: l10n.subscriptionsErrorRefresh,
            onRetry: _handleRefresh,
          ),
        ),
      ],
    ];

    final category = <Widget>[
      if (stats != null && stats.byCategory.any((c) => c.monthlyTotal > 0)) ...[
        SecTitle(title: l10n.subscriptionsSpendByCategory),
        Semantics(
          container: true,
          label: l10n.subscriptionsSpendChartSemantics,
          child: GlassCard(
            child: SpendBreakdownChart(breakdown: stats.byCategory),
          ),
        ),
      ] else if (statsLoading) ...[
        const SizedBox(height: 16),
        const _SkeletonBlock(height: 120),
      ],
    ];

    final wide =
        context.isExpanded && MediaQuery.textScalerOf(context).scale(1) <= 1.3;
    return [
      if (partialFailure)
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: HoomiInlineErrorBanner(
            message: l10n.subscriptionsErrorRefresh,
            retryLabel: l10n.subscriptionsRefresh,
            onRetry: _handleRefresh,
          ),
        ),
      if (stats != null && stats.primaryCurrency != null)
        Padding(
          padding: const EdgeInsets.only(top: 18),
          child: _MonthlyHero(stats: stats),
        )
      else if (statsLoading)
        const Padding(
          padding: EdgeInsets.only(top: 18),
          child: _SkeletonBlock(height: 120),
        ),
      if (wide && category.isNotEmpty)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [...renewing, ...all],
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: category,
              ),
            ),
          ],
        )
      else ...[
        ...renewing,
        ...all,
        ...category,
      ],
    ];
  }

  Widget _quietCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final g = context.glass;
    return GlassCard(
      child: Row(
        children: [
          Icon(icon, color: g.inkSoft),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: hText(context, 15.5, weight: FontWeight.w800),
                ),
                Text(subtitle, style: hText(context, 13.5, color: g.inkSoft)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "You pay about €x a month / That's about €y a year." Totals are the
/// server's, normalised to a month per cycle (weekly, quarterly, yearly and
/// custom), in the primary currency; other currencies are listed below,
/// never converted.
class _MonthlyHero extends StatelessWidget {
  const _MonthlyHero({required this.stats});

  final SubscriptionTrackerStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final currency = stats.primaryCurrency!;
    final monthly = formatSubscriptionMoney(
      context,
      stats.monthlyTotal,
      currency,
    );
    final yearly = formatSubscriptionMoney(
      context,
      stats.yearlyTotal,
      currency,
    );
    final others = [
      for (final total in stats.byCurrency)
        if (total.currency.toUpperCase() != currency.toUpperCase())
          formatSubscriptionMoney(context, total.monthlyTotal, total.currency),
    ];
    final lead = l10n.subsHeroLead;
    final perMonth = l10n.subsPerMonth;
    final year = l10n.subsHeroYearly(yearly);

    return Semantics(
      container: true,
      label: [
        l10n.subscriptionsOverviewSemantics,
        '$lead $monthly $perMonth',
        year,
        if (others.isNotEmpty)
          '${l10n.subscriptionsMonthlyTotalsByCurrency}: ${others.join(', ')}',
      ].join('. '),
      excludeSemantics: true,
      child: GlassCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              lead,
              style: hText(
                context,
                14.5,
                weight: FontWeight.w700,
                color: g.inkSoft,
              ),
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: monthly),
                  TextSpan(
                    text: ' $perMonth',
                    style: hText(
                      context,
                      17,
                      weight: FontWeight.w700,
                      color: g.inkSoft,
                    ),
                  ),
                ],
              ),
              style: hText(
                context,
                38,
                weight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 4),
            Text(year, style: hText(context, 14.5, color: g.inkSoft)),
            if (others.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                l10n.subscriptionsMonthlyTotalsByCurrency,
                style: hText(
                  context,
                  13,
                  weight: FontWeight.w700,
                  color: g.inkSoft,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final label in others)
                    HPill(
                      tone: HTone.info,
                      icon: Icons.payments_outlined,
                      label: label,
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SkeletonBlock extends StatelessWidget {
  const _SkeletonBlock({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: GlassCard(
        flat: true,
        padding: EdgeInsets.zero,
        child: SizedBox(height: height),
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 18),
        _SkeletonBlock(height: 120),
        SizedBox(height: 26),
        _SkeletonBlock(height: 140),
        SizedBox(height: 26),
        _SkeletonBlock(height: 200),
      ],
    );
  }
}
