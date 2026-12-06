import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'scan_result_view.dart';

/// What the phone scanner is looking for (`PhoneScanner` mode pill,
/// `hoomi-screens1.jsx:280`).
enum ScanMode { things, food }

/// Camera-view backdrop colour behind the preview (`#0d0d10`).
const Color kScanBackdrop = Color(0xFF0D0D10);

/// The dark translucent look of every control drawn over the camera
/// (`dark`, `hoomi-screens1.jsx:269`): `oklch(.25 .01 0 / .55)`, blur 16,
/// 1 px `oklch(1 0 0 / .18)` rim, white text.
BoxDecoration scanDarkDecoration({Color? color}) => BoxDecoration(
  color: color ?? HoomiColors.oklch(0.25, 0.01, 0, 0.55),
  borderRadius: BorderRadius.circular(999),
  border: Border.all(color: HoomiColors.oklch(1, 0, 0, 0.18)),
);

/// Controls over the live camera preview (`PhoneScanner`,
/// `hoomi-screens1.jsx:257-311`): Close and Light at the top, the
/// Things/Food pill, the 260 px viewfinder with its dimmed surround and
/// animated scanline, the hint, and "Type the code instead" — or, once a
/// code resolved, the [result] card in its place.
///
/// Purely visual: the camera preview sits underneath and the owner handles
/// every callback.
class ScanOverlay extends StatelessWidget {
  const ScanOverlay({
    super.key,
    required this.mode,
    required this.onMode,
    required this.torch,
    required this.onTorch,
    required this.onClose,
    required this.onType,
    this.result,
    this.showModes = true,
    this.torchAvailable = true,
    this.hint,
    this.closeTooltip,
    this.trailing,
    this.busy = false,
  });

  final ScanMode mode;
  final ValueChanged<ScanMode> onMode;

  /// Whether the flashlight is on.
  final bool torch;
  final VoidCallback onTorch;
  final VoidCallback onClose;

  /// Opens manual code entry.
  final VoidCallback onType;

  /// Card shown at the bottom once a code resolved; hides the scanline and
  /// the "Type the code instead" button.
  final ScanResultView? result;

  /// Shows the Things/Food pill.
  final bool showModes;

  /// Hides the Light button when the camera has no torch.
  final bool torchAvailable;

  /// Replaces the mode's hint (spool scanner, food barcode screen).
  final String? hint;

  /// Tooltip / screen-reader label of the Close button.
  final String? closeTooltip;

  /// Extra round control left of Light (e.g. switch camera).
  final Widget? trailing;

  /// A code is being handled: Light and "Type the code instead" are
  /// disabled and the latter shows a spinner.
  final bool busy;

