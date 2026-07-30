import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_query.dart';

/// One UI compliant tag filter picker for transactions.
class TransactionTagPicker extends StatelessWidget {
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
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final visible = tags.take(maxVisibleChips).toList();
    final overflow = (selectedIds.length - visible.length).clamp(
      0,
      selectedIds.length,
    );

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
                (t) => FilterChip(
                  label: Text(t.name),
                  selected: selectedIds.contains(t.id),
                  selectedColor: colors.accent.withValues(alpha: 0.15),
                  checkmarkColor: colors.accent,
                  labelStyle: TextStyle(
                    color: selectedIds.contains(t.id)
                        ? colors.accent
                        : colors.ink,
                    fontSize: 13,
                    fontWeight: selectedIds.contains(t.id)
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      HoomiOneUi.compactThumbnailRadius,
                    ),
                  ),
                  onSelected: disabled ? null : (_) => _toggle(t.id),
                ),
              ),
              if (overflow > 0)
                Chip(
                  label: Text(l10n.expensesTagPickerMore(overflow)),
                  backgroundColor: colors.surfaceAlt,
                  labelStyle: TextStyle(color: colors.inkMuted, fontSize: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      HoomiOneUi.compactThumbnailRadius,
                    ),
                  ),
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
              decoration: InputDecoration(
                labelText: l10n.expensesTagsTitle,
                border: const OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              onChanged: disabled
                  ? null
                  : (m) {
                      if (m != null) onModeChanged(m);
                    },
              items: TagFilterMode.values
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Text(
                        _modeLabel(m, l10n),
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: colors.ink, fontSize: 13),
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
