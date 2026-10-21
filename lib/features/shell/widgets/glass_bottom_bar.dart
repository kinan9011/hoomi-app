import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/routing/bottom_nav_destinations.dart';
import '../../../core/theme/glass_options.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../data/module_nav_tree.dart';
import '../data/shell_layout_controller.dart';

/// Bottom bar (`BottomBar`, `hoomi-core.jsx:352-384`): Home, the user's
/// usable bar shortcuts, More, and the Scan button. Floating = a glass pill
/// inset 12/12/26 with Scan at the end; docked = full width, top radius
/// `min(r, 24)`, Scan raised.
class GlassBottomBar extends ConsumerWidget {
  const GlassBottomBar({super.key, required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = context.glass;
    final layout = ref.watch(shellLayoutControllerProvider);
    final usable = ref.watch(shellModulesProvider);
    final destinations = bottomNavFor(visibleBarSlots(layout, usable));
    final active = activeDestination(destinations, currentRoute);
    final tabs = [
      for (final d in destinations)
        Expanded(
          child: _Tab(
            destination: d,
            selected: identical(d, active),
            onTap: () => context.go(d.route),
          ),
        ),
    ];
    final safe = MediaQuery.paddingOf(context).bottom;

    if (g.barStyle == HoomiBarStyle.floating) {
      final pill = BorderRadius.circular(999);
      return Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, math.max(26, safe)),
        child: Row(
          children: [
            Expanded(
              child: GlassSurface(
                decoration: g.chrome.copyWith(borderRadius: pill),
                blur: g.barBlur,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  child: Row(children: tabs),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const _ScanButton(),
          ],
        ),
      );
    }

    final r = Radius.circular(math.min(g.radius, 24));
    // The Scan button pokes ~8 px above the bar (CSS `margin-top: -26` in a
    // centred row); the glass starts below that so taps on it still land.
    return Stack(
      children: [
        PositionedDirectional(
          start: 0,
          end: 0,
          top: 8,
          bottom: 0,
          child: GlassSurface(
            decoration: g.chrome.copyWith(
              borderRadius: BorderRadius.vertical(top: r),
              border: Border(top: BorderSide(color: g.rim)),
            ),
            blur: g.barBlur,
            child: const SizedBox.expand(),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            10,
            0,
            10,
            math.max(30, safe),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final t in tabs) ...[t, const SizedBox(width: 4)],
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: _ScanButton(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final BottomNavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final color = selected ? g.accentText : g.inkSoft;
    final label = destination.label(l10n);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: Pressable(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(2, 7, 2, 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 200),
                width: 52,
                height: 30,
                decoration: BoxDecoration(
                  color: selected ? g.accentSoft : Colors.transparent,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Icon(
                  selected ? destination.activeIcon : destination.icon,
                  size: 23,
                  color: color,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(
                  context,
                  11.5,
                  weight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: color,
                ).copyWith(fontSize: math.min(11.5 * g.textScale, 13)),
                // The design caps tab labels at 13 px; let OS text size
                // add only a little on top so five tabs still fit.
                textScaler: MediaQuery.textScalerOf(
                  context,
                ).clamp(maxScaleFactor: 1.15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 62 px gradient Scan button with the accent glow.
class _ScanButton extends StatelessWidget {
  const _ScanButton();

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final label = AppLocalizations.of(context)!.shellScanCode;
    void scan() => context.push(Routes.scan_);
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        onTap: scan,
        child: Pressable(
          onTap: scan,
          customBorder: const CircleBorder(),
          child: Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                // CSS 160deg.
                begin: const Alignment(-0.34, -0.94),
                end: const Alignment(0.34, 0.94),
                colors: [g.accent, g.accentDeep],
              ),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 8),
                  blurRadius: 22,
                  color: HoomiColors.oklch(0.55, 0.18, g.hue, 0.45),
                ),
              ],
            ),
            child: Icon(
              Icons.qr_code_scanner_rounded,
              size: 28,
              color: g.accentInk,
            ),
          ),
        ),
      ),
    );
  }
}
