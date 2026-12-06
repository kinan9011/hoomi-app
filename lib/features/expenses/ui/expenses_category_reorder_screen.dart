import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/category_reorder_controller.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import 'widgets/category_tile.dart';
import 'widgets/category_type_badge.dart';

/// Drag-reorderable category list (glass rows) with save and a confirmed
/// reset-to-defaults.
class ExpensesCategoryReorderScreen extends ConsumerWidget {
  const ExpensesCategoryReorderScreen({super.key, this.showAppBar = true});

  final bool showAppBar;

  static const double _contentMaxWidth = 900;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final state = ref.watch(categoryReorderControllerProvider);
    final controller = ref.read(categoryReorderControllerProvider.notifier);

    // When optional app bar support is enabled, hide page header so the title
    // and navigation action remain single-source.
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: showAppBar
          ? _buildAppBar(context, l10n, controller, state)
          : null,
      bottomNavigationBar: state.categories.isNotEmpty
          ? HoomiOneUiSubmitBar(
              isSubmitting: state.status == CategoryReorderStatus.saving,
              submitLabel: l10n.expensesCategorySaveChanges,
              cancelLabel: l10n.expensesCategoryResetDefaults,
              onCancel: () => _confirmReset(context, controller),
              onSubmit: state.status == CategoryReorderStatus.saving
                  ? null
                  : () => _save(context, controller),
            )
          : null,
      body: SafeArea(
        top: !showAppBar,
        child: HoomiOneUiResponsiveContent(
          maxWidth: _contentMaxWidth,
          child: Column(
            children: [
              if (!showAppBar)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiOneUi.minimumSideMargin,
                  ),
                  child: BigTitle(
                    title: l10n.expensesCategoryReorderTitle,
                    module: HoomiModule.expenses,
                  ),
                ),
              Expanded(
                child: state.categories.isEmpty
                    ? switch (state.status) {
                        CategoryReorderStatus.loading ||
                        CategoryReorderStatus.saving => const LoadingView(),
                        CategoryReorderStatus.error => ErrorView(
                          message: l10n.expensesCategoriesLoadError,
                          retryLabel: l10n.commonRetry,
                          onRetry: controller.load,
                        ),
                        CategoryReorderStatus.loaded => EmptyStateView(
                          icon: Icons.label_outline,
                          title: l10n.expensesCategoryReorderEmpty,
                        ),
                      }
                    : ReorderableListView.builder(
                        padding:
                            const EdgeInsets.symmetric(
                              horizontal: HoomiOneUi.minimumSideMargin,
                            ).copyWith(
                              top: HoomiSpacing.md,
                              bottom: HoomiSpacing.xl3,
                            ),
                        itemCount: state.categories.length,
                        // ignore: deprecated_member_use, onReorderItem migration pending (newIndex semantics differ)
                        onReorder: (oldIndex, newIndex) =>
                            controller.reorder(oldIndex, newIndex),
                        itemBuilder: (context, index) {
                          final cat = state.categories[index];
                          return Padding(
                            key: ValueKey(cat.id),
                            // Indent subcategories so the hierarchy stays
                            // readable in the flat drag list.
                            padding: EdgeInsetsDirectional.only(
                              top: 5,
                              bottom: 5,
                              start: cat.parentId == null ? 0 : 28,
                            ),
                            child: GlassCard(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                12,
                                10,
                                14,
                                10,
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.drag_handle, color: g.inkMuted),
                                  const SizedBox(width: 10),
                                  CategoryIconTile(
                                    color: categoryColorFromHex(
                                      cat.color,
                                      g.inkMuted,
                                    ),
                                    icon: categoryIconFromName(cat.icon),
                                    size: 40,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          cat.name,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: hText(
                                            context,
                                            16,
                                            weight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        CategoryTypeBadge(
                                          categoryType: cat.categoryType,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    AppLocalizations l10n,
    CategoryReorderController controller,
    CategoryReorderState state,
  ) {
    return shellTopBar(
      context,
      title: l10n.expensesCategoryReorderTitle,
      actions: [
        HIconButton(
          icon: Icons.restart_alt_rounded,
          label: l10n.expensesCategoryResetDefaults,
          onPressed: () => _confirmReset(context, controller),
        ),
        HIconButton(
          icon: Icons.check_rounded,
          label: l10n.expensesCategorySaveChanges,
          accent: true,
          onPressed: state.status == CategoryReorderStatus.saving
              ? null
              : () => _save(context, controller),
        ),
      ],
    );
  }

  Future<void> _save(
    BuildContext context,
    CategoryReorderController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await controller.save();
    if (!context.mounted) return;
    if (ok) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesCategoryUpdatedSuccess)),
      );
      Navigator.of(context).pop(true);
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesCategorySaveError)),
      );
    }
  }

  Future<void> _confirmReset(
    BuildContext context,
    CategoryReorderController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.restart_alt_rounded,
      title: l10n.expensesCategoryResetDefaults,
      description: l10n.expensesCategoryResetDefaultsWarning,
      destructiveLabel: l10n.expensesCategoryResetDefaults,
      keepLabel: l10n.commonCancel,
    );
    if (!ok) return;
    final reset = await controller.resetDefaults();
    if (!context.mounted) return;
    if (!reset) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesCategorySaveError)));
    }
  }
}
