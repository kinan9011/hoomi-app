import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/widgets/one_ui.dart';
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

    // Accessibility: Provide meaningful context for screen readers
    final semanticValue = value == null
        ? 'Loading'
        : isLocked
        ? 'Locked'
        : '$value. ${hint ?? ''}';

    final cardContent = Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
        // Subtle shadow for depth conforming to One UI specifications
        boxShadow: [
          BoxShadow(
            color: colors.ink.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
        clipBehavior: Clip.hardEdge, // Prevents InkWell ripple bleed
        child: Semantics(
          label: '${l10n.semanticsOpenStatCard} $label',
          value: semanticValue,
          button: true,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(density.cardPad),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min, // Hug content tightly
                children: [
                  Icon(icon, size: 20, color: colors.inkSoft),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight:
                          FontWeight.w500, // Slightly bolder for legibility
                      color: colors.inkMuted,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  if (value == null)
                    _buildSkeleton(colors)
                  else ...[
                    Text(
                      value!,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: colors.ink,
                        letterSpacing: -0.5, // UI Polish: tighter numbers
                      ),
                      maxLines: 1,
                      overflow: TextOverflow
                          .ellipsis, // Prevents layout breaking on huge values
                    ),
                    if (hint != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        hint!,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: colors.inkMuted,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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

        // Premium Locked Blur Overlay
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 4.0,
                sigmaY: 4.0,
              ), // UI Polish: Blur effect
              child: Container(
                decoration: BoxDecoration(
                  color: colors.surface.withValues(
                    alpha: 0.6,
                  ), // Adapts to light/dark mode better
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_outline, size: 24, color: colors.accent),
                    const SizedBox(height: 4),
                    Text(
                      l10n.upgradeToUnlock,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color:
                            colors.accent, // Match icon color for consistency
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Re-apply InkWell over the lock so tapping a locked card
        // still shows a ripple if it triggers a premium Paywall sheet.
        Positioned.fill(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
              onTap: onTap,
            ),
          ),
        ),
      ],
    );
  }

  // Refactored skeleton to keep the build method clean
  Widget _buildSkeleton(HoomiColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
      ],
    );
  }
}
