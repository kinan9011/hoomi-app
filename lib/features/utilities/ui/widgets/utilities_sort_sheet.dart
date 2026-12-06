import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'utilities_list_enums.dart';

/// Sort choice of the utilities list, shown inside a [showGlassSheet] frame
/// (title + close come from the frame). Pops `(key, asc)` on Apply.
class UtilitiesSortSheet extends StatefulWidget {
  const UtilitiesSortSheet({
    super.key,
    required this.currentKey,
    required this.currentAsc,
  });

  final UtilitiesSortKey currentKey;
  final bool currentAsc;

  @override
  State<UtilitiesSortSheet> createState() => _UtilitiesSortSheetState();
}

class _UtilitiesSortSheetState extends State<UtilitiesSortSheet> {
  late UtilitiesSortKey _selected;
  late bool _asc;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentKey;
    _asc = widget.currentAsc;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final key in UtilitiesSortKey.values)
              HChip(
                label: _labelFor(key, l10n),
                selected: _selected == key,
                onTap: () => setState(() => _selected = key),
              ),
          ],
        ),
        const SizedBox(height: 8),
        MergeSemantics(
          child: HRow(
            title: ExcludeSemantics(child: Text(l10n.utilitiesSortAscending)),
            onTap: () => setState(() => _asc = !_asc),
            trailing: HToggle(
              value: _asc,
              semanticLabel: l10n.utilitiesSortAscending,
              onChanged: (v) => setState(() => _asc = v),
            ),
          ),
        ),
        const SizedBox(height: 12),
        HButton(
          full: true,
          icon: Icons.check_rounded,
          label: l10n.utilitiesStatsCustomApply,
          onPressed: () => Navigator.pop(context, (key: _selected, asc: _asc)),
        ),
      ],
    );
  }

  String _labelFor(UtilitiesSortKey k, AppLocalizations l10n) {
    switch (k) {
      case UtilitiesSortKey.name:
        return l10n.name;
      case UtilitiesSortKey.type:
        return l10n.category;
      case UtilitiesSortKey.consumed:
        return l10n.utilitiesTableConsumed;
      case UtilitiesSortKey.cost:
        return l10n.utilitiesTableCost;
      case UtilitiesSortKey.balance:
        return l10n.utilitiesTableBalance;
    }
  }
}
