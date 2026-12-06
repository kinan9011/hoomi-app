import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// Turns the platform wakelock on or off. Best effort: the plugin is
/// missing on some platforms and in tests. Replaceable in tests.
@visibleForTesting
Future<void> Function(bool enable) recipeWakelockToggle = (enable) async {
  try {
    await WakelockPlus.toggle(enable: enable);
  } catch (_) {}
};

/// Keeps the screen awake while at least one holder (the detail's
/// tick-off session, cook mode) wants it; only the last release turns the
/// wakelock off, so leaving cook mode doesn't drop the detail's lock.
abstract final class RecipeWakelock {
  static int _holders = 0;

  static void acquire() {
    if (_holders++ == 0) unawaited(recipeWakelockToggle(true));
  }

  static void release() {
    if (_holders == 0) return;
    if (--_holders == 0) unawaited(recipeWakelockToggle(false));
  }

  @visibleForTesting
  static void reset() => _holders = 0;
}

/// UI-only cooking progress for one open recipe: ticked-off ingredients,
/// completed steps and running step timers.
///
/// Owned by the detail screen and discarded with it; nothing is persisted.
/// The screen keeps the display awake while [active] is true.
class RecipeCookSession extends ChangeNotifier {
  RecipeCookSession({DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;

  bool _active = false;
  final Set<String> _checkedIngredients = <String>{};
  final Set<String> _completedSteps = <String>{};
  final Map<String, DateTime> _timerEnds = <String, DateTime>{};
  Timer? _ticker;

  /// Called with the step id when that step's timer reaches zero.
  void Function(String stepId)? onTimerFinished;

  bool get active => _active;

  bool isIngredientChecked(String id) => _checkedIngredients.contains(id);

  bool isStepDone(String id) => _completedSteps.contains(id);

  int completedStepCount(Iterable<String> stepIds) =>
      stepIds.where(_completedSteps.contains).length;

  /// Time left on the step's timer, or null when no timer is running.
  Duration? timerRemaining(String stepId) {
    final end = _timerEnds[stepId];
    if (end == null) return null;
    final left = end.difference(_clock());
    return left.isNegative ? Duration.zero : left;
  }

  void start() {
    if (_active) return;
    _active = true;
    notifyListeners();
  }

  /// Leaves cooking mode and resets all progress.
  void stop() {
    if (!_active) return;
    _active = false;
    _checkedIngredients.clear();
    _completedSteps.clear();
    _timerEnds.clear();
    _ticker?.cancel();
    _ticker = null;
    notifyListeners();
  }

  void toggleIngredient(String id) {
    if (!_checkedIngredients.remove(id)) _checkedIngredients.add(id);
    notifyListeners();
  }

  void toggleStep(String id) {
    if (!_completedSteps.remove(id)) _completedSteps.add(id);
    notifyListeners();
  }

  void startTimer(String stepId, Duration duration) {
    if (duration <= Duration.zero) return;
    _timerEnds[stepId] = _clock().add(duration);
    _ticker ??= Timer.periodic(const Duration(seconds: 1), (_) => tick());
    notifyListeners();
  }

  void cancelTimer(String stepId) {
    if (_timerEnds.remove(stepId) == null) return;
    if (_timerEnds.isEmpty) {
      _ticker?.cancel();
      _ticker = null;
    }
    notifyListeners();
  }

  /// Advances running timers. Driven by the internal one-second ticker;
  /// public so tests can drive it with a fake clock.
  @visibleForTesting
  void tick() {
    final now = _clock();
    final finished = [
      for (final entry in _timerEnds.entries)
        if (!entry.value.isAfter(now)) entry.key,
    ];
    for (final stepId in finished) {
      _timerEnds.remove(stepId);
    }
    if (_timerEnds.isEmpty) {
      _ticker?.cancel();
      _ticker = null;
    }
    notifyListeners();
    for (final stepId in finished) {
      onTimerFinished?.call(stepId);
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _ticker = null;
    super.dispose();
  }
}
