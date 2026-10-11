// `/wardrobe/reports` — decision reports for the six supported verbs (Phase
// 4, task 8): keep, repair, sell, donate, replace, buy — confirmed exact
// set from reports.md, never owner-gated (informational for every
// authenticated group member). Read-only: no destructive action is ever
// offered from this screen (per the plan's anti-pattern guard against
// turning reports into destructive actions without confirmation — there is
// none here at all, by design).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_reports_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_planning_models.dart';
import '../items/wardrobe_item_format.dart';
import 'widgets/wardrobe_style_profile_card.dart';

class WardrobeReportsScreen extends ConsumerStatefulWidget {
  const WardrobeReportsScreen({super.key});

  @override
  ConsumerState<WardrobeReportsScreen> createState() =>
      _WardrobeReportsScreenState();
}

class _WardrobeReportsScreenState extends ConsumerState<WardrobeReportsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: kWardrobeReportVerbs.length,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _verbLabel(AppLocalizations l10n, String verb) => switch (verb) {
    'keep' => l10n.wardrobeReportVerbKeep,
    'repair' => l10n.wardrobeReportVerbRepair,
    'sell' => l10n.wardrobeReportVerbSell,
    'donate' => l10n.wardrobeReportVerbDonate,
    'replace' => l10n.wardrobeReportVerbReplace,
    'buy' => l10n.wardrobeReportVerbBuy,
    _ => formatWardrobeEnumValue(verb),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageItems;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.wardrobeReportsAction),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: [
            for (final verb in kWardrobeReportVerbs)
              Tab(text: _verbLabel(l10n, verb)),
          ],
        ),
      ),
      body: Column(
        children: [
          // Owner-only — the backend GET is owner-only too (style_profile.go).
          if (canManage)
            const Padding(
              padding: EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.md,
                HoomiSpacing.md,
                0,
              ),
              child: WardrobeStyleProfileCard(),
            ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                for (final verb in kWardrobeReportVerbs) _ReportTab(verb: verb),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportTab extends ConsumerWidget {
  const _ReportTab({required this.verb});

  final String verb;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final provider = wardrobeReportControllerProvider(verb);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    return switch (state.status) {
      WardrobeReportStatus.initial ||
      WardrobeReportStatus.loading => LoadingView(
        message: l10n.wardrobeReportsAction,
        semanticsLabel: l10n.wardrobeReportsAction,
      ),
      WardrobeReportStatus.failure => ErrorView(
        message: l10n.wardrobeReportsLoadError,
        retryLabel: l10n.retry,
        onRetry: controller.retry,
      ),
      WardrobeReportStatus.loaded => RefreshIndicator(
        onRefresh: controller.refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          children: [
            if (state.report != null)
              _CoverageCard(coverage: state.report!.coverage),
            const SizedBox(height: HoomiSpacing.md),
            if (state.report == null || state.report!.candidates.isEmpty)
              EmptyStateView(
                icon: Icons.check_circle_outline,
                title: l10n.wardrobeReportsEmptyTitle,
                subtitle: l10n.wardrobeReportsEmptyBody,
              )
            else
              for (final candidate in state.report!.candidates) ...[
                _CandidateCard(
                  candidate: candidate,
                  onTap: candidate.itemId.isEmpty
                      ? null
                      : () => context.push(
                          Routes.wardrobeItemDetail_(id: candidate.itemId),
                        ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
          ],
        ),
      ),
    };
  }
}

class _CoverageCard extends StatelessWidget {
  const _CoverageCard({required this.coverage});

  final WardrobeCoverage coverage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return HoomiCard(
      child: Wrap(
        spacing: HoomiSpacing.lg,
        runSpacing: HoomiSpacing.sm,
        children: [
          _Stat(
            label: l10n.wardrobeReportsCoverageWornAtLeastOnce,
            value: '${coverage.wornAtLeastOnce}',
          ),
          _Stat(
            label: l10n.wardrobeReportsCoverageNeverWorn,
            value: '${coverage.neverWorn}',
          ),
          _Stat(
            label: l10n.wardrobeReportsCoverageWearsLast30Days,
            value: '${coverage.wearsLast30Days}',
          ),
          _Stat(
            label: l10n.wardrobeReportsCoverageLoggedFraction,
            value: '${(coverage.loggedFraction * 100).round()}%',
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(color: colors.inkSoft),
        ),
      ],
    );
  }
}

class _CandidateCard extends StatelessWidget {
  const _CandidateCard({required this.candidate, required this.onTap});

  final WardrobeReportCandidate candidate;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final metric = candidate.metric;
    final costPerWear = candidate.costPerWearMinor;

    return HoomiCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.checkroom_outlined, color: colors.accent),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  candidate.name,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  candidate.reason,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkSoft,
                  ),
                ),
                Text(
                  metric ??
                      (costPerWear == null
                          ? l10n.wardrobeReportsNeverWorn
                          : l10n.wardrobeReportsCostPerWearValue(
                              (costPerWear / 100).toStringAsFixed(2),
                            )),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
