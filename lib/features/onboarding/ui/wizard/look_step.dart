import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/glass_options.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../settings/ui/widgets/preset_cards.dart';
import 'wizard_parts.dart';

/// "Pick a look" (`hoomi-screens2.jsx:393-400`): presets, text size and the
/// main colour. Every choice goes straight through [AppearanceNotifier], so
/// it shows at once and is kept on the device (appearance isn't per
/// account, so it needs no draft or flush).
class LookStep extends ConsumerWidget {
  const LookStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final s = ref.watch(appearanceNotifierProvider);
    final look = ref.read(appearanceNotifierProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StepHeading(
          title: l.onboardingLookTitle,
          subtitle: l.onboardingLookSubtitle,
        ),
        PresetCards(
          selected: PresetCards.presetOf(s),
          onSelected: look.applyPreset,
        ),
        StepLabel(l.appearanceTextSize),
        HSeg<HoomiTextSize>(
          value: s.textSize,
          onChanged: look.setTextSize,
          options: [
            HSegOption(
              value: HoomiTextSize.standard,
              label: l.appearanceTextSizeStandard,
            ),
            HSegOption(
              value: HoomiTextSize.large,
              label: l.appearanceTextSizeLarge,
            ),
            HSegOption(
              value: HoomiTextSize.xl,
              label: l.appearanceTextSizeLargest,
            ),
          ],
        ),
        StepLabel(l.appearanceMainColour),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          runSpacing: 4,
          children: [
            for (final (hue, name) in [
              (340.0, l.appearanceHuePink),
              (25.0, l.appearanceHueCoral),
              (60.0, l.appearanceHueAmber),
              (150.0, l.appearanceHueGreen),
              (185.0, l.appearanceHueTeal),
              (250.0, l.appearanceHueBlue),
              (290.0, l.appearanceHueViolet),
            ])
              _Swatch(
                key: ValueKey('wizard.hue.${hue.round()}'),
                hue: hue,
                name: name,
                selected: !s.hasCustomAccent && (s.accentHue - hue).abs() < 0.5,
                onTap: () => look.setAccentHue(hue),
              ),
          ],
        ),
      ],
    );
  }
}

/// 40 px accent swatch in a 44 px tap target, double ring and check when on
/// (same look as Look & feel's main colour row).
class _Swatch extends StatelessWidget {
  const _Swatch({
    super.key,
    required this.hue,
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final double hue;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = HoomiColors.oklch(0.64, 0.17, hue);
    final ring = context.glass.dark ? const Color(0xFF222222) : Colors.white;
    return Tooltip(
      message: name,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        selected: selected,
        label: name,
        onTap: onTap,
        excludeSemantics: true,
        child: InkResponse(
          onTap: onTap,
          radius: 24,
          child: SizedBox.square(
            dimension: 44,
            child: Center(
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  boxShadow: selected
                      ? [
                          BoxShadow(color: color, spreadRadius: 5.5),
                          BoxShadow(color: ring, spreadRadius: 3),
                        ]
                      : null,
                ),
                child: selected
                    ? const Icon(
                        Icons.check_rounded,
                        size: 20,
                        color: Colors.white,
                      )
                    : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
