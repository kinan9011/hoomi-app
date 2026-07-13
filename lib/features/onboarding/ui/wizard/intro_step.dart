import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/onboarding_flow_controller.dart';
import 'wizard_scaffold.dart';

/// Localized content for a single intro slide.
typedef _IntroContent = ({String title, String body, String cta});

/// Renders an informational intro slide identified by [introKey].
///
/// To add a new intro slide: add its l10n strings, add a case to
/// [_contentFor], then add the key to `Env.onboardingIntroSlides`. Unknown
/// keys fall back to the welcome content so the wizard never renders blank.
class IntroStep extends ConsumerWidget {
  const IntroStep({super.key, required this.introKey});

  final String introKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final flowCtl = ref.read(onboardingFlowProvider.notifier);
    final content = _contentFor(l, introKey);
    return WizardScaffold(
      key: ValueKey('wizard.$introKey'),
      stepIndex: flow.stepIndex,
      totalSteps: flow.totalSteps,
      title: content.title,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(
          content.body,
          textAlign: TextAlign.center,
        ),
      ),
      primaryCta: content.cta,
      onPrimary: flowCtl.next,
      showBack: flow.stepIndex > 0,
      backCta: l.onboardingCommonBack,
      onBack: flowCtl.back,
    );
  }

  static _IntroContent _contentFor(AppLocalizations l, String key) {
    switch (key) {
      case 'welcome':
      default:
        return (
          title: l.onboardingWelcomeTitle,
          body: l.onboardingWelcomeBody,
          cta: l.onboardingWelcomeCta,
        );
    }
  }
}
