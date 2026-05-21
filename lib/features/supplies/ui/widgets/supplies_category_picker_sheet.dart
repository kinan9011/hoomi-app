import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/supplies_categories_controller.dart';
import '../../../../l10n/app_localizations.dart';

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
    final l10n = AppLocalizations.of(context)!;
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
            Text(l10n.pantrySuppliesCategoryLabel, style: textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            // "None" option
            ListTile(
              leading: Icon(
                selectedCategoryId == null
                    ? Icons.check
                    : Icons.circle_outlined,
                color: selectedCategoryId == null
                    ? Theme.of(context).colorScheme.primary
                    : null,
              ),
              title: Text(l10n.pantrySuppliesTotalCategoryNone),
              onTap: () {
                onSelected(null);
                Navigator.of(context).pop();
              },
            ),
            Divider(height: 1, color: colors.hairlineSoft),
            for (final cat in categories) ...[
              ListTile(
                leading: Icon(
                  selectedCategoryId == cat.id
                      ? Icons.check
                      : Icons.circle_outlined,
                  color: selectedCategoryId == cat.id
                      ? Theme.of(context).colorScheme.primary
                      : null,
                ),
                title: Text(cat.name),
                subtitle: cat.description.isNotEmpty
                    ? Text(cat.description, style: textTheme.bodySmall)
                    : null,
                trailing: selectedCategoryId == cat.id
                    ? null
                    : null,
                onTap: () {
                  onSelected(cat.id);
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
