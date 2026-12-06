import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_cook_session.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_step_row.dart';

void main() {
  test('timers count down and report when they finish', () {
    var now = DateTime(2026, 10, 12, 18);
    final session = RecipeCookSession(clock: () => now)..start();
    addTearDown(session.dispose);
    final finished = <String>[];
    session.onTimerFinished = finished.add;

    session.startTimer('s1', const Duration(minutes: 5));
    expect(session.timerRemaining('s1'), const Duration(minutes: 5));

    now = now.add(const Duration(minutes: 2));
    session.tick();
    expect(session.timerRemaining('s1'), const Duration(minutes: 3));
    expect(finished, isEmpty);

    now = now.add(const Duration(minutes: 3));
    session.tick();
    expect(finished, ['s1']);
    expect(session.timerRemaining('s1'), isNull);
  });

  test('stop clears progress and timers', () {
    final session = RecipeCookSession()..start();
    addTearDown(session.dispose);
    session
      ..toggleIngredient('i1')
      ..toggleStep('s1')
      ..startTimer('s2', const Duration(minutes: 1));
    expect(session.isIngredientChecked('i1'), isTrue);
    expect(session.completedStepCount(['s1', 's2']), 1);

    session.stop();
    expect(session.active, isFalse);
    expect(session.isIngredientChecked('i1'), isFalse);
    expect(session.completedStepCount(['s1', 's2']), 0);
    expect(session.timerRemaining('s2'), isNull);
  });

  test('formatStepTimer pads minutes and seconds', () {
    expect(formatStepTimer(const Duration(minutes: 5)), '05:00');
    expect(formatStepTimer(const Duration(seconds: 61)), '01:01');
    expect(formatStepTimer(const Duration(hours: 1, minutes: 2)), '1:02:00');
  });
}
