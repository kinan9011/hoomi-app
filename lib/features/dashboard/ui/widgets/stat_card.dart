import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../l10n/app_localizations.dart';

class StatCard extends ConsumerWidget {
  const StatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.hint,
    this.isLocked = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value; // null = loading skeleton
  final String? hint;
  final bool isLocked;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;
    final l10n = AppLocalizations.of(context)!;

    final cardContent = Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        child: Semantics(
          label: l10n.semanticsOpenStatCard,
          button: true,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
            child: Padding(
              padding: EdgeInsets.all(density.cardPad),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 20, color: colors.inkSoft),
                  SizedBox(height: HoomiSpacing.sm),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: colors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (value == null) ...[
                    Container(
                      width: 64,
                      height: 22,
                      decoration: BoxDecoration(
                        color: colors.surfaceAlt,
                        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 13,
                      margin: const EdgeInsets.only(top: 4),
                      decoration: BoxDecoration(
                        color: colors.surfaceAlt,
                        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                      ),
                    ),
                  ] else ...[
                    Text(
                      value!,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: colors.ink,
                      ),
                    ),
                    if (hint != null) ...[
                      Text(
                        hint!,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (!isLocked) return cardContent;

    return Stack(
      children: [
        cardContent,
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              color: colors.accentSoft.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_outline, size: 24, color: colors.accent),
                const SizedBox(height: 4),
                Text(
                  'Upgrade to unlock',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: colors.accentInk,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
