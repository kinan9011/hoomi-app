import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Category icon mapping per UI-SPEC.
const Map<String, IconData> _categoryIcons = {
  'photo': Icons.photo_camera_outlined,
  'warranty': Icons.shield_outlined,
  'manual': Icons.menu_book_outlined,
  'attachment': Icons.attach_file_outlined,
  'receipt': Icons.receipt_long_outlined,
};

/// Opens a bottom sheet with 5 category tiles.
/// Calls [onCategorySelected] with the selected category string, then pops.
void showAttachmentCategorySheet(
  BuildContext context, {
  required void Function(String category) onCategorySelected,
}) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    constraints: const BoxConstraints(maxWidth: 560),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (sheetContext) => _AttachmentCategorySheetContent(
      onCategorySelected: (category) {
        Navigator.of(sheetContext).pop();
        onCategorySelected(category);
      },
    ),
  );
}

class _AttachmentCategorySheetContent extends StatelessWidget {
  const _AttachmentCategorySheetContent({required this.onCategorySelected});

  final void Function(String category) onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final categories = [
      ('photo', l10n.attachmentCategoryPhoto),
      ('warranty', l10n.attachmentCategoryWarranty),
      ('manual', l10n.attachmentCategoryManual),
      ('attachment', l10n.attachmentCategoryAttachment),
      ('receipt', l10n.attachmentCategoryReceipt),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.lg,
        HoomiSpacing.sm,
        HoomiSpacing.lg,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 32,
              height: 4,
              margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurfaceVariant.withAlpha(80),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            l10n.attachmentCategorySheetTitle,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: HoomiSpacing.md),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: HoomiSpacing.sm,
            crossAxisSpacing: HoomiSpacing.sm,
            childAspectRatio: 2.5,
            children: categories
                .map(
                  (entry) => _CategoryTile(
                    icon:
                        _categoryIcons[entry.$1] ?? Icons.attach_file_outlined,
                    label: entry.$2,
                    onTap: () => onCategorySelected(entry.$1),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: HoomiSpacing.sm),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.xs,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: theme.colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 24, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(width: HoomiSpacing.xs),
              Flexible(
                child: Text(
                  label,
                  style: theme.textTheme.labelLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
