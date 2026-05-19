import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../auth/auth_controller.dart';

/// Full-screen splash shown at the `/loading` route.
///
/// Runs [Future.wait] over a 1 500 ms timer and [authControllerProvider]
/// session check in [initState]. All navigation is handled by the GoRouter
/// redirect — this widget never calls [Navigator] or `context.go()`.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Kick off the minimum display time and auth check concurrently.
    // The router redirect fires when authControllerProvider state changes.
    Future.wait([
      Future<void>.delayed(const Duration(milliseconds: 1500)),
      ref.read(authControllerProvider.notifier).checkSession(),
    ]);
    // Do NOT call context.go() — GoRouter redirect handles all navigation.
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>();

    // Accent color: use `colors.primary` (terracotta) as the splash background.
    // When the Phase 33 HoomiColors DS-v2 tokens are merged, these can be
    // updated to `colors.accent` / `colors.accentInk` respectively.
    final accentBg = colors?.primary ?? theme.colorScheme.primary;
    final accentInk = colors?.onPrimary ?? Colors.white;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: accentBg,
        body: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // HoomiMark tile — 88×88dp, semi-transparent white bg.
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      color: const Color(0x26FFFFFF), // rgba(255,255,255,0.15)
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Icon(
                      Icons.home_outlined,
                      size: 48,
                      color: accentInk,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Wordmark — fixed exception TextStyle (spec: 44sp/w600/lh1.0/ls-1.6)
                  Text(
                    'hoomi',
                    style: TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.w600,
                      height: 1.0,
                      letterSpacing: -1.6,
                      color: accentInk,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Tagline — bodyMedium at 85% opacity.
                  Text(
                    'your home, organised.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: accentInk.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
            // Spinner — bottom-anchored, centered horizontally.
            Positioned(
              bottom: 64,
              left: 0,
              right: 0,
              child: Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: accentInk,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
