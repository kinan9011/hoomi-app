import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/supplies_categories_controller.dart';

/// Bottom sheet for picking a supply category.
///
/// Created as part of Plan 54-02 (Supplies list + widgets).
/// Referenced by SupplyItemCreateScreen (Plan 54-03).
class SuppliesCategoryPickerSheet extends ConsumerWidget {
  const SuppliesCategoryPickerSheet({
    super.key,
    this.selectedCategoryId,
    required this.onSelected,
  });

  final String? selectedCategoryId;
  final void Function(String? id) onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    final categories =
        ref.watch(suppliesCategoriesControllerProvider).categories;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 32,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text('Category', style: textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            // "None" option
            ListTile(
              leading: Icon(
                selectedCategoryId == null
                    ? Icons.check
                    : Icons.circle_outlined,
              ),
              title: const Text('None'),
              onTap: () {
                onSelected(null);
                Navigator.of(context).pop();
              },
            ),
            Divider(height: 1, color: colors.hairlineSoft),
            for (final category in categories) ...[
              ListTile(
                leading: Icon(
                  selectedCategoryId == category.id
                      ? Icons.check
                      : Icons.circle_outlined,
                ),
                title: Text(category.name),
                subtitle: category.description.isNotEmpty
                    ? Text(category.description, style: textTheme.bodySmall)
                    : null,
                onTap: () {
                  onSelected(category.id);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
