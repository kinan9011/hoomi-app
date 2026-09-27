import 'package:flutter/material.dart';

import '../../core/theme/hoomi_colors.dart';
import '../../core/theme/hoomi_spacing.dart';
import '../../l10n/app_localizations.dart';
import 'module_definitions.dart';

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
    final lockedLabel = AppLocalizations.of(
      context,
    )!.onboardingStepModulesCoreLocked;

    return Tooltip(
      message: locked ? lockedLabel : '',
      child: InkWell(
        onTap: locked ? null : onToggle,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Container(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            border: Border.all(
              color: enabled ? colors.accent : colors.hairline,
              width: enabled ? 1.5 : 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                module.icon,
                color: enabled ? colors.accent : colors.inkMuted,
                size: 28,
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                module.label(AppLocalizations.of(context)!),
                style: TextStyle(
                  color: colors.ink,
                  fontSize: 12,
                  fontWeight: enabled ? FontWeight.w600 : FontWeight.w400,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (locked) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.xs,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: colors.accentSoft,
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                  ),
                  child: Text(
                    lockedLabel,
                    style: TextStyle(
                      color: colors.accent,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
