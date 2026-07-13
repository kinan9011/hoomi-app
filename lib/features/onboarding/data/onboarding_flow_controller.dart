import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../_shared/module_definitions.dart';
import '../../preferences/models/user_preferences.dart';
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
  }) =>
      OnboardingFlowState(
        stepIndex: stepIndex ?? this.stepIndex,
        inProgress: inProgress ?? this.inProgress,
        steps: steps ?? this.steps,
      );
}

class OnboardingFlowController extends StateNotifier<OnboardingFlowState> {
  OnboardingFlowController() : super(_initial());

  static OnboardingFlowState _initial() => OnboardingFlowState(
        stepIndex: 0,
        steps: resolveOnboardingSteps(),
        inProgress: UserPreferences(
          locale: 'en',
          currency: 'EUR',
          enabledModules: [for (final m in coreModules) m.id],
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

  UserPreferences finishSnapshot() => state.inProgress;
}

final onboardingFlowProvider =
    StateNotifierProvider<OnboardingFlowController, OnboardingFlowState>(
  (ref) => OnboardingFlowController(),
);
