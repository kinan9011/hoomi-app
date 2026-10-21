import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import 'onboarding_logo_tile.dart';

/// Full-screen splash shown at the `/loading` route: the logo on a glass
/// tile over the app's glass background, the localized wordmark and
/// tagline, and a small spinner near the bottom.
///
/// Starts the [authControllerProvider] session check in [initState]. All
/// navigation is handled by the GoRouter redirect — this widget never calls
/// [Navigator] or `context.go()`. Back is blocked.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // The router redirect fires when authControllerProvider state changes, so
    // nothing awaits this. Do NOT call context.go().
    unawaited(ref.read(authControllerProvider.notifier).checkSession());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final g = context.glass;
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const OnboardingLogoTile(size: 112),
                      const SizedBox(height: 24),
                      Text(
                        l.splashWordmark,
                        textAlign: TextAlign.center,
                        style: hText(
                          context,
                          44,
                          weight: FontWeight.w800,
                          height: 1.0,
                          letterSpacing: -1.6,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l.splashTagline,
                        textAlign: TextAlign.center,
                        style: hText(context, 16, color: g.inkSoft),
                      ),
                    ],
                  ),
                ),
              ),
              PositionedDirectional(
                bottom: 64,
                start: 0,
                end: 0,
                child: Center(
                  child: SizedBox.square(
                    dimension: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      strokeCap: StrokeCap.round,
                      color: g.accent,
                      semanticsLabel: l.commonLoading,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
