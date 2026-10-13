import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import 'subscription_list_enums.dart';

class SubscriptionColumnsSheet extends StatefulWidget {
  const SubscriptionColumnsSheet({
    super.key,
    required this.initialColumns,
    required this.onApply,
  });

  final Set<SubscriptionTableColumn> initialColumns;
  final ValueChanged<Set<SubscriptionTableColumn>> onApply;

  @override
  State<SubscriptionColumnsSheet> createState() =>
      _SubscriptionColumnsSheetState();
}

class _SubscriptionColumnsSheetState extends State<SubscriptionColumnsSheet> {
  late Set<SubscriptionTableColumn> _selected;

  @override
  void initState() {
    super.initState();
    _selected = Set.from(widget.initialColumns);
  }

  void _toggleColumn(SubscriptionTableColumn column) {
    setState(() {
      if (_selected.contains(column)) {
        if (_selected.length > 1) {
          _selected.remove(column);
        }
      } else {
        _selected.add(column);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.subTrackerColumns,
                style: HoomiOneUi.title(context),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: SubscriptionTableColumn.values.map((col) {
                final isSelected = _selected.contains(col);
                return FilterChip(
                  selected: isSelected,
                  showCheckmark: false,
                  label: Text(subscriptionColumnLabel(l10n, col)),
                  avatar: Icon(
                    subscriptionColumnIcon(col),
                    size: 16,
                    color: isSelected ? colors.accentInk : colors.inkMuted,
                  ),
                  onSelected: (_) => _toggleColumn(col),
                  selectedColor: colors.accent,
                  backgroundColor: colors.surface,
                  labelStyle: TextStyle(
                    color: isSelected ? colors.accentInk : colors.ink,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
                    side: BorderSide(
                      color: isSelected ? colors.accent : colors.hairlineSoft,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: HoomiSpacing.xl),
            FilledButton(
              onPressed: () {
                widget.onApply(_selected);
                Navigator.pop(context);
              },
              child: Text(l10n.subTrackerApplyColumns),
            ),
          ],
        ),
      ),
    );
  }
}
