import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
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
    final g = context.glass;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showDragHandle) ...[
          Center(
            child: Container(
              width: 40,
              height: 5,
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                color: g.hair,
                borderRadius: BorderRadius.circular(9),
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
        ] else
          const SizedBox(height: HoomiSpacing.sm),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 18, end: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 20, weight: FontWeight.w800),
                ),
              ),
              HIconButton(
                icon: Icons.close_rounded,
                label: l10n.commonClose,
                size: 44,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
