import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';

class SupplyIconPicker extends StatelessWidget {
  const SupplyIconPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final ValueChanged<String> onChanged;

  static const List<String> _icons = [
    '\u{1F4E6}', // 📦 package
    '\u{1F9F4}', // 🧴 lotion bottle
    '\u{1F9F7}', // 🧷 safety pin
    '\u{1F9F9}', // 🧹 broom
    '\u{1F9FA}', // 🧺 basket
    '\u{1F9FB}', // 🧻 roll of paper
    '\u{1F9FC}', // 🧼 soap
    '\u{1F9FD}', // 🧽 sponge
    '\u{1F527}', // 🔧 wrench
    '\u{1F528}', // 🔨 hammer
    '\u{1F529}', // 🧯 fire extinguisher
    '\u{1F4A1}', // 💡 light bulb
    '\u{1F526}', // 🔦 flashlight
    '\u{1F381}', // 🎁 wrapped gift
    '\u{1F4CE}', // 📎 paperclip
    '\u{1F4CC}', // 📌 pushpin
    '\u{1F4D0}', // 📐 triangular ruler
    '\u{1F4D6}', // 📖 open book
    '\u{1F4DA}', // 📚 books
    '\u{1F50B}', // 🔋 battery
    '\u{1F56F}', // 🕯 candle
    '\u{1F5DE}', // 🗞 rolled-up newspaper
  ];

  @override
  Widget build(BuildContext context) {
    final hasValue = value.isNotEmpty;
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: 'Icon',
      child: InkWell(
        onTap: () => _show(context),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Container(
          width: 56,
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: hasValue ? colors.surfaceContainerHighest : colors.surface,
            border: Border.all(color: colors.outlineVariant),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Text(
            hasValue ? value : '\u{1F4E6}',
            style: const TextStyle(fontSize: 28),
          ),
        ),
      ),
    );
  }

  Future<void> _show(BuildContext context) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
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
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, controller) => GridView.builder(
        controller: controller,
        padding: const EdgeInsets.all(HoomiSpacing.md),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6,
          mainAxisSpacing: HoomiSpacing.sm,
          crossAxisSpacing: HoomiSpacing.sm,
        ),
        itemCount: icons.length + 1,
        itemBuilder: (_, i) {
          if (i == 0) {
            return InkWell(
              onTap: () => Navigator.of(context).pop(''),
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: const Icon(Icons.block, size: 24),
              ),
            );
          }
          final emoji = icons[i - 1];
          final isSelected = emoji == selected;
          return InkWell(
            onTap: () => Navigator.of(context).pop(emoji),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).colorScheme.primaryContainer
                    : null,
                border: Border.all(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.outlineVariant,
                  width: isSelected ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Text(emoji, style: const TextStyle(fontSize: 28)),
            ),
          );
        },
      ),
    );
  }
}
