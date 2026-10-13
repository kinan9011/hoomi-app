// Compact localized status pill for AI suggestion/proposal/batch/audit rows.
// Colors come from the theme (ColorScheme + HoomiColors), so it works in
// dark mode; the label never wraps letter-by-letter (single line, ellipsis).

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'wardrobe_ai_labels.dart';

class WardrobeAiStatusChip extends StatelessWidget {
  const WardrobeAiStatusChip({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final hoomi = Theme.of(context).extension<HoomiColors>();
    final Color tone = switch (status) {
      'accepted' || 'succeeded' => hoomi?.success ?? scheme.primary,
      'rejected' || 'failed' => scheme.error,
      'unavailable' || 'suppressed' => scheme.outline,
      _ => scheme.secondary,
    };
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Text(
        wardrobeAiStatusLabel(l10n, status),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(color: scheme.onSurface),
      ),
    );
  }
}

/// Horizontal list padding that keeps content at most [maxWidth] wide and
/// centered on tablets/desktop, with a 16 px gutter on phones.
EdgeInsetsGeometry wardrobeAiListPadding(
  double width, {
  double maxWidth = 720,
  double vertical = HoomiSpacing.md,
}) {
  final side = width > maxWidth + 2 * HoomiSpacing.md
      ? (width - maxWidth) / 2
      : HoomiSpacing.md;
  return EdgeInsets.symmetric(horizontal: side, vertical: vertical);
}
