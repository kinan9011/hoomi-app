import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../food/data/food_controller.dart';
import '../../../food/ui/widgets/food_expiry_alert_row.dart';

class PantryExpiryWidget extends ConsumerWidget {
  const PantryExpiryWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // OPTIMIZATION: Using `.select` ensures this widget ONLY rebuilds
    // when the specific list of expiring items changes.
    final expiringItems = ref.watch(
      foodControllerProvider.select((state) {
        final now = DateTime.now();

        final filtered = state.items.where((i) {
          final expiry = i.expiryDate;
          // IMPROVEMENT: inHours (168 = 7 days) prevents truncation edge cases
          return expiry != null && expiry.difference(now).inHours <= 168;
        }).toList();

        // BUG FIX: Safe to use '!' since nulls were removed in the where clause above.
        // Removes the need for dummy DateTime(0) objects.
        filtered.sort((a, b) => a.expiryDate!.compareTo(b.expiryDate!));

        return filtered.take(3).toList();
      }),
    );

    if (expiringItems.isEmpty) {
      return const _EmptyState();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize
          .min, // IMPROVEMENT: Prevents potential layout expansion issues
      children: [
        // IMPROVEMENT: cleaner mapping syntax using the spread operator
        ...expiringItems.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: FoodExpiryAlertRow(
              item: item,
              onTap: () => context.push(Routes.pantryFood_),
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => context.push(Routes.pantryFood_),
            // UX IMPROVEMENT: Added an arrow to imply navigation
            icon: const Icon(Icons.arrow_forward, size: 16),
            label: const Text('See all'),
          ),
        ),
      ],
    );
  }
}

/// UX IMPROVEMENT: Extracted into a private widget for a cleaner empty state UI.
/// Gives the user a visual "All clear" indication rather than plain floating text.
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        // Uses standard Material 3 color roles for a soft background
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Flexible(
            child: Text(
              'No items expiring soon',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
