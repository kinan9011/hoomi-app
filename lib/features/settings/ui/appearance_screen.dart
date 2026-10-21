import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/glass_options.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/data/shell_layout_controller.dart';
import '../../shell/models/shell_layout.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../../shell/widgets/sidebar_editor_sheet.dart';
import 'widgets/bar_shortcuts_editor.dart';
import 'widgets/language_selector_tile.dart';
import 'widgets/preset_cards.dart';

/// Look & feel (`AppearanceScreen`, `hoomi-screens2.jsx:254-315`): presets,
/// colours, glass, text size, spacing, Home layout, bottom bar (phones),
/// menu, reset and language. Every change applies live; sliders persist on
/// drag end only.
class AppearanceScreen extends ConsumerWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final s = ref.watch(appearanceNotifierProvider);
    final look = ref.read(appearanceNotifierProvider.notifier);
    final layout = ref.read(shellLayoutControllerProvider.notifier);

    void homePreset(HomePreset p, String toast) {
      layout.applyHomePreset(p);
      showHToast(context, toast);
    }

    Future<void> reset() async {
      final ok = await ConfirmDeleteSheet.show(
        context,
        icon: Icons.restart_alt_rounded,
        title: l10n.appearanceResetTitle,
        description: l10n.appearanceResetBody,
        destructiveLabel: l10n.appearanceResetConfirm,
      );
      if (!ok || !context.mounted) return;
      await look.resetToDefault();
      // Stamps updatedAt like any edit, so the reset syncs too.
      layout.replaceAll(defaultShellLayout());
      if (context.mounted) showHToast(context, l10n.appearanceResetDone);
    }

    final customHex = s.hasCustomAccent
        ? s.customAccentHex!
        : hoomiColorToHex(g.accent);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        // Outside the shell: back pops, or lands on More after a deep link.
        top: GlassTopBar(
          leading: TopBarLeading.back,
          onLeading: () =>
              context.canPop() ? context.pop() : context.go(Routes.more_),
        ),
        children: [
          BigTitle(
            title: l10n.shellLookAndFeel,
            subtitle: l10n.appearanceSubtitle,
          ),
          SecTitle(title: l10n.appearanceStartFromStyle),
          PresetCards(
            selected: PresetCards.presetOf(s),
            onSelected: look.applyPreset,
          ),

          // ── Colours ──
          SecTitle(title: l10n.appearanceColours),
          _Group(
            children: [
              HSeg<ThemeMode>(
                value: s.themeMode,
                onChanged: look.setThemeMode,
                options: [
                  HSegOption(
                    value: ThemeMode.light,
                    label: l10n.themeLight,
                    icon: Icons.light_mode_rounded,
                  ),
                  HSegOption(
                    value: ThemeMode.dark,
                    label: l10n.themeDark,
                    icon: Icons.dark_mode_rounded,
                  ),
                  HSegOption(
                    value: ThemeMode.system,
                    label: l10n.themeSystem,
                    icon: Icons.brightness_auto_rounded,
                  ),
                ],
              ),
              _Sub(l10n.appearanceMainColour),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 4,
                runSpacing: 8,
                children: [
                  for (final (hue, name) in _hues(l10n))
                    _Swatch(
                      hue: hue,
                      name: name,
                      selected:
                          !s.hasCustomAccent && (s.accentHue - hue).abs() < 0.5,
                      onTap: () => look.setAccentHue(hue),
                    ),
                ],
              ),
              HSlider(
                step: 1,
                label: l10n.appearanceFineTuneColour,
                value: s.accentHue.roundToDouble().clamp(0, 359),
                min: 0,
                max: 359,
                format: (v) => '${v.round()}°',
                onChanged: (v) => look.setAccentHue(v, persist: false),
                onChangeEnd: (v) => look.setAccentHue(v),
              ),
              _Sub(l10n.appearanceCustomColour),
              Row(
                children: [
                  Expanded(
                    child: HoomiColorPickerField(
                      value: customHex,
                      // Cancel hands back the start colour: keep the hue.
                      onChanged: (hex) {
                        if (hex != customHex) look.setCustomAccentHex(hex);
                      },
                    ),
                  ),
                  if (s.hasCustomAccent) ...[
                    const SizedBox(width: 8),
                    HIconButton(
                      icon: Icons.close_rounded,
                      label: l10n.appearanceCustomAccentReset,
                      onPressed: () => look.setCustomAccentHex(null),
                    ),
                  ],
                ],
              ),
              _Sub(l10n.appearanceBackground),
              HSeg<HoomiBgStyle>(
                value: s.bgStyle,
                onChanged: look.setBgStyle,
                options: [
                  HSegOption(
                    value: HoomiBgStyle.blobs,
                    label: l10n.appearanceBgBlobs,
                    icon: Icons.bubble_chart_rounded,
                  ),
                  HSegOption(
                    value: HoomiBgStyle.gradient,
                    label: l10n.appearanceBgGradient,
                    icon: Icons.gradient_rounded,
                  ),
                  HSegOption(
                    value: HoomiBgStyle.plain,
                    label: l10n.appearanceBgPlain,
                    icon: Icons.crop_square_rounded,
                  ),
                ],
              ),
            ],
          ),

          // ── Glass & cards ──
          SecTitle(title: l10n.appearanceGlassCards),
          _Group(
            children: [
              HSeg<HoomiCardStyle>(
                value: s.cardStyle,
                onChanged: look.setCardStyle,
                options: [
                  HSegOption(
                    value: HoomiCardStyle.glass,
                    label: l10n.appearanceCardGlass,
                  ),
                  HSegOption(
                    value: HoomiCardStyle.solid,
                    label: l10n.appearanceCardSolid,
                  ),
                  HSegOption(
                    value: HoomiCardStyle.outline,
                    label: l10n.appearanceCardOutline,
                  ),
                ],
              ),
              HSlider(
                step: 1,
                label: l10n.appearanceBlur,
                value: s.blur.roundToDouble(),
                min: 0,
                max: 40,
                format: (v) => v == 0 ? l10n.appearanceBlurOff : '${v.round()}',
                onChanged: (v) => look.setBlur(v, persist: false),
                onChangeEnd: (v) => look.setBlur(v),
              ),
              HSlider(
                step: 1,
                label: l10n.appearanceCardCover,
                value: (s.opacity * 100).roundToDouble(),
                min: 15,
                max: 95,
                format: (v) => '${v.round()}%',
                onChanged: (v) => look.setOpacity(v / 100, persist: false),
                onChangeEnd: (v) => look.setOpacity(v / 100),
              ),
              _Sub(l10n.appearanceGlassColour),
              HSeg<HoomiGlassTint>(
                value: s.glassTint,
                onChanged: look.setGlassTint,
                options: [
                  HSegOption(
                    value: HoomiGlassTint.neutral,
                    label: l10n.appearanceTintNeutral,
                  ),
                  HSegOption(
                    value: HoomiGlassTint.accent,
                    label: l10n.appearanceTintTinted,
                  ),
                ],
              ),
              HSlider(
                step: 1,
                label: l10n.appearanceCornerRoundness,
                value: s.radius.roundToDouble(),
                min: 6,
                max: 32,
                format: (v) => v <= 10
                    ? l10n.appearanceCornerSharp
                    : v >= 26
                    ? l10n.appearanceCornerRound
                    : l10n.appearanceCornerSoft,
                onChanged: (v) => look.setRadius(v, persist: false),
                onChangeEnd: (v) => look.setRadius(v),
              ),
            ],
          ),

          // ── Text size ──
          SecTitle(title: l10n.appearanceTextSize),
          _Group(
            children: [
              HSeg<HoomiTextSize>(
                value: s.textSize,
                onChanged: look.setTextSize,
                options: [
                  HSegOption(
                    value: HoomiTextSize.standard,
                    label: l10n.appearanceTextSizeStandard,
                  ),
                  HSegOption(
                    value: HoomiTextSize.large,
                    label: l10n.appearanceTextSizeLarge,
                  ),
                  HSegOption(
                    value: HoomiTextSize.xl,
                    label: l10n.appearanceTextSizeLargest,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                l10n.appearanceTextSample,
                style: hText(context, 16, color: g.inkSoft, height: 1.45),
              ),
            ],
          ),

          // ── Spacing (density, kept from the old app) ──
          SecTitle(title: l10n.appearanceSpacing),
          _Group(
            children: [
              HSeg<HoomiDensity>(
                value: s.density,
                onChanged: look.setDensity,
                options: [
                  HSegOption(
                    value: HoomiDensity.compact,
                    label: l10n.appearanceDensityCompact,
                  ),
                  HSegOption(
                    value: HoomiDensity.comfortable,
                    label: l10n.appearanceDensityComfortable,
                  ),
                  HSegOption(
                    value: HoomiDensity.cozy,
                    label: l10n.appearanceDensityCozy,
                  ),
                ],
              ),
            ],
          ),

          // ── Home screen ──
          SecTitle(title: l10n.appearanceHomeScreen),
          _Group(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(2, 0, 2, 10),
                child: Text(
                  l10n.appearanceHomeHint,
                  style: hText(context, 14, color: g.inkSoft, height: 1.4),
                ),
              ),
              OptionCardGrid(
                children: [
                  OptionCard(
                    selected: null,
                    icon: Icons.apps_rounded,
                    title: l10n.homePresetIcons,
                    onTap: () => homePreset(
                      HomePreset.icons,
                      l10n.appearanceHomeSetIcons,
                    ),
                  ),
                  OptionCard(
                    selected: null,
                    icon: Icons.dashboard_rounded,
                    title: l10n.homePresetWidgets,
                    onTap: () => homePreset(
                      HomePreset.widgets,
                      l10n.appearanceHomeSetWidgets,
                    ),
                  ),
                  OptionCard(
                    selected: null,
                    icon: Icons.view_quilt_rounded,
                    title: l10n.homePresetMix,
                    onTap: () =>
                        homePreset(HomePreset.mix, l10n.appearanceHomeSetMix),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              HButton.tonal(
                full: true,
                icon: Icons.edit_rounded,
                label: l10n.appearanceGoToHomeEdit,
                onPressed: () => context.go(Routes.dashboard_),
              ),
            ],
          ),

          // ── Bottom bar (phones only, D7 compact < 600) ──
          if (context.isCompact) ...[
            SecTitle(title: l10n.appearanceBottomBar),
            _Group(
              children: [
                HSeg<HoomiBarStyle>(
                  value: s.barStyle,
                  onChanged: look.setBarStyle,
                  options: [
                    HSegOption(
                      value: HoomiBarStyle.floating,
                      label: l10n.appearanceBarFloating,
                    ),
                    HSegOption(
                      value: HoomiBarStyle.docked,
                      label: l10n.appearanceBarDocked,
                    ),
                  ],
                ),
                _Sub(l10n.appearanceShortcuts),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(2, 0, 2, 10),
                  child: Text(
                    l10n.appearanceShortcutsNote,
                    style: hText(context, 13.5, color: g.inkSoft),
                  ),
                ),
                const BarShortcutsEditor(),
              ],
            ),
          ],

          // ── Menu & sidebar ──
          SecTitle(title: l10n.appearanceMenuSidebar),
          HButton.glass(
            full: true,
            icon: Icons.menu_open_rounded,
            label: l10n.shellEditMenu,
            onPressed: () => showSidebarEditor(context),
          ),
          const SizedBox(height: 18),
          HButton.glass(
            full: true,
            icon: Icons.restart_alt_rounded,
            label: l10n.dashboardCustomizeReset,
            onPressed: reset,
          ),

          // ── Language (kept here too) ──
          const SizedBox(height: 18),
          const GlassCard(
            padding: EdgeInsets.symmetric(vertical: 4),
            child: LanguageSelectorTile(),
          ),
        ],
      ),
    );
  }
}

/// The design's seven accent swatches (`HHUES`, `hoomi-screens2.jsx:231`).
List<(double, String)> _hues(AppLocalizations l10n) => [
  (340, l10n.appearanceHuePink),
  (25, l10n.appearanceHueCoral),
  (60, l10n.appearanceHueAmber),
  (150, l10n.appearanceHueGreen),
  (185, l10n.appearanceHueTeal),
  (250, l10n.appearanceHueBlue),
  (290, l10n.appearanceHueViolet),
];

/// Design `grp(...)` body: a 14-padded glass card.
class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => GlassCard(
    padding: const EdgeInsets.all(14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    ),
  );
}

/// Design `sub(...)`: 14/700 inkSoft label inside a group.
class _Sub extends StatelessWidget {
  const _Sub(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(2, 14, 2, 8),
    child: Text(
      text,
      style: hText(
        context,
        14,
        weight: FontWeight.w700,
        color: context.glass.inkSoft,
      ),
    ),
  );
}

/// 40 px accent swatch in a 44 px tap target, double ring and check when on.
class _Swatch extends StatelessWidget {
  const _Swatch({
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
