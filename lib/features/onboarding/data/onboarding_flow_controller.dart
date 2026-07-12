import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../_shared/module_definitions.dart';
import '../../preferences/models/user_preferences.dart';

class OnboardingFlowState {
  const OnboardingFlowState({
    required this.stepIndex,
    required this.inProgress,
  });

  final int stepIndex;
  final UserPreferences inProgress;

  OnboardingFlowState copyWith({
    int? stepIndex,
    UserPreferences? inProgress,
  }) =>
      OnboardingFlowState(
        stepIndex: stepIndex ?? this.stepIndex,
        inProgress: inProgress ?? this.inProgress,
      );
}

class OnboardingFlowController extends StateNotifier<OnboardingFlowState> {
  OnboardingFlowController() : super(_initial());

  static const int _totalSteps = 5;

  static OnboardingFlowState _initial() => OnboardingFlowState(
        stepIndex: 0,
        inProgress: UserPreferences(
          locale: 'en',
          currency: 'USD',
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

  void next() => state = state.copyWith(stepIndex: state.stepIndex + 1);

  void back() => state = state.copyWith(
        stepIndex: (state.stepIndex - 1).clamp(0, _totalSteps - 1),
      );

  UserPreferences finishSnapshot() => state.inProgress;
}

final onboardingFlowProvider =
    StateNotifierProvider<OnboardingFlowController, OnboardingFlowState>(
  (ref) => OnboardingFlowController(),
);