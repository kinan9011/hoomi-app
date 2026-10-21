import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../_shared/module_definitions.dart';
import '../../preferences/models/user_preferences.dart';
import '../../settings/data/locale_notifier.dart';
import 'onboarding_config.dart';

class OnboardingFlowState {
  const OnboardingFlowState({
    required this.stepIndex,
    required this.inProgress,
    required this.steps,
  });

  final int stepIndex;
  final UserPreferences inProgress;
  final List<OnboardingStep> steps;

  int get totalSteps => steps.length;

  OnboardingFlowState copyWith({
    int? stepIndex,
    UserPreferences? inProgress,
    List<OnboardingStep>? steps,
  }) => OnboardingFlowState(
    stepIndex: stepIndex ?? this.stepIndex,
    inProgress: inProgress ?? this.inProgress,
    steps: steps ?? this.steps,
  );
}

class OnboardingFlowController extends StateNotifier<OnboardingFlowState> {
  /// [initialLocale] is the language the app shows now, so Skip (past the
  /// language step) saves that one and its tile starts selected.
  OnboardingFlowController({String initialLocale = 'en'})
    : super(_initial(resolveOnboardingSteps(), locale: initialLocale));

  /// "Show welcome again": apps and look only, starting from the modules the
  /// signed-in user has on now.
  OnboardingFlowController.replay(Iterable<String> enabledModules)
    : super(
        _initial(
          replayOnboardingSteps(),
          enabledModules: {
            for (final m in coreModules) m.id,
            ...enabledModules,
          }.toList(),
        ),
      );

  static OnboardingFlowState _initial(
    List<OnboardingStep> steps, {
    List<String>? enabledModules,
    String locale = 'en',
  }) => OnboardingFlowState(
    stepIndex: 0,
    steps: steps,
    inProgress: UserPreferences(
      locale: locale,
      currency: 'EUR',
      enabledModules: enabledModules ?? [for (final m in coreModules) m.id],
    ),
  );

  void setLocale(String locale) => state = state.copyWith(
    inProgress: state.inProgress.copyWith(locale: locale),
  );

  void setCurrency(String currency) => state = state.copyWith(
    inProgress: state.inProgress.copyWith(currency: currency),
  );

  void setEnabledModules(List<String> ids) => state = state.copyWith(
    inProgress: state.inProgress.copyWith(enabledModules: ids),
  );

  void next() => state = state.copyWith(
    stepIndex: (state.stepIndex + 1).clamp(0, state.steps.length - 1),
  );

  void back() => state = state.copyWith(
    stepIndex: (state.stepIndex - 1).clamp(0, state.steps.length - 1),
  );

  /// "Skip": straight to the last step.
  void skip() => state = state.copyWith(stepIndex: state.steps.length - 1);

  UserPreferences finishSnapshot() => state.inProgress;
}

/// Languages the wizard offers; anything else starts on English.
const _wizardLocales = {'en', 'de', 'ar'};

String? _wizardLocale(Locale? locale) =>
    _wizardLocales.contains(locale?.languageCode) ? locale!.languageCode : null;

/// Starts on the language the app shows (the saved app language, else the
/// device's) and follows it when the saved one finishes loading later.
final onboardingFlowProvider =
    StateNotifierProvider<OnboardingFlowController, OnboardingFlowState>((ref) {
      final c = OnboardingFlowController(
        initialLocale:
            _wizardLocale(
              ref.read(localeNotifierProvider) ??
                  WidgetsBinding.instance.platformDispatcher.locale,
            ) ??
            'en',
      );
      ref.listen(localeNotifierProvider, (_, next) {
        final code = _wizardLocale(next);
        if (code != null) c.setLocale(code);
      });
      return c;
    });
