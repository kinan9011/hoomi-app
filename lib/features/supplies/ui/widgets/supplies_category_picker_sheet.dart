import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/supplies_categories_controller.dart';
import '../../../../core/widgets/one_ui.dart';

class SuppliesCategoryPickerSheet extends ConsumerWidget {
  const SuppliesCategoryPickerSheet({
    super.key,
    this.selectedCategoryId,
    required this.onSelected,
    this.showDragHandle = true,
  });

  final String? selectedCategoryId;
  final void Function(String? id) onSelected;
  final bool showDragHandle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final categories = ref.watch(
      suppliesCategoriesControllerProvider.select((state) => state.categories),
    );

    final list = ListView.builder(
      padding: const EdgeInsets.only(bottom: HoomiOneUi.sectionSpacing),
      itemCount: categories.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return HoomiOneUiSelectionOption(
            icon: Icons.block_outlined,
            selected: selectedCategoryId == null,
            title: l10n.pantrySuppliesTotalCategoryNone,
            onTap: () => _select(context, null),
          );
        }
        final category = categories[index - 1];
        return HoomiOneUiSelectionOption(
          selected: selectedCategoryId == category.id,
          title: category.name,
          subtitle: category.description.isEmpty ? null : category.description,
          onTap: () => _select(context, category.id),
        );
      },
    );

    if (!showDragHandle) {
      return SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiOneUi.minimumSideMargin,
                HoomiOneUi.sectionSpacing,
                HoomiOneUi.minimumSideMargin,
                8,
              ),
              child: Text(
                l10n.pantrySuppliesCategoryLabel,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontFamily: 'Roboto',
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(child: list),
          ],
        ),
      );
    }

    return SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: categories.length > 6 ? 0.72 : 0.5,
        minChildSize: 0.35,
        maxChildSize: 0.92,
        builder: (context, controller) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  HoomiOneUi.minimumSideMargin,
                  8,
                  HoomiOneUi.minimumSideMargin,
                  4,
                ),
                child: Text(
                  l10n.pantrySuppliesCategoryLabel,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: controller,
                  padding: const EdgeInsets.only(
                    bottom: HoomiOneUi.sectionSpacing,
                  ),
                  itemCount: categories.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return HoomiOneUiSelectionOption(
                        icon: Icons.block_outlined,
                        selected: selectedCategoryId == null,
                        title: l10n.pantrySuppliesTotalCategoryNone,
                        onTap: () => _select(context, null),
                      );
                    }
                    final category = categories[index - 1];
                    return HoomiOneUiSelectionOption(
                      selected: selectedCategoryId == category.id,
                      title: category.name,
                      subtitle: category.description.isEmpty
                          ? null
                          : category.description,
                      onTap: () => _select(context, category.id),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _select(BuildContext context, String? id) {
    onSelected(id);
    Navigator.of(context).pop();
  }
}
