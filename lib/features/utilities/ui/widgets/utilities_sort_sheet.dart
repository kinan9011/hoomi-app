import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';
import 'utilities_list_enums.dart';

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
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.utilitiesSortBy,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            RadioGroup<UtilitiesSortKey>(
              groupValue: _selected,
              onChanged: (v) => setState(() => _selected = v!),
              child: Column(
                children: [
                  for (final key in UtilitiesSortKey.values)
                    RadioListTile<UtilitiesSortKey>(
                      value: key,
                      title: Text(_labelFor(key, l10n)),
                    ),
                ],
              ),
            ),
            const Divider(),
            SwitchListTile(
              title: Text(l10n.utilitiesSortAscending),
              value: _asc,
              onChanged: (v) => setState(() => _asc = v),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(l10n.commonCancel),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () =>
                        Navigator.pop(context, (key: _selected, asc: _asc)),
                    child: Text(l10n.utilitiesStatsCustomApply),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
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
