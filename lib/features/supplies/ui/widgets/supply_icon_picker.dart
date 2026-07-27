import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'supplies_one_ui.dart';

class SupplyIconPicker extends StatelessWidget {
  const SupplyIconPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final ValueChanged<String> onChanged;

  static const List<String> _icons = [
    '\u{1F4E6}',
    '\u{1F9F4}',
    '\u{1F9F7}',
    '\u{1F9F9}',
    '\u{1F9FA}',
    '\u{1F9FB}',
    '\u{1F9FC}',
    '\u{1F9FD}',
    '\u{1F527}',
    '\u{1F528}',
    '\u{1F9EF}',
    '\u{1F4A1}',
    '\u{1F526}',
    '\u{1F381}',
    '\u{1F4CE}',
    '\u{1F4CC}',
    '\u{1F4D0}',
    '\u{1F4D6}',
    '\u{1F4DA}',
    '\u{1F50B}',
    '\u{1F56F}',
    '\u{1F5DE}',
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hasValue = value.isNotEmpty;
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      label: l10n.pantrySuppliesSelectIcon,
      value: hasValue ? value : l10n.pantrySuppliesNoIcon,
      child: Tooltip(
        message: l10n.pantrySuppliesSelectIcon,
        child: InkWell(
          onTap: () => _show(context),
          borderRadius: BorderRadius.circular(
            SuppliesOneUi.compactThumbnailRadius,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 56, minHeight: 56),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: hasValue
                    ? colorScheme.primaryContainer
                    : colorScheme.surfaceContainerLow,
                border: Border.all(
                  color: hasValue
                      ? colorScheme.primary
                      : colorScheme.outlineVariant,
                ),
                borderRadius: BorderRadius.circular(
                  SuppliesOneUi.compactThumbnailRadius,
                ),
              ),
              child: Center(
                child: hasValue
                    ? Text(value, style: const TextStyle(fontSize: 28))
                    : Icon(
                        Icons.add_reaction_outlined,
                        color: colorScheme.onSurfaceVariant,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _show(BuildContext context) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 640),
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(SuppliesOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => _IconGrid(icons: _icons, selected: value),
    );
    if (picked != null) {
      onChanged(picked);
    }
  }
}

class _IconGrid extends StatelessWidget {
  const _IconGrid({required this.icons, required this.selected});

  final List<String> icons;
  final String selected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.62,
      minChildSize: 0.36,
      maxChildSize: 0.92,
      builder: (context, controller) {
        return CustomScrollView(
          controller: controller,
          slivers: [
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                SuppliesOneUi.minimumSideMargin,
                4,
                SuppliesOneUi.minimumSideMargin,
                8,
              ),
              sliver: SliverToBoxAdapter(
                child: Text(
                  l10n.foodIconPickerTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontFamily: 'Roboto',
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: SuppliesOneUi.minimumSideMargin,
              ),
              sliver: SliverToBoxAdapter(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    selected.isEmpty
                        ? Icons.check_circle
                        : Icons.block_outlined,
                    color: selected.isEmpty
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                  title: Text(l10n.foodClearIcon),
                  onTap: () => Navigator.of(context).pop(''),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(SuppliesOneUi.minimumSideMargin),
              sliver: SliverLayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = switch (constraints.crossAxisExtent) {
                    < 320 => 4,
                    < 480 => 5,
                    _ => 7,
                  };
                  return SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: HoomiSpacing.sm,
                      crossAxisSpacing: HoomiSpacing.sm,
                    ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final emoji = icons[index];
                      final isSelected = emoji == selected;
                      return Semantics(
                        button: true,
                        selected: isSelected,
                        label: l10n.pantrySuppliesIconOption(index + 1),
                        child: InkWell(
                          onTap: () => Navigator.of(context).pop(emoji),
                          borderRadius: BorderRadius.circular(
                            SuppliesOneUi.mediumGridRadius,
                          ),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? colorScheme.primaryContainer
                                  : colorScheme.surfaceContainerLow,
                              border: Border.all(
                                color: isSelected
                                    ? colorScheme.primary
                                    : colorScheme.outlineVariant,
                                width: isSelected ? 2 : 1,
                              ),
                              borderRadius: BorderRadius.circular(
                                SuppliesOneUi.mediumGridRadius,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                emoji,
                                style: const TextStyle(fontSize: 28),
                              ),
                            ),
                          ),
                        ),
                      );
                    }, childCount: icons.length),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
