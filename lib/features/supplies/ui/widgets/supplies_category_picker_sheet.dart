import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/supplies_categories_controller.dart';

/// Category choices (a "None" row, then every category) for
/// [showGlassSheet], which draws the title and scrolls the content.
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
    final g = context.glass;
    final categories = ref.watch(
      suppliesCategoriesControllerProvider.select((state) => state.categories),
    );

    Widget row({
      required bool selected,
      required String title,
      String? subtitle,
      IconData? icon,
      String? id,
      bool divider = true,
    }) {
      return Semantics(
        selected: selected,
        child: HRow(
          divider: divider,
          leading: icon == null ? null : Icon(icon, color: g.inkMuted),
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle),
          trailing: selected
              ? Icon(Icons.check_circle_rounded, color: g.accent)
              : null,
          onTap: () {
            onSelected(id);
            Navigator.of(context).pop();
          },
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row(
          icon: Icons.block_rounded,
          selected: selectedCategoryId == null,
          title: l10n.pantrySuppliesTotalCategoryNone,
          divider: false,
        ),
        for (final category in categories)
          row(
            id: category.id,
            selected: selectedCategoryId == category.id,
            title: category.name,
            subtitle: category.description.isEmpty
                ? null
                : category.description,
          ),
      ],
    );
  }
}
