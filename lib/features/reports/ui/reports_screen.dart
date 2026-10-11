import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/data/analytics_controller.dart';
import '../../dashboard/ui/cached_staleness_pill.dart';
import '../data/reports_staleness_provider.dart';
import 'widgets/bom_report_card.dart';
import 'widgets/insurance_report_card.dart';
import 'widgets/label_sheet_card.dart';
import 'widgets/reports_insights_section.dart';
import '../../../core/routing/adaptive_shell.dart';

/// Main reports screen: item-value insights (Wave 3, moved here from the
/// dashboard) above the 3 on-demand export cards.
///
/// Pull-to-refresh only affects the insights section — the BOM/insurance/
/// label cards are generated on demand via their own buttons (per
/// CONTEXT.md), not on a refresh gesture.
class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () =>
              ref.read(analyticsControllerProvider.notifier).refresh(),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverAppBar(
                pinned: true,
                leading: shellLeading(context),
                backgroundColor: colors.surface,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                title: Text(
                  l10n.reportsTitle,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: colors.ink,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: CachedStalenessPill(
                  lastFetchedAtProvider: reportsStalenessProvider,
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const ReportsInsightsSection(),
                    const SizedBox(height: HoomiSpacing.xl),
                    const BomReportCard(),
                    const SizedBox(height: HoomiSpacing.md),
                    const InsuranceReportCard(),
                    const SizedBox(height: HoomiSpacing.md),
                    const LabelSheetCard(),
                    const SizedBox(height: HoomiSpacing.xl),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
