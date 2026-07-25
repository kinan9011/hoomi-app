import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/ui/cached_staleness_pill.dart';
import '../data/reports_staleness_provider.dart';
import 'widgets/bom_report_card.dart';
import 'widgets/insurance_report_card.dart';
import 'widgets/label_sheet_card.dart';

/// Main reports screen — 3 report cards in a scrollable sliver layout.
///
/// No pull-to-refresh: all 3 reports are generated on-demand (per CONTEXT.md).
class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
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
    );
  }
}
