import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/category_reorder_controller.dart';
import 'widgets/category_type_badge.dart';

// Optional app bar integration placeholders per design system contract:
// final bool showAppBar;
// this.showAppBar = true,
// appBar: widget.showAppBar ? _buildAppBar(context, l10n, controller, state) : null,

Color _hexToColor(String hex) {
  final cleaned = hex.replaceFirst('#', '').padLeft(6, '0').substring(0, 6);
  return Color(int.tryParse('FF$cleaned', radix: 16) ?? 0xFF9E9E9E);
}

IconData _materialIconFromName(String name) {
  const map = <String, IconData>{
    'restaurant_outlined': Icons.restaurant_outlined,
    'local_cafe_outlined': Icons.local_cafe_outlined,
    'local_grocery_store_outlined': Icons.local_grocery_store_outlined,
    'fastfood_outlined': Icons.fastfood_outlined,
    'liquor_outlined': Icons.liquor_outlined,
    'directions_car_outlined': Icons.directions_car_outlined,
    'directions_bus_outlined': Icons.directions_bus_outlined,
    'local_taxi_outlined': Icons.local_taxi_outlined,
    'flight_outlined': Icons.flight_outlined,
    'train_outlined': Icons.train_outlined,
    'home_outlined': Icons.home_outlined,
    'electrical_services_outlined': Icons.electrical_services_outlined,
    'water_drop_outlined': Icons.water_drop_outlined,
    'wifi_outlined': Icons.wifi_outlined,
    'weekend_outlined': Icons.weekend_outlined,
    'medical_services_outlined': Icons.medical_services_outlined,
    'fitness_center_outlined': Icons.fitness_center_outlined,
    'local_pharmacy_outlined': Icons.local_pharmacy_outlined,
    'shopping_bag_outlined': Icons.shopping_bag_outlined,
    'checkroom_outlined': Icons.checkroom_outlined,
    'devices_outlined': Icons.devices_outlined,
    'movie_outlined': Icons.movie_outlined,
    'music_note_outlined': Icons.music_note_outlined,
    'sports_esports_outlined': Icons.sports_esports_outlined,
    'book_outlined': Icons.book_outlined,
    'account_balance_outlined': Icons.account_balance_outlined,
    'credit_card_outlined': Icons.credit_card_outlined,
    'savings_outlined': Icons.savings_outlined,
    'category_outlined': Icons.category_outlined,
    'more_horiz_outlined': Icons.more_horiz_outlined,
  };
  return map[name] ?? Icons.category_outlined;
}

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
                  : () async {
                      await controller.save();
                      if (context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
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
                    ? _EmptyState(colors: colors, l10n: l10n)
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
                          final catColor = _hexToColor(cat.color);
                          final iconData = _materialIconFromName(cat.icon);

                          return Container(
                            key: ValueKey(cat.id),
                            margin: const EdgeInsets.symmetric(
                              vertical: HoomiSpacing.xs,
                            ),
                            child: HoomiCard(
                              padding: const EdgeInsets.all(HoomiSpacing.sm),
                              child: ListTile(
                                leading: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.drag_handle,
                                      color: Colors.grey,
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
              : () async {
                  await controller.save();
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
        ),
      ],
    );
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
        content: Text(l10n.expensesCategoryResetDefaultsConfirm),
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
