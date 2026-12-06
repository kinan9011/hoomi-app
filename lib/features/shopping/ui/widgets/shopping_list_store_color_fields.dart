import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_stores_controller.dart';
import 'shopping_color_picker.dart';

/// Optional store and color of a shopping list. `''` means none for both.
class ShoppingListStoreColorFields extends ConsumerWidget {
  const ShoppingListStoreColorFields({
    super.key,
    required this.storeId,
    required this.color,
    required this.onStoreChanged,
    required this.onColorChanged,
    this.enabled = true,
  });

  final String storeId;
  final String color;
  final ValueChanged<String> onStoreChanged;
  final ValueChanged<String> onColorChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final stores = [...ref.watch(shoppingStoresControllerProvider).stores]
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    // A store that is not loaded (yet) keeps its id rather than being cleared.
    final unknown = storeId.isNotEmpty && !stores.any((s) => s.id == storeId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        DropdownButtonFormField<String>(
          initialValue: storeId,
          isExpanded: true,
          decoration: InputDecoration(labelText: l10n.shoppingListStoreLabel),
          items: [
            DropdownMenuItem(value: '', child: Text(l10n.shoppingListNoStore)),
            if (unknown)
              DropdownMenuItem(value: storeId, child: const Text('…')),
            for (final store in stores)
              DropdownMenuItem(
                value: store.id,
                child: Text(store.name, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: enabled ? (v) => onStoreChanged(v ?? '') : null,
        ),
        const SizedBox(height: HoomiSpacing.md),
        Text(l10n.shoppingColorLabel, style: theme.textTheme.labelLarge),
        const SizedBox(height: HoomiSpacing.xs),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: [
            _Swatch(
              hex: '',
              selected: color.isEmpty,
              label: l10n.shoppingListNoColor,
              onTap: enabled ? () => onColorChanged('') : null,
            ),
            for (final hex in ShoppingColorPicker.swatches)
              _Swatch(
                hex: hex,
                selected: color.toUpperCase() == hex,
                label: hex,
                onTap: enabled ? () => onColorChanged(hex) : null,
              ),
          ],
        ),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.hex,
    required this.selected,
    required this.label,
    this.onTap,
  });

  final String hex;
  final bool selected;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fill = hex.isEmpty
        ? scheme.surfaceContainerHighest
        : hexStringToColor(hex);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: fill,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? scheme.onSurface : scheme.outlineVariant,
                  width: selected ? 3 : 1,
                ),
              ),
              child: hex.isEmpty
                  ? Icon(Icons.block, size: 18, color: scheme.onSurfaceVariant)
                  : selected
                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
