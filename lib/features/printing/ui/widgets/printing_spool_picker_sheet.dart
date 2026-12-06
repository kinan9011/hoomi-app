import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../data/printing_spools_controller.dart';
import '../../models/printing_models.dart';

/// "PLA Black · #LOT42" — the bare UUID only as a last resort.
String printingSpoolLabel(SpoolOut s) {
  final parts = [
    if (s.filament?.name.isNotEmpty == true) s.filament!.name,
    if (s.lotNumber?.isNotEmpty == true) '#${s.lotNumber}',
  ];
  return parts.isEmpty ? s.id : parts.join(' · ');
}

/// Picks one of the group's non-archived spools.
///
/// Returns null when dismissed. With [allowClear] a "no spool" row is shown;
/// choosing it returns a record whose `spool` is null.
Future<({SpoolOut? spool})?> showPrintingSpoolPickerSheet(
  BuildContext context,
  WidgetRef ref, {
  String? currentId,
  bool allowClear = false,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final notifier = ref.read(printingSpoolsControllerProvider.notifier);
  final initial = ref.read(printingSpoolsControllerProvider);
  if (initial.allSpools.isEmpty &&
      initial.status != PrintingSpoolsStatus.loaded) {
    await notifier.refresh();
  }
  if (!context.mounted) return null;
  final spools = ref
      .read(printingSpoolsControllerProvider)
      .allSpools
      .where((s) => !s.archived)
      .toList(growable: false);

  return showGlassSheet<({SpoolOut? spool})>(
    context,
    title: l10n.printingPrinterPickSpool,
    builder: (ctx) {
      if (spools.isEmpty && !allowClear) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Text(l10n.printingPrinterNoSpoolsAvailable),
        );
      }
      return GlassList(
        children: [
          if (allowClear)
            HRow(
              leading: HThumb(
                icon: Icons.link_off_rounded,
                hue: HoomiModule.printing.hue,
                size: 40,
              ),
              title: Text(l10n.printingSpoolPickerClear),
              trailing: currentId == null
                  ? Icon(Icons.check_rounded, color: ctx.glass.accent)
                  : null,
              onTap: () => Navigator.of(ctx).pop((spool: null)),
            ),
          for (var i = 0; i < spools.length; i++)
            HRow(
              divider: allowClear || i > 0,
              leading: HThumb(
                icon: Icons.album_outlined,
                hue: HoomiModule.printing.hue,
                size: 40,
              ),
              title: Text(
                printingSpoolLabel(spools[i]),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: spools[i].id == currentId
                  ? Icon(Icons.check_rounded, color: ctx.glass.accent)
                  : null,
              onTap: () => Navigator.of(ctx).pop((spool: spools[i])),
            ),
        ],
      );
    },
  );
}
