import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'printing_list_enums.dart';

/// Sort choices for the spool inventory (the sheet body; open it with
/// [show]). Tapping the current key flips the direction. Pops the picked
/// `(key, asc)`.
class PrintingSortSheet extends StatelessWidget {
  const PrintingSortSheet({
    super.key,
    required this.currentKey,
    required this.currentAsc,
  });

  final PrintingSortKey currentKey;
  final bool currentAsc;

  /// Opens the sort choices in a glass sheet (a dialog from 900 px).
  static Future<({PrintingSortKey key, bool asc})?> show(
    BuildContext context, {
    required PrintingSortKey currentKey,
    required bool currentAsc,
  }) => showGlassSheet<({PrintingSortKey key, bool asc})>(
    context,
    title: AppLocalizations.of(context)!.sort,
    builder: (_) =>
        PrintingSortSheet(currentKey: currentKey, currentAsc: currentAsc),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return GlassCard(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final key in PrintingSortKey.values)
            Semantics(
              selected: key == currentKey,
              child: HRow(
                title: Text(
                  _labelFor(key, l10n),
                  style: key == currentKey
                      ? TextStyle(
                          fontWeight: FontWeight.w700,
                          color: g.accentText,
                        )
                      : null,
                ),
                trailing: key == currentKey
                    ? Icon(
                        currentAsc ? Icons.arrow_upward : Icons.arrow_downward,
                        color: g.accentText,
                      )
                    : null,
                divider: key != PrintingSortKey.values.last,
                onTap: () => Navigator.pop(context, (
                  key: key,
                  asc: key == currentKey ? !currentAsc : true,
                )),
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
