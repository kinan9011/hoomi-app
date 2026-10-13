import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/category_reorder_controller.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import 'widgets/category_tile.dart';
import 'widgets/category_type_badge.dart';

/// S6 — Drag-reorderable category list with One UI styling and reset-to-defaults dialog.
class ExpensesCategoryReorderScreen extends ConsumerWidget {
  const ExpensesCategoryReorderScreen({super.key, this.showAppBar = true});

  final bool showAppBar;

  static const double _contentMaxWidth = 900;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(categoryReorderControllerProvider);
    final controller = ref.read(categoryReorderControllerProvider.notifier);

    // When optional app bar support is enabled, hide page header so the title
    // and navigation action remain single-source.
    return Scaffold(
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
                HoomiOneUiViewingHeader(
                  title: l10n.expensesCategoryReorderTitle,
                  subtitle: '',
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
                        CategoryReorderStatus.loaded => _EmptyState(
                          colors: colors,
                          l10n: l10n,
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
                        onReorder: (oldIndex, newIndex) =>
                            controller.reorder(oldIndex, newIndex),
                        itemBuilder: (context, index) {
                          final cat = state.categories[index];
                          final catColor = categoryColorFromHex(
                            cat.color,
                            colors.inkMuted,
                          );
                          final iconData = categoryIconFromName(cat.icon);

                          return Container(
                            key: ValueKey(cat.id),
                            // Indent subcategories so the hierarchy stays
                            // readable in the flat drag list.
                            margin: EdgeInsetsDirectional.only(
                              top: HoomiSpacing.xs,
                              bottom: HoomiSpacing.xs,
                              start: cat.parentId == null ? 0 : HoomiSpacing.xl,
                            ),
                            child: HoomiCard(
                              padding: const EdgeInsets.all(HoomiSpacing.sm),
                              child: ListTile(
                                leading: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.drag_handle,
                                      color: colors.inkMuted,
                                    ),
                                    const SizedBox(width: HoomiSpacing.sm),
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: catColor.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(
                                          HoomiSpacing.radiusMd,
                                        ),
                                      ),
                                      child: Icon(
                                        iconData,
                                        size: 20,
                                        color: catColor,
                                      ),
                                    ),
                                  ],
                                ),
                                title: Text(
                                  cat.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: colors.ink,
                                  ),
                                ),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Align(
                                    alignment: AlignmentDirectional.centerStart,
                                    child: CategoryTypeBadge(
                                      categoryType: cat.categoryType,
                                      compact: true,
                                    ),
                                  ),
                                ),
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
    return AppBar(
      title: Text(l10n.expensesCategoryReorderTitle),
      leading: const BackButton(),
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt_rounded),
          tooltip: l10n.expensesCategoryResetDefaults,
          onPressed: () => _confirmReset(context, controller),
        ),
        IconButton(
          icon: const Icon(Icons.check_rounded),
          tooltip: l10n.expensesCategorySaveChanges,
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
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        ),
        title: Text(l10n.expensesCategoryResetDefaults),
        content: Text(l10n.expensesCategoryResetDefaultsWarning),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: colors.danger),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.expensesCategoryResetDefaults),
          ),
        ],
      ),
    );
    if (ok != true) return;
    final reset = await controller.resetDefaults();
    if (!context.mounted) return;
    if (!reset) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesCategorySaveError)));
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
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.label_outline, size: 56, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.expensesCategoryReorderEmpty,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
