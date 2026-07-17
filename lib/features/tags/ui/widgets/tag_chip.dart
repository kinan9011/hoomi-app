import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../tags/models/tag_models.dart';

class TagChip extends StatelessWidget {
  const TagChip({
    super.key,
    required this.tag,
    required this.onEdit,
    required this.onDelete,
    this.onTap,
  });

  final InventoryTag tag;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      label: l10n.semanticsSelectTag,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color:
                      _parseColor(tag.color) ??
                      Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(
                child: Text(
                  tag.itemCount == null
                      ? tag.name
                      : '${tag.name} (${tag.itemCount})',
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              IconButton(
                tooltip: 'Edit Tag',
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: 'Delete Tag',
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Color? _parseColor(String value) {
  if (!isValidTagHexColor(value)) {
    return null;
  }
  return Color(int.parse(value.substring(1), radix: 16) + 0xFF000000);
}
