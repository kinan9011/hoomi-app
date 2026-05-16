import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/bom_report_card.dart';
import 'widgets/insurance_report_card.dart';
import 'widgets/label_sheet_card.dart';

/// Main reports screen — 3 report cards in a responsive scrollable layout.
///
/// No pull-to-refresh: all 3 reports are generated on-demand (per CONTEXT.md).
/// LayoutBuilder drives horizontal padding across compact / medium / expanded.
class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportsTitle)),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final breakpoint = constraints.breakpoint;
            final hPad = switch (breakpoint) {
              LayoutBreakpoint.compact => HoomiSpacing.md,
              LayoutBreakpoint.medium => HoomiSpacing.lg,
              LayoutBreakpoint.expanded => HoomiSpacing.xl,
            };

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                hPad,
                HoomiSpacing.lg,
                hPad,
                HoomiSpacing.xl,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: breakpoint == LayoutBreakpoint.expanded
                        ? 1120
                        : double.infinity,
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InsuranceReportCard(),
                      SizedBox(height: HoomiSpacing.lg),
                      LabelSheetCard(),
                      SizedBox(height: HoomiSpacing.lg),
                      BomReportCard(),
                    ],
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
