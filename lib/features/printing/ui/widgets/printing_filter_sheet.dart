import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'printing_list_enums.dart';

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
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.filter,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.printingFilamentType, // "Type"
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colors.inkMuted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.sm,
                      children: PrintingFilterType.values.map((t) {
                        final isSelected = t == _type;
                        return ChoiceChip(
                          label: Text(_labelForType(t, l10n)),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) setState(() => _type = t);
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    Text(
                      l10n.printingInventoryStatLow, // "Low stock"
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colors.inkMuted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.sm,
                      children: PrintingStockFilter.values.map((s) {
                        final isSelected = s == _stock;
                        return ChoiceChip(
                          label: Text(_labelForStock(s, l10n)),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) setState(() => _stock = s);
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: FilledButton(
                onPressed: () {
                  widget.onApply(_type, _stock);
                  Navigator.pop(context);
                },
                child: Text(l10n.apply),
              ),
            ),
          ],
        ),
      ),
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
