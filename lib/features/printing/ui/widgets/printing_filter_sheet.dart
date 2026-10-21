import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'printing_list_enums.dart';

/// Type and stock filter for spools (the sheet body; open it with [show]).
class PrintingFilterSheet extends StatefulWidget {
  const PrintingFilterSheet({
    super.key,
    required this.initialType,
    required this.initialStock,
    required this.onApply,
  });

  final PrintingFilterType initialType;
  final PrintingStockFilter initialStock;
  final void Function(PrintingFilterType type, PrintingStockFilter stock)
  onApply;

  /// Opens the filter in a glass sheet (a dialog from 900 px).
  static Future<void> show(
    BuildContext context, {
    required PrintingFilterType initialType,
    required PrintingStockFilter initialStock,
    required void Function(PrintingFilterType type, PrintingStockFilter stock)
    onApply,
  }) => showGlassSheet<void>(
    context,
    title: AppLocalizations.of(context)!.filter,
    builder: (_) => PrintingFilterSheet(
      initialType: initialType,
      initialStock: initialStock,
      onApply: onApply,
    ),
  );

  @override
  State<PrintingFilterSheet> createState() => _PrintingFilterSheetState();
}

class _PrintingFilterSheetState extends State<PrintingFilterSheet> {
  late PrintingFilterType _type;
  late PrintingStockFilter _stock;

  @override
  void initState() {
    super.initState();
    _type = widget.initialType;
    _stock = widget.initialStock;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final labelStyle = hText(
      context,
      13,
      weight: FontWeight.w700,
      color: g.inkMuted,
    );

    // The title and close button are drawn by the glass sheet ([show]).
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.printingFilamentType, style: labelStyle), // "Type"
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: 4,
          children: [
            for (final t in PrintingFilterType.values)
              HChip(
                label: _labelForType(t, l10n),
                selected: t == _type,
                onTap: () => setState(() => _type = t),
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.lg),
        Text(l10n.printingInventoryStatLow, style: labelStyle), // "Low stock"
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: 4,
          children: [
            for (final st in PrintingStockFilter.values)
              HChip(
                label: _labelForStock(st, l10n),
                selected: st == _stock,
                onTap: () => setState(() => _stock = st),
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.lg),
        HButton(
          full: true,
          label: l10n.apply,
          onPressed: () {
            widget.onApply(_type, _stock);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }

  String _labelForType(PrintingFilterType type, AppLocalizations l10n) {
    switch (type) {
      case PrintingFilterType.all:
        return l10n.printingInventoryChipAll;
      case PrintingFilterType.spools:
        return l10n.printingInventoryChipSpools;
      case PrintingFilterType.bottles:
        return l10n.printingInventoryChipBottles;
    }
  }

  String _labelForStock(PrintingStockFilter stock, AppLocalizations l10n) {
    switch (stock) {
      case PrintingStockFilter.all:
        return l10n.printingInventoryChipAll;
      case PrintingStockFilter.low:
        return l10n.printingInventoryChipLow;
    }
  }
}
