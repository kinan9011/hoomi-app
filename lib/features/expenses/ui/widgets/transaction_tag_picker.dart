import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_query.dart';

/// Tag filter picker for transactions (glass chips).
///
/// Shows up to [maxVisibleChips] tags (selected tags always first and always
/// visible); a "+N more" chip expands the full list so every tag is reachable.
class TransactionTagPicker extends StatefulWidget {
  const TransactionTagPicker({
    super.key,
    required this.tags,
    required this.tagGroups,
    required this.selectedIds,
    required this.mode,
    required this.onTagsChanged,
    required this.onModeChanged,
    this.maxVisibleChips = 4,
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

  @override
  State<TransactionTagPicker> createState() => _TransactionTagPickerState();
}

class _TransactionTagPickerState extends State<TransactionTagPicker> {
  bool _expanded = false;

  List<String> get selectedIds => widget.selectedIds;
  List<TagOut> get tags => widget.tags;
  bool get disabled => widget.disabled;
  TagFilterMode get mode => widget.mode;

  void _toggle(String id) {
    final next = List<String>.from(selectedIds);
    if (next.remove(id)) {
      widget.onTagsChanged(next);
    } else {
      widget.onTagsChanged([...next, id]);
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
    final g = context.glass;
    final ordered = [
      ...tags.where((t) => selectedIds.contains(t.id)),
      ...tags.where((t) => !selectedIds.contains(t.id)),
    ];
    final visibleCount = _expanded
        ? ordered.length
        : math.max(widget.maxVisibleChips, selectedIds.length);
    final visible = ordered.take(visibleCount).toList();
    final overflow = ordered.length - visible.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (tags.isNotEmpty)
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ...visible.map(
                (t) => HChip(
                  label: t.name,
                  selected: selectedIds.contains(t.id),
                  onTap: disabled ? null : () => _toggle(t.id),
                ),
              ),
              if (overflow > 0)
                HChip(
                  icon: Icons.expand_more_rounded,
                  label: l10n.expensesTagPickerMore(overflow),
                  onTap: () => setState(() => _expanded = true),
                ),
            ],
          ),
        if (selectedIds.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.xs),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 240),
            child: DropdownButtonFormField<TagFilterMode>(
              initialValue: mode,
              isExpanded: true,
              borderRadius: BorderRadius.circular(g.radius),
              decoration: InputDecoration(
                labelText: l10n.expensesTagsTitle,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              onChanged: disabled
                  ? null
                  : (m) {
                      if (m != null) widget.onModeChanged(m);
                    },
              items: TagFilterMode.values
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Text(
                        _modeLabel(m, l10n),
                        overflow: TextOverflow.ellipsis,
                        style: hText(context, 13.5, weight: FontWeight.w600),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ],
    );
  }
}
