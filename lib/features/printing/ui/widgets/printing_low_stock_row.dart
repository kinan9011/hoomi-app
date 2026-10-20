import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import 'printing_spool_card.dart';

/// Low-stock spool row for a `GlassList`: colour ring, name and the
/// remaining grams. Opens the spool when [onTap] is set.
class PrintingLowStockRow extends StatelessWidget {
  const PrintingLowStockRow({
    super.key,
    required this.spool,
    this.onTap,
    this.divider = false,
  });

  final SpoolOut spool;
  final VoidCallback? onTap;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return HRow(
      divider: divider,
      leading: PrintingSpoolRing(spool: spool, size: 46, discSize: 34),
      title: Text(spool.filament?.name ?? l10n.printingSpoolUnknownFilament),
      subtitle: Text(
        l10n.printingLowStockAmount(spool.weightRemaining.toStringAsFixed(0)),
      ),
      trailing: onTap == null
          ? null
          : Icon(Icons.chevron_right_rounded, color: g.inkMuted),
      onTap: onTap,
    );
  }
}
