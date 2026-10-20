import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_glass.dart';
import 'glass_text.dart';

/// Short confirmation pill (`Toast`, `hoomi-core.jsx:455`): centred, 2.2 s,
/// 110 from the bottom on phones (above the bar) or 32 on desktop.
/// Replaces any toast already showing. Drawn in the root overlay (design
/// z-index 90), so it shows above open sheets and dialogs.
void showHToast(
  BuildContext context,
  String message, {
  IconData icon = Icons.check_circle_rounded,
}) {
  // Navigator.maybeOf also accepts a navigator's own context (callers pass
  // one when their sheet context is about to go away).
  final overlay =
      Navigator.maybeOf(context, rootNavigator: true)?.overlay ??
      Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;
  final g = context.glass;
  final desk = MediaQuery.sizeOf(context).width >= 900;
  final bg = g.dark
      ? HoomiColors.oklch(0.95, 0.01, 0)
      : HoomiColors.oklch(0.22, 0.02, 0);
  final fg = g.dark ? const Color(0xFF111111) : Colors.white;
  final style = hText(context, 14.5, weight: FontWeight.w700, color: fg);
  _toast?.remove();
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (context) => _Toast(
      onDone: () {
        if (_toast == entry) _toast = null;
        entry.remove();
      },
      child: PositionedDirectional(
        start: 16,
        end: 16,
        // Above the keyboard when it is open.
        bottom:
            (desk ? 32 : 110) +
            math.max(
              MediaQuery.paddingOf(context).bottom,
              MediaQuery.viewInsetsOf(context).bottom,
            ),
        child: IgnorePointer(
          child: Center(
            child: Semantics(
              liveRegion: true,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: const [
                    BoxShadow(
                      offset: Offset(0, 10),
                      blurRadius: 30,
                      color: Color(0x40000000),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 20, color: fg),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        message,
                        style: style,
                        // The root overlay sits outside any Material.
                        textDirection: Directionality.maybeOf(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  _toast = entry;
  overlay.insert(entry);
}

OverlayEntry? _toast;

/// Owns the 2.2 s timer, so it dies with the overlay (no stray timers).
class _Toast extends StatefulWidget {
  const _Toast({required this.onDone, required this.child});

  final VoidCallback onDone;
  final Widget child;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2200), widget.onDone);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
