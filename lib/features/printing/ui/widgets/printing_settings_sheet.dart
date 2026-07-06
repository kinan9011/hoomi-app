import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Modal bottom sheet exposing the two Printing settings entry points.
///
/// Both entries push a dedicated screen; the sheet just navigates and closes
/// itself so the back-stack ends with the destination screen on top.
Future<void> showPrintingSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => const PrintingSettingsSheet(),
  );
}

class PrintingSettingsSheet extends StatelessWidget {
  const PrintingSettingsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          0,
          HoomiSpacing.xs,
          0,
          HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.xs,
                HoomiSpacing.md,
                HoomiSpacing.md,
              ),
              child: Text(
                l10n.printingSettingsSheetTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.tune),
              title: Text(l10n.printingSettingsSheetSettingsEntry),
              onTap: () {
                Navigator.of(context).pop();
                context.push(AppRoutes.printingSettings);
              },
            ),
            ListTile(
              leading: const Icon(Icons.dashboard_customize_outlined),
              title: Text(l10n.printingSettingsSheetDashboardEntry),
              onTap: () {
                Navigator.of(context).pop();
                context.push(AppRoutes.printingDashboardConfig);
              },
            ),
            ListTile(
              leading: const Icon(Icons.backup_outlined),
              title: Text(l10n.printingBackupSettingsSheetEntry),
              onTap: () {
                Navigator.of(context).pop();
                context.push(AppRoutes.printingBackup);
              },
            ),
          ],
        ),
      ),
    );
  }
}