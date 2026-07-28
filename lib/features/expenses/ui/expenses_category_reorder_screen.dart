import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/category_reorder_controller.dart';

/// Drag-reorderable category list with reset-to-defaults action.
class ExpensesCategoryReorderScreen extends ConsumerWidget {
  const ExpensesCategoryReorderScreen({super.key, this.showAppBar = true});

  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(categoryReorderControllerProvider);
    final controller = ref.read(categoryReorderControllerProvider.notifier);

    return Scaffold(
      appBar: showAppBar
          ? AppBar(
              title: Text(l10n.expensesCategoryReorderTitle),
              actions: [
                IconButton(
                  icon: const Icon(Icons.restart_alt),
                  tooltip: l10n.expensesCategoryResetDefaults,
                  onPressed: () => _confirmReset(context, controller),
                ),
                IconButton(
                  icon: const Icon(Icons.save_outlined),
                  onPressed: state.status == CategoryReorderStatus.saving
                      ? null
                      : controller.save,
                ),
              ],
            )
          : null,
      body: SafeArea(
        top: !showAppBar,
        child: HoomiOneUiResponsiveContent(
          child: state.categories.isEmpty
              ? _EmptyState(colors: colors, l10n: l10n)
              : ReorderableListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiOneUi.minimumSideMargin,
                  ).copyWith(top: HoomiSpacing.md),
                  itemCount: state.categories.length,
                  onReorder: (oldIndex, newIndex) =>
                      controller.reorder(oldIndex, newIndex),
                  itemBuilder: (context, index) {
                    final cat = state.categories[index];
                    return ListTile(
                      key: ValueKey(cat.id),
                      leading: const Icon(Icons.drag_handle),
                      title: Text(cat.name),
                    );
                  },
                ),
        ),
      ),
    );
  }

  Future<void> _confirmReset(
    BuildContext context,
    CategoryReorderController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.expensesCategoryResetDefaults),
        content: Text(l10n.expensesCategoryResetDefaultsConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.expensesCategoryResetDefaults),
          ),
        ],
      ),
    );
    if (ok == true) {
      await controller.resetDefaults();
    }
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.colors, required this.l10n});

  final HoomiColors colors;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.label_outline, size: 48, color: colors.inkSoft),
          const SizedBox(height: HoomiSpacing.md),
          Text(l10n.expensesCategoryReorderEmpty),
        ],
      ),
    );
  }
}
