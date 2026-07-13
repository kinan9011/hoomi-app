import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/onboarding_flow_controller.dart';
import 'wizard_scaffold.dart';

/// Locale codes offered in onboarding. Mirrors the supported locales shipped in
/// `AppLocalizations` plus the brief's `de` requirement.
const _supportedLocaleCodes = <String>['en', 'ar', 'de'];

class LanguageStep extends ConsumerWidget {
  const LanguageStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final flowCtl = ref.read(onboardingFlowProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return WizardScaffold(
      key: const ValueKey('wizard.language'),
      stepIndex: flow.stepIndex,
      totalSteps: flow.totalSteps,
      title: l.onboardingStepLanguageTitle,
      subtitle: l.onboardingStepLanguageSubtitle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final code in _supportedLocaleCodes)
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
              child: _LanguageTile(
                code: code,
                selected: flow.inProgress.locale == code,
                onTap: () => flowCtl.setLocale(code),
                colors: colors,
              ),
            ),
        ],
      ),
      primaryCta: l.onboardingCommonNext,
      onPrimary: flowCtl.next,
      showBack: flow.stepIndex > 0,
      backCta: l.onboardingCommonBack,
      onBack: flowCtl.back,
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.code,
    required this.selected,
    required this.onTap,
    required this.colors,
  });

  final String code;
  final bool selected;
  final VoidCallback onTap;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: ValueKey('language.tile.$code'),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.md,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(
            color: selected ? colors.accent : colors.hairline,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? colors.accent : colors.inkMuted,
            ),
            const SizedBox(width: HoomiSpacing.md),
            Text(
              _labelFor(code),
              style: TextStyle(
                color: colors.ink,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _labelFor(String code) => switch (code) {
        'en' => 'English',
        'ar' => 'العربية',
        'de' => 'Deutsch',
        _ => code,
      };
}