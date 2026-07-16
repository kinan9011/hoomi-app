import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/shopping_models.dart';

class ShoppingCompletionSummary extends StatelessWidget {
  const ShoppingCompletionSummary({super.key, required this.list});

  final ShoppingListOut list;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('List complete', style: theme.textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'Estimated: ${(list.estimatedTotal / 100).toStringAsFixed(2)}',
            ),
            Text(
              'Actual:    ${(list.actualTotal / 100).toStringAsFixed(2)}',
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (list.budget > 0) ...[
              LinearProgressIndicator(
                value: list.budget == 0 ? 0 : list.actualTotal / list.budget,
                minHeight: 8,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text('Budget: ${(list.budget / 100).toStringAsFixed(2)}'),
            ],
            const SizedBox(height: HoomiSpacing.lg),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
