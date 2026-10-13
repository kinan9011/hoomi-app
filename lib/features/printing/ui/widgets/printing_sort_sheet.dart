import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'printing_list_enums.dart';

class PrintingSortSheet extends StatelessWidget {
  const PrintingSortSheet({
    super.key,
    required this.currentKey,
    required this.currentAsc,
  });

  final PrintingSortKey currentKey;
  final bool currentAsc;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.sort,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: PrintingSortKey.values.map((key) {
                final isSelected = key == currentKey;
                final label = _labelFor(key, l10n);
                return ListTile(
                  title: Text(
                    label,
                    style: TextStyle(
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.normal,
                      color: isSelected ? colors.accent : colors.ink,
                    ),
                  ),
                  trailing: isSelected
                      ? Icon(
                          currentAsc
                              ? Icons.arrow_upward
                              : Icons.arrow_downward,
                          color: colors.accent,
                        )
                      : null,
                  onTap: () {
                    if (isSelected) {
                      Navigator.pop(context, (key: key, asc: !currentAsc));
                    } else {
                      Navigator.pop(context, (key: key, asc: true));
                    }
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  String _labelFor(PrintingSortKey key, AppLocalizations l10n) {
    switch (key) {
      case PrintingSortKey.name:
        return l10n.printingFilamentName;
      case PrintingSortKey.weight:
        return l10n.printingInventoryStatWeight;
      case PrintingSortKey.material:
        return l10n.printingFilamentMaterial;
    }
  }
}
