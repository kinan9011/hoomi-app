import 'package:flutter/material.dart';

import '../../core/theme/hoomi_colors.dart';
import '../../core/theme/hoomi_spacing.dart';
import '../../l10n/app_localizations.dart';
import 'module_definitions.dart';

/// Grid layout for every [ModuleCard] picker (onboarding + Settings).
///
/// Tiles keep a minimum width so labels like "Abonnement-Tracker" wrap by
/// word instead of by letter, and the height grows with the text scale — a
/// fixed aspect ratio clipped the description and the "Always on" chip.
SliverGridDelegate moduleGridDelegate(BuildContext context) {
  final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
  return SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 160 * scale,
    mainAxisExtent: 150 * scale,
    mainAxisSpacing: HoomiSpacing.sm,
    crossAxisSpacing: HoomiSpacing.sm,
  );
}

class ModuleCard extends StatelessWidget {
  const ModuleCard({
    super.key,
    required this.module,
    required this.enabled,
    required this.locked,
    required this.onToggle,
  });

  final HoomiModule module;
  final bool enabled;
  final bool locked;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final lockedLabel = l10n.onboardingStepModulesCoreLocked;

    final card = InkWell(
      onTap: locked ? null : onToggle,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Ink(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        decoration: BoxDecoration(
          color: enabled ? colors.accentSoft : colors.surface,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(
            color: enabled ? colors.accent : colors.hairline,
            width: enabled ? 1.5 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  module.icon,
                  color: enabled ? colors.accent : colors.inkMuted,
                  size: 28,
                ),
                if (module.isPremium)
                  PositionedDirectional(
                    end: -6,
                    top: -6,
                    child: Icon(
                      Icons.lock_outline,
                      size: 14,
                      color: colors.inkMuted,
                      semanticLabel: l10n.payTierPremium,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              module.shortLabel(l10n),
              style: TextStyle(
                color: colors.ink,
                fontSize: 13,
                fontWeight: enabled ? FontWeight.w600 : FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Flexible(
              child: Text(
                module.description(l10n),
                style: TextStyle(color: colors.inkMuted, fontSize: 11),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (locked) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.xs,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                ),
                child: Text(
                  lockedLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: colors.accent,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );

    // One switch-like node for screen readers: "Recipes, on" / "always on".
    return Semantics(
      container: true,
      button: true,
      toggled: enabled,
      enabled: !locked,
      child: locked ? Tooltip(message: lockedLabel, child: card) : card,
    );
  }
}
