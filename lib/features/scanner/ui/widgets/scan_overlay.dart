import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';

/// Camera preview with a dimmed scrim and a centred viewfinder.
///
/// The scan window is also passed to [MobileScanner] so only codes inside the
/// frame are detected (avoids picking up a neighbouring label).
class ScanOverlay extends StatelessWidget {
  const ScanOverlay({
    super.key,
    required this.controller,
    required this.onDetect,
  });

  final MobileScannerController controller;
  final void Function(BarcodeCapture) onDetect;

  /// Viewfinder edge for the available [size]: 70% of the shortest side,
  /// clamped to 200–320dp so it fits small phones and is not huge on tablets.
  static double scanSizeFor(Size size) =>
      (size.shortestSide * 0.7).clamp(200.0, 320.0).toDouble();

  @override
  Widget build(BuildContext context) {
    final accent =
        Theme.of(context).extension<HoomiColors>()?.accent ??
        Theme.of(context).colorScheme.primary;
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final scanSize = math.min(scanSizeFor(size), size.shortestSide);
        final scanWindow = Rect.fromCenter(
          // Slightly above centre so the bottom controls do not cover it.
          center: Offset(size.width / 2, size.height * 0.45),
          width: scanSize,
          height: scanSize,
        );

        return Stack(
          fit: StackFit.expand,
          children: [
            MobileScanner(
              controller: controller,
              fit: BoxFit.cover,
              scanWindow: scanWindow,
              onDetect: onDetect,
            ),
            ValueListenableBuilder<MobileScannerState>(
              valueListenable: controller,
              builder: (context, state, child) {
                if (!state.isInitialized || !state.isRunning) {
                  return const SizedBox.shrink();
                }

                return IgnorePointer(
                  child: CustomPaint(
                    painter: _ScannerOverlayPainter(
                      scanWindow: scanWindow,
                      accentColor: accent,
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _ScannerOverlayPainter extends CustomPainter {
  const _ScannerOverlayPainter({
    required this.scanWindow,
    required this.accentColor,
  });

  final Rect scanWindow;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPath = Path()..addRect(Offset.zero & size);
    final cutout = RRect.fromRectAndRadius(
      scanWindow,
      const Radius.circular(HoomiSpacing.radiusLg),
    );
    final overlay = Path.combine(
      PathOperation.difference,
      backgroundPath,
      Path()..addRRect(cutout),
    );

    canvas.drawPath(overlay, Paint()..color = const Color(0x99000000));
    canvas.drawRRect(
      cutout,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // White corner brackets: readable on any camera image and with any
    // accent palette (some accents are too dark against the scrim).
    final corner = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final len = scanWindow.width * 0.14;
    final r = scanWindow;
    final paths = [
      Path()
        ..moveTo(r.left, r.top + len)
        ..lineTo(r.left, r.top)
        ..lineTo(r.left + len, r.top),
      Path()
        ..moveTo(r.right - len, r.top)
        ..lineTo(r.right, r.top)
        ..lineTo(r.right, r.top + len),
      Path()
        ..moveTo(r.left, r.bottom - len)
        ..lineTo(r.left, r.bottom)
        ..lineTo(r.left + len, r.bottom),
      Path()
        ..moveTo(r.right - len, r.bottom)
        ..lineTo(r.right, r.bottom)
        ..lineTo(r.right, r.bottom - len),
    ];
    for (final p in paths) {
      canvas.drawPath(p, corner);
    }
  }

  @override
  bool shouldRepaint(covariant _ScannerOverlayPainter oldDelegate) {
    return oldDelegate.scanWindow != scanWindow ||
        accentColor != oldDelegate.accentColor;
  }
}
