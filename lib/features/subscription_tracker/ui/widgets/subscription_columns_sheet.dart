import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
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
    // Shown in a [showGlassSheet] frame (title + close come from it).
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final col in SubscriptionTableColumn.values)
              HChip(
                icon: subscriptionColumnIcon(col),
                label: subscriptionColumnLabel(l10n, col),
                selected: _selected.contains(col),
                onTap: () => _toggleColumn(col),
              ),
          ],
        ),
        const SizedBox(height: 18),
        HButton(
          full: true,
          icon: Icons.check_rounded,
          label: l10n.subTrackerApplyColumns,
          onPressed: () {
            widget.onApply(_selected);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
