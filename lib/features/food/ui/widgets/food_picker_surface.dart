import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Opens a food picker (category, location, icon) as a centred dialog on
/// wide windows and as a tall bottom sheet on phones.
///
/// The dialog is capped at 560x620 but shrinks with the window, so a short
/// landscape tablet never overflows. [builder] gets `showDragHandle`: true
/// for the bottom sheet, false for the dialog.
Future<T?> showFoodPickerSurface<T>({
  required BuildContext context,
  required Widget Function(BuildContext context, bool showDragHandle) builder,
  double sheetHeightFactor = 0.78,
}) {
  final size = MediaQuery.sizeOf(context);
  if (size.width >= 720) {
    return showDialog<T>(
      context: context,
      builder: (dialogContext) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          width: 560,
          height: math.min(620, size.height * 0.85),
          child: builder(dialogContext, false),
        ),
      ),
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (sheetContext) => SizedBox(
      height: size.height * sheetHeightFactor,
      child: builder(sheetContext, true),
    ),
  );
}

/// Drag handle + title + close button shared by the food pickers.
class FoodPickerHeader extends StatelessWidget {
  const FoodPickerHeader({
    super.key,
    required this.title,
    required this.showDragHandle,
  });

  final String title;
  final bool showDragHandle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showDragHandle) ...[
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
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
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            IconButton(
              tooltip: l10n.commonClose,
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close),
            ),
          ],
        ),
      ],
    );
  }
}
