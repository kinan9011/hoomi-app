import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../onboarding_logo_tile.dart';

/// Localized content for a single intro slide.
typedef IntroContent = ({String title, String body, String cta});

/// Informational intro slide identified by [introKey] (welcome,
/// `hoomi-screens2.jsx:371-375`): 132 px glass logo tile, 34/800 title,
/// 17 body.
///
/// To add a new intro slide: add its l10n strings, add a case to
/// [contentFor], then add the key to `Env.onboardingIntroSlides`. Unknown
/// keys fall back to the welcome content so the wizard never renders blank.
class IntroStep extends StatelessWidget {
  const IntroStep({super.key, required this.introKey});

  final String introKey;

  static IntroContent contentFor(AppLocalizations l, String key) {
    switch (key) {
      case 'welcome':
      default:
        return (
          title: l.onboardingWelcomeTitle,
          body: l.onboardingWelcomeLead,
          cta: l.onboardingWelcomeCta,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = contentFor(AppLocalizations.of(context)!, introKey);
    return Column(
      children: [
        const OnboardingLogoTile(),
        const SizedBox(height: 28),
        Semantics(
          header: true,
          child: Text(
            content.title,
            textAlign: TextAlign.center,
            style: hText(
              context,
              34,
              weight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -0.8,
            ),
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300),
          child: Text(
            content.body,
            textAlign: TextAlign.center,
            style: hText(
              context,
              17,
              color: context.glass.inkSoft,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
