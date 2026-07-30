import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_query.dart';

class TransactionTagPicker extends StatelessWidget {
  const TransactionTagPicker({
    super.key,
    required this.tags,
    required this.tagGroups,
    required this.selectedIds,
    required this.mode,
    required this.onTagsChanged,
    required this.onModeChanged,
    this.maxVisibleChips = 3,
    this.disabled = false,
  });

  final List<TagOut> tags;
  final List<TagGroupOut> tagGroups;
  final List<String> selectedIds;
  final TagFilterMode mode;
  final ValueChanged<List<String>> onTagsChanged;
  final ValueChanged<TagFilterMode> onModeChanged;
  final int maxVisibleChips;
  final bool disabled;

  void _toggle(String id) {
    final next = List<String>.from(selectedIds);
    if (next.remove(id)) {
      onTagsChanged(next);
    } else {
      onTagsChanged([...next, id]);
    }
  }

  String _modeLabel(TagFilterMode m, AppLocalizations l10n) => switch (m) {
        TagFilterMode.anyOf => l10n.expensesTransactionsAllTagMatchAny,
        TagFilterMode.allOf => l10n.expensesTransactionsAllTagMatchAll,
        TagFilterMode.excludeAny => l10n.expensesTransactionsAllTagExcludeAny,
        TagFilterMode.excludeAll => l10n.expensesTransactionsAllTagExcludeAll,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final visible = tags.take(maxVisibleChips).toList();
    final overflow =
        (selectedIds.length - visible.length).clamp(0, selectedIds.length);
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ...visible.map((t) => FilterChip(
              label: Text(t.name),
              selected: selectedIds.contains(t.id),
              onSelected: disabled ? null : (_) => _toggle(t.id),
            )),
        if (overflow > 0)
          Chip(label: Text('+$overflow more')),
        SizedBox(
          width: 200,
          child: DropdownButton<TagFilterMode>(
            value: mode,
            isExpanded: true,
            onChanged: selectedIds.isEmpty || disabled
                ? null
                : (m) {
                    if (m != null) onModeChanged(m);
                  },
            items: TagFilterMode.values
                .map((m) => DropdownMenuItem(
                      value: m,
                      child:
                          Text(_modeLabel(m, l10n), overflow: TextOverflow.ellipsis),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}