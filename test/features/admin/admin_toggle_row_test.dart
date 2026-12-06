import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/admin/ui/widgets/admin_form_helpers.dart';

import '../../core/widgets/glass/glass_test_app.dart';

/// Wave 12: a locked admin toggle uses `HToggle(enabled: false)` instead of
/// faking it with Opacity + IgnorePointer, so screen readers hear
/// "disabled" and taps do nothing.
void main() {
  setUp(disableGoogleFontsInTests);

  testWidgets('a null onChanged locks the row for touch and screen readers', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pumpGlass(
      tester,
      const AdminToggleRow(title: 'Sign-ups', value: true, onChanged: null),
    );

    final toggle = tester.widget<HToggle>(find.byType(HToggle));
    expect(toggle.enabled, isFalse);
    expect(
      tester.getSemantics(find.byType(HToggle)),
      isSemantics(
        label: 'Sign-ups',
        hasToggledState: true,
        isToggled: true,
        hasEnabledState: true,
        isEnabled: false,
        hasTapAction: false,
      ),
    );

    // Tapping the row or the switch changes nothing (no callback to call).
    await tester.tap(find.text('Sign-ups'));
    await tester.tap(find.byType(HToggle));
    handle.dispose();
  });

  testWidgets('with onChanged the row and the switch toggle', (tester) async {
    final handle = tester.ensureSemantics();
    final values = <bool>[];
    await pumpGlass(
      tester,
      AdminToggleRow(title: 'Sign-ups', value: false, onChanged: values.add),
    );
    expect(tester.widget<HToggle>(find.byType(HToggle)).enabled, isTrue);
    expect(
      tester.getSemantics(find.byType(HToggle)),
      isSemantics(hasEnabledState: true, isEnabled: true),
    );

    await tester.tap(find.text('Sign-ups'));
    await tester.tap(find.byType(HToggle));
    expect(values, [true, true]);
    handle.dispose();
  });

  testWidgets('with help text: the title is the label, the help the hint', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pumpGlass(
      tester,
      AdminToggleRow(
        title: 'Sign-ups',
        subtitle: 'Anyone can create an account',
        value: true,
        onChanged: (_) {},
      ),
    );
    final data = tester.getSemantics(find.byType(HToggle)).getSemanticsData();
    // Each read once, title first ("Sign-ups, switch, on, Anyone can…").
    expect(data.label, 'Sign-ups');
    expect(data.hint, 'Anyone can create an account');
    expect(find.text('Anyone can create an account'), findsOneWidget);
    handle.dispose();
  });
}
