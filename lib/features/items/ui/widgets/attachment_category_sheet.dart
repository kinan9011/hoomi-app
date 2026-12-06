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

    // A list (not a 2-column grid of fixed-height tiles) so long labels
    // and large text sizes wrap instead of being cut or squeezed.
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        0,
        HoomiSpacing.sm,
        0,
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.lg),
            child: Text(
              l10n.attachmentCategorySheetTitle,
              style: theme.textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          for (final (category, label) in categories)
            ListTile(
              leading: Icon(
                _categoryIcons[category] ?? Icons.attach_file_outlined,
              ),
              title: Text(label),
              onTap: () => onCategorySelected(category),
            ),
        ],
      ),
    );
  }
}