  /// Design frame edge.
  static const double frameSize = 260;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
    return BackdropGroup(
      child: LayoutBuilder(
        builder: (context, c) {
          final size = c.biggest;
          final textScale = mq.textScaler.scale(1);
          // Design top 56 (below a 47 px status bar); never under a taller
          // notch.
          final top = math.max(56.0, mq.padding.top + 8);
          final frameTop = top + 174;
          final hintReserve = 72 * math.min(textScale, 1.5);
          final bottomReserve = mq.padding.bottom + 40 + 52 + 16;
          final side = math
              .min(
                frameSize,
                math.min(
                  size.width - 48,
                  size.height - frameTop - bottomReserve - hintReserve,
                ),
              )
              .clamp(140.0, frameSize)
              .toDouble();
          final hintTop = frameTop + side + 22;
          final hintBottom = bottomReserve - 4;
          final hintHeight = math.max(48.0, size.height - hintTop - hintBottom);
          final narrow = size.width < 360;

          // [ScanFrame]'s dim paints far past the frame; keep it inside
          // this overlay whatever surrounds it.
          return ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                PositionedDirectional(
                  top: frameTop,
                  start: (size.width - side) / 2,
                  width: side,
                  height: side,
                  child: IgnorePointer(
                    child: ScanFrame(size: side, scanning: result == null),
                  ),
                ),
                PositionedDirectional(
                  top: hintTop,
                  start: 24,
                  end: 24,
                  height: hintHeight,
                  child: _Hint(
                    text:
                        hint ??
                        (mode == ScanMode.things
                            ? l10n.scanHintThings
                            : l10n.scanHintFood),
                    sub: l10n.scanHintAuto,
                  ),
                ),
                PositionedDirectional(
                  top: top,
                  start: 16,
                  end: 16,
                  child: _ClampText(
                    child: Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: ScanDarkButton(
                              icon: Icons.close_rounded,
                              label: l10n.commonClose,
                              tooltip:
                                  closeTooltip ?? l10n.closeScannerSemantic,
                              onPressed: onClose,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        if (trailing != null) ...[
                          trailing!,
                          if (torchAvailable) const SizedBox(width: 10),
                        ],
                        if (torchAvailable)
                          Semantics(
                            toggled: torch,
                            child: ScanDarkButton(
                              icon: torch
                                  ? Icons.flashlight_on_rounded
                                  : Icons.flashlight_off_rounded,
                              label: narrow ? null : l10n.scanLight,
                              tooltip: torch
                                  ? l10n.torchToggleSemanticOff
                                  : l10n.torchToggleSemanticOn,
                              active: torch,
                              onPressed: busy ? null : onTorch,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                if (showModes)
                  PositionedDirectional(
                    top: top + 64,
                    start: 16,
                    end: 16,
                    child: Center(
                      child: _ClampText(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: _ModePill(mode: mode, onMode: onMode),
                        ),
                      ),
                    ),
                  ),
                if (result == null)
                  PositionedDirectional(
                    start: 16,
                    end: 16,
                    bottom: 40 + mq.padding.bottom,
                    child: Center(
                      child: _ClampText(
                        child: ScanDarkButton(
                          icon: Icons.keyboard_rounded,
                          label: l10n.scanTypeInstead,
                          onPressed: busy ? null : onType,
                          busy: busy,
                          tall: true,
                        ),
                      ),
                    ),
                  )
                else
                  PositionedDirectional(
                    start: 10,
                    end: 10,
                    bottom: 26 + mq.padding.bottom,
                    child: result!,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Keeps controls drawn over the camera within their fixed slots at large
/// system text sizes.
class _ClampText extends StatelessWidget {
  const _ClampText({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      MediaQuery.withClampedTextScaling(maxScaleFactor: 1.3, child: child);
}

/// Pill button in the dark camera style: 46 high (52 with [tall]), icon +
/// optional [label]. Icon-only when [label] is null.
class ScanDarkButton extends StatelessWidget {
  const ScanDarkButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.label,
    this.tooltip,
    this.active = false,
    this.tall = false,
    this.busy = false,
  });

  final IconData icon;
  final String? label;
  final String? tooltip;
  final VoidCallback? onPressed;

  /// The lit flashlight look: `oklch(.95 .1 95)` with dark ink.
  final bool active;
  final bool tall;

  /// Shows a spinner in place of the icon.
  final bool busy;

  @override
  Widget build(BuildContext context) {
    // Disabled: fade the content, not the surface (an Opacity layer would
    // cut the backdrop blur off).
    final fg = (active ? const Color(0xFF111111) : Colors.white).withValues(
      alpha: onPressed == null ? 0.5 : 1,
    );
    final hasLabel = label != null;
    final pill = BorderRadius.circular(999);
    Widget button = Semantics(
      button: true,
      enabled: onPressed != null,
      label: hasLabel ? null : tooltip,
      child: Pressable(
        onTap: onPressed,
        borderRadius: pill,
        child: GlassSurface(
          blur: 16,
          decoration: scanDarkDecoration(
            color: active ? HoomiColors.oklch(0.95, 0.1, 95) : null,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: tall ? 52 : 46,
              minWidth: tall ? 52 : 46,
            ),
            child: Padding(
              padding: hasLabel
                  ? EdgeInsetsDirectional.fromSTEB(
                      tall ? 22 : 12,
                      6,
                      tall ? 22 : 16,
                      6,
                    )
                  : EdgeInsets.zero,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (busy)
                    SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: fg,
                      ),
                    )
                  else
                    Icon(icon, size: 24, color: fg),
                  if (hasLabel) ...[
                    SizedBox(width: tall ? 8 : 6),
                    Flexible(
                      child: Text(
                        label!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: hText(
                          context,
                          tall ? 15.5 : 15,
                          weight: FontWeight.w700,
                          color: fg,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    if (tooltip != null) {
      button = Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}

class _ModePill extends StatelessWidget {
  const _ModePill({required this.mode, required this.onMode});

  final ScanMode mode;
  final ValueChanged<ScanMode> onMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final options = [
      (ScanMode.things, l10n.scanModeThings, Icons.inventory_2_rounded),
      (ScanMode.food, l10n.scanModeFood, Icons.kitchen_rounded),
    ];
    return GlassSurface(
      blur: 16,
      decoration: scanDarkDecoration(),
      child: Padding(
        // 2 + 44 + 2: the design's 4 + 40 + 4 pill height, with a 44 px
        // hit area per segment.
        padding: const EdgeInsets.all(2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (i, (value, label, icon)) in options.indexed) ...[
              if (i > 0) const SizedBox(width: 2),
              _ModeButton(
                label: label,
                icon: icon,
                selected: mode == value,
                onTap: () => onMode(value),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? const Color(0xFF111111) : Colors.white;
    final pill = BorderRadius.circular(999);
    return Semantics(
      button: true,
      selected: selected,
      child: Pressable(
        onTap: onTap,
        borderRadius: pill,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: pill,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18, color: fg),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: hText(
                      context,
                      14,
                      weight: FontWeight.w700,
                      color: fg,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint({required this.text, required this.sub});

  final String text;
  final String sub;

  @override
  Widget build(BuildContext context) {
    const shadow = [Shadow(blurRadius: 8, color: Color(0x99000000))];
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.5,
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Semantics(
          liveRegion: true,
          child: Column(
            children: [
              Text(
                text,
                textAlign: TextAlign.center,
                style: hText(
                  context,
                  17,
                  weight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.4,
                ).copyWith(shadows: shadow),
              ),
              const SizedBox(height: 4),
              Text(
                sub,
                textAlign: TextAlign.center,
                style: hText(
                  context,
                  14,
                  color: Colors.white.withValues(alpha: 0.85),
                ).copyWith(shadows: shadow),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The viewfinder: four 34 px white corners (5 px, radius 28), the
/// `oklch(0 0 0 / .45)` dim painted *outside* the frame (CSS
/// `box-shadow: 0 0 0 2000px`) and the accent scanline sweeping 24 →
/// size − 28 every 2.4 s (`hmScan`, `Hoomi Redesign.html:27-30`). The
/// scanline is hidden when not [scanning] and under reduce-motion.
///
/// The dim is painted up to 4000 px beyond this widget's bounds (so it
/// covers the camera around the frame), and a [Stack] does not clip paint:
/// always put the frame inside a [ClipRect] the size of the camera area.
/// [ScanOverlay] clips itself; other owners (the food barcode camera view)
/// must do the same, or the dim covers neighbouring panels.
class ScanFrame extends StatefulWidget {
  const ScanFrame({
    super.key,
    this.size = ScanOverlay.frameSize,
    this.scanning = true,
  });

  final double size;
  final bool scanning;

  /// Finds the scanline in tests.
  static const scanlineKey = ValueKey('scan-frame-scanline');

  @override
  State<ScanFrame> createState() => _ScanFrameState();
}

class _ScanFrameState extends State<ScanFrame>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sweep = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    _sync();
  }

  @override
  void didUpdateWidget(ScanFrame old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final run = widget.scanning && !_still;
    if (run && !_sweep.isAnimating) {
      _sweep.repeat();
    } else if (!run && _sweep.isAnimating) {
      _sweep.stop();
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = context.glass.accent;
    final size = widget.size;
    return CustomPaint(
      painter: _FramePainter(radius: 28 * size / ScanOverlay.frameSize),
      child: SizedBox.square(
        dimension: size,
        child: widget.scanning && !_still
            ? AnimatedBuilder(
                animation: _sweep,
                builder: (context, child) {
                  // 0 → 1 → 0 with ease-in-out, like the CSS keyframes.
                  final t = _sweep.value;
                  final leg = t < 0.5 ? t * 2 : (1 - t) * 2;
                  final y = 24 + (size - 52) * Curves.easeInOut.transform(leg);
                  return Stack(
                    children: [
                      PositionedDirectional(
                        start: 20,
                        end: 20,
                        top: y,
                        height: 3,
                        child: child!,
                      ),
                    ],
                  );
                },
                child: DecoratedBox(
                  key: ScanFrame.scanlineKey,
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(3),
                    boxShadow: [BoxShadow(color: accent, blurRadius: 18)],
                  ),
                ),
              )
            : null,
      ),
    );
  }
}

class _FramePainter extends CustomPainter {
  const _FramePainter({required this.radius});

  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final frame = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final dim = Path.combine(
      PathOperation.difference,
      Path()..addRect((Offset.zero & size).inflate(4000)),
      Path()..addRRect(frame),
    );
    canvas.drawPath(dim, Paint()..color = const Color(0x73000000));

    // CSS draws the 5 px border inside the 34 px box with an outer radius
    // of 28; stroke along the middle of that band.
    const w = 5.0;
    const len = 34.0;
    const half = w / 2;
    final r = math.max(radius - half, 0.0);
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w;
    final s = size;
    final corners = [
      Path()
        ..moveTo(half, len)
        ..lineTo(half, half + r)
        ..arcToPoint(Offset(half + r, half), radius: Radius.circular(r))
        ..lineTo(len, half),
      Path()
        ..moveTo(s.width - len, half)
        ..lineTo(s.width - half - r, half)
        ..arcToPoint(
          Offset(s.width - half, half + r),
          radius: Radius.circular(r),
        )
        ..lineTo(s.width - half, len),
      Path()
        ..moveTo(s.width - half, s.height - len)
        ..lineTo(s.width - half, s.height - half - r)
        ..arcToPoint(
          Offset(s.width - half - r, s.height - half),
          radius: Radius.circular(r),
        )
        ..lineTo(s.width - len, s.height - half),
      Path()
        ..moveTo(len, s.height - half)
        ..lineTo(half + r, s.height - half)
        ..arcToPoint(
          Offset(half, s.height - half - r),
          radius: Radius.circular(r),
        )
        ..lineTo(half, s.height - len),
    ];
    for (final p in corners) {
      canvas.drawPath(p, paint);
    }
  }

  @override
  bool shouldRepaint(_FramePainter old) => old.radius != radius;
}

/// Round dark "Switch camera" control for the [ScanOverlay] top row.
class ScanSwitchCameraButton extends StatelessWidget {
  const ScanSwitchCameraButton({super.key, required this.onPressed});

  /// `null` disables it (while a code is being handled).
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => ScanDarkButton(
    icon: Icons.cameraswitch_rounded,
    tooltip: AppLocalizations.of(context)!.scannerSwitchCamera,
    onPressed: onPressed,
  );
}
