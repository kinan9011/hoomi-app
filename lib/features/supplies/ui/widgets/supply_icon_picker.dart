import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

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
    final g = context.glass;
    final hasValue = value.isNotEmpty;

    return Semantics(
      button: true,
      label: l10n.pantrySuppliesSelectIcon,
      value: hasValue ? value : l10n.pantrySuppliesNoIcon,
      child: Tooltip(
        message: l10n.pantrySuppliesSelectIcon,
        child: InkWell(
          onTap: () => _show(context),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            constraints: const BoxConstraints(minWidth: 56, minHeight: 56),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: hasValue ? g.accentSoft : g.field,
              border: Border.all(color: hasValue ? g.accent : g.hair),
              borderRadius: BorderRadius.circular(16),
            ),
            child: hasValue
                ? Text(value, style: const TextStyle(fontSize: 28))
                : Icon(Icons.add_reaction_outlined, color: g.inkMuted),
          ),
        ),
      ),
    );
  }

  Future<void> _show(BuildContext context) async {
    final picked = await showGlassSheet<String>(
      context,
      title: AppLocalizations.of(context)!.foodIconPickerTitle,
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
    final g = context.glass;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HRow(
          leading: Icon(
            selected.isEmpty ? Icons.check_circle_rounded : Icons.block_rounded,
            color: selected.isEmpty ? g.accent : g.inkMuted,
          ),
          title: Text(l10n.foodClearIcon),
          onTap: () => Navigator.of(context).pop(''),
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            final count = (constraints.maxWidth / 60).floor().clamp(4, 8);
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: count,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                for (final (i, emoji) in icons.indexed)
                  Semantics(
                    button: true,
                    selected: emoji == selected,
                    label: l10n.pantrySuppliesIconOption(i + 1),
                    excludeSemantics: true,
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(emoji),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: emoji == selected ? g.accentSoft : g.field,
                          border: Border.all(
                            color: emoji == selected ? g.accent : g.hair,
                            width: emoji == selected ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
