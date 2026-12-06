import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';

/// Tappable form field for a template's / new item's location.
///
/// [knownNames] labels ids the taxonomy has not loaded yet (the template's
/// own default location), so the field never flashes a raw id.
class TemplateLocationField extends ConsumerWidget {
  const TemplateLocationField({
    super.key,
    required this.locationId,
    required this.onChanged,
    this.knownNames = const {},
    this.errorText,
    this.allowClear = true,
  });

  final String? locationId;
  final ValueChanged<String?> onChanged;
  final Map<String, String> knownNames;
  final String? errorText;
  final bool allowClear;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final tree = ref.watch(
      taxonomyControllerProvider.select((s) => s.locationTree),
    );
    final id = locationId;
    return _PickerTile(
      label: l10n.itemTemplatesLocation,
      icon: Icons.place_outlined,
      value: id == null ? null : (_findName(tree, id) ?? knownNames[id] ?? id),
      emptyText: l10n.itemTemplatesNoLocation,
      errorText: errorText,
      clearTooltip: l10n.itemTemplatesClearLocation,
      onClear: allowClear && id != null ? () => onChanged(null) : null,
      onTap: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) => LocationSingleSelectPicker(
          initialSelectedId: id,
          title: l10n.itemTemplatesLocation,
          onApply: onChanged,
        ),
      ),
    );
  }

  static String? _findName(List<LocationTreeNode> nodes, String id) {
    for (final node in nodes) {
      if (node.id == id) return node.name;
      final hit = _findName(node.children, id);
      if (hit != null) return hit;
    }
    return null;
  }
}

/// Tappable form field for a template's / new item's tags.
class TemplateTagsField extends ConsumerWidget {
  const TemplateTagsField({
    super.key,
    required this.tagIds,
    required this.onChanged,
    this.knownNames = const {},
  });

  final List<String> tagIds;
  final ValueChanged<List<String>> onChanged;
  final Map<String, String> knownNames;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final tags = ref.watch(taxonomyControllerProvider.select((s) => s.tags));
    final names = {...knownNames, for (final t in tags) t.id: t.name};
    return _PickerTile(
      label: l10n.itemTemplatesTags,
      icon: Icons.sell_outlined,
      value: tagIds.isEmpty
          ? null
          : tagIds.map((id) => names[id] ?? id).join(', '),
      emptyText: l10n.itemTemplatesNoTags,
      onTap: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) => TagMultiSelectPicker(
          initialSelectedIds: tagIds,
          title: l10n.itemTemplatesTags,
          onApply: onChanged,
        ),
      ),
    );
  }
}

class _PickerTile extends StatelessWidget {
  const _PickerTile({
    required this.label,
    required this.icon,
    required this.value,
    required this.emptyText,
    required this.onTap,
    this.errorText,
    this.onClear,
    this.clearTooltip,
  });

  final String label;
  final IconData icon;
  final String? value;
  final String emptyText;
  final VoidCallback onTap;
  final String? errorText;
  final VoidCallback? onClear;
  final String? clearTooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          errorText: errorText,
          suffixIcon: onClear != null
              ? IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: clearTooltip,
                  onPressed: onClear,
                )
              : const Icon(Icons.arrow_drop_down),
        ),
        child: Text(
          value ?? emptyText,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: value == null
              ? theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                )
              : theme.textTheme.bodyLarge,
        ),
      ),
    );
  }
}
