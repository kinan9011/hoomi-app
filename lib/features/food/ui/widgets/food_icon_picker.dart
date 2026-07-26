import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class FoodIconPicker extends StatelessWidget {
  const FoodIconPicker({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 56,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final double size;

  static const List<String> _icons = [
    '\u{1F34E}',
    '\u{1F34C}',
    '\u{1F34A}',
    '\u{1F347}',
    '\u{1F350}',
    '\u{1F351}',
    '\u{1F353}',
    '\u{1F352}',
    '\u{1F34D}',
    '\u{1F96D}',
    '\u{1F349}',
    '\u{1F34B}',
    '\u{1F95F}',
    '\u{1F9C5}',
    '\u{1F955}',
    '\u{1F9C4}',
    '\u{1F344}',
    '\u{1F33D}',
    '\u{1F345}',
    '\u{1F346}',
    '\u{1F33E}',
    '\u{1F954}',
    '\u{1F35E}',
    '\u{1F356}',
    '\u{1F357}',
    '\u{1F354}',
    '\u{1F35F}',
    '\u{1F355}',
    '\u{1F37F}',
    '\u{1F363}',
    '\u{1F35A}',
    '\u{1F37C}',
    '\u{1F95A}',
    '\u{1F373}',
    '\u{1F37D}',
    '\u{1F969}',
    '\u{1F953}',
    '\u{1F952}',
    '\u{1F951}',
    '\u{1F96C}',
    '\u{1F95E}',
    '\u{1F9C0}',
    '\u{1F36F}',
    '\u{1F36A}',
    '\u{1F370}',
    '\u{1F36E}',
    '\u{1F36D}',
    '\u{1F36C}',
    '\u{1F36B}',
    '\u{1F37A}',
    '\u{1F375}',
    '\u{2615}',
    '\u{1F964}',
    '\u{1F95B}',
    '\u{1F9C3}',
    '\u{1F9C9}',
    '\u{1F9CB}',
    '\u{1F366}',
    '\u{1F367}',
    '\u{1F368}',
    '\u{1F369}',
    '\u{1F382}',
    '\u{1F371}',
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final hasValue = value.isNotEmpty;

    return Semantics(
      label: l10n.foodSelectIcon,
      button: true,
      child: Tooltip(
        message: l10n.foodSelectIcon,
        child: InkWell(
          onTap: () => _show(context),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: hasValue
                  ? colorScheme.primaryContainer
                  : colorScheme.surfaceContainerHighest,
              border: Border.all(
                color: hasValue
                    ? colorScheme.primary
                    : colorScheme.outlineVariant,
              ),
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            child: Text(
              hasValue ? value : '\u{1F37D}',
              style: TextStyle(fontSize: size * 0.48),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _show(BuildContext context) async {
    final isWide = MediaQuery.sizeOf(context).width >= 720;
    final String? picked;

    if (isWide) {
      picked = await showDialog<String>(
        context: context,
        builder: (dialogContext) => Dialog(
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            width: 600,
            height: 620,
            child: _IconGrid(
              icons: _icons,
              selected: value,
              showDragHandle: false,
            ),
          ),
        ),
      );
    } else {
      picked = await showModalBottomSheet<String>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(HoomiSpacing.radiusXl),
          ),
        ),
        builder: (_) => SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.72,
          child: _IconGrid(icons: _icons, selected: value),
        ),
      );
    }

    if (picked != null) onChanged(picked);
  }
}

class _IconGrid extends StatelessWidget {
  const _IconGrid({
    required this.icons,
    required this.selected,
    this.showDragHandle = true,
  });

  final List<String> icons;
  final String selected;
  final bool showDragHandle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showDragHandle) ...[
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(
                      HoomiSpacing.radiusFull,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
            ] else
              const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.foodIconPickerTitle,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.commonClose,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Expanded(
              child: GridView.builder(
                gridDelegate:
                const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 76,
                  mainAxisSpacing: HoomiSpacing.sm,
                  crossAxisSpacing: HoomiSpacing.sm,
                ),
                itemCount: icons.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _IconOption(
                      semanticLabel: l10n.foodClearIcon,
                      selected: selected.isEmpty,
                      onTap: () => Navigator.of(context).pop(''),
                      child: const Icon(Icons.block_outlined),
                    );
                  }

                  final emoji = icons[index - 1];
                  return _IconOption(
                    semanticLabel: emoji,
                    selected: emoji == selected,
                    onTap: () => Navigator.of(context).pop(emoji),
                    child: Text(
                      emoji,
                      style: const TextStyle(fontSize: 28),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconOption extends StatelessWidget {
  const _IconOption({
    required this.semanticLabel,
    required this.selected,
    required this.onTap,
    required this.child,
  });

  final String semanticLabel;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Semantics(
      label: semanticLabel,
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? colorScheme.primaryContainer : null,
            border: Border.all(
              color: selected
                  ? colorScheme.primary
                  : colorScheme.outlineVariant,
              width: selected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: child,
        ),
      ),
    );
  }
}