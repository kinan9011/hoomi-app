import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/shopping_models.dart';

enum CompleteAction { addToFood, addToSupplies, linkExisting, skip }

class ShoppingCompleteItemRow extends StatefulWidget {
  const ShoppingCompleteItemRow({
    super.key,
    required this.item,
    required this.onResolved,
    this.resolution,
  });

  final ShoppingItemOut item;
  final void Function(CompleteAction) onResolved;
  final CompleteAction? resolution;

  @override
  State<ShoppingCompleteItemRow> createState() =>
      _ShoppingCompleteItemRowState();
}

class _ShoppingCompleteItemRowState extends State<ShoppingCompleteItemRow> {
  CompleteAction? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.resolution;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              widget.item.name,
              style: textTheme.titleLarge?.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          SegmentedButton<CompleteAction>(
            segments: const [
              ButtonSegment(
                value: CompleteAction.addToFood,
                label: Text('Food'),
              ),
              ButtonSegment(
                value: CompleteAction.addToSupplies,
                label: Text('Supplies'),
              ),
              ButtonSegment(
                value: CompleteAction.linkExisting,
                label: Text('Link'),
              ),
              ButtonSegment(
                value: CompleteAction.skip,
                label: Text('Skip'),
              ),
            ],
            selected: _selected != null ? {_selected!} : {},
            onSelectionChanged: (Set<CompleteAction> s) {
              setState(() => _selected = s.first);
              widget.onResolved(s.first);
            },
            multiSelectionEnabled: false,
          ),
        ],
      ),
    );
  }
}
