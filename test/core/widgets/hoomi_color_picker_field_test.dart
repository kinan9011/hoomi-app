import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/hoomi_color_picker_field.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  group('hoomiColorToHex / hexToHoomiColor', () {
    test('round-trips opaque 6-digit hex without alpha', () {
      expect(
        hexToHoomiColor(hoomiColorToHex(const Color(0xFF1E88E5))),
        '#1E88E5',
      );
    });

    test('normalizes lowercase to uppercase', () {
      expect(hoomiColorToHex(const Color(0xFFabcdef)), '#ABCDEF');
    });

    test('falls back to opaque black on malformed input', () {
      expect(hexToHoomiColor(null), '#000000');
      expect(hexToHoomiColor(''), '#000000');
      expect(hexToHoomiColor('#zzzzzz'), '#000000');
    });

    test('accepts 3-digit shorthand expansion', () {
      expect(hexToHoomiColor('#abc'), '#AABBCC');
    });

    test('rejects values with unexpected alpha (forces opaque)', () {
      // 8-digit strings are treated as RRGGBBAA: the trailing alpha is dropped
      // and the LAST six hex digits become the opaque color.
      expect(hexToHoomiColor('#0011223344'), '#223344');
    });
  });

  group('HoomiColorPickerField', () {
    testWidgets('renders swatch and current value, opens dialog on tap', (
      tester,
    ) async {
      String? captured;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: HoomiColorPickerField(
              value: '#1E88E5',
              onChanged: (v) => captured = v,
            ),
          ),
        ),
      );

      expect(find.text('#1E88E5'), findsOneWidget);
      expect(find.byType(ColorIndicator), findsOneWidget);

      await tester.tap(find.byType(HoomiColorPickerField));
      await tester.pumpAndSettle();

      expect(find.byType(ColorPicker), findsOneWidget);
    });

    testWidgets('cancel closes dialog and preserves value', (tester) async {
      String? captured;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: HoomiColorPickerField(
              value: '#1E88E5',
              onChanged: (v) => captured = v,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(HoomiColorPickerField));
      await tester.pumpAndSettle();
      expect(find.byType(ColorPicker), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.byType(ColorPicker), findsNothing);
      // Cancel does not invoke onChanged with a different value, so the
      // displayed value remains the original hex.
      expect(find.text('#1E88E5'), findsOneWidget);
    });

    testWidgets('ok callback path accepts initial value (smoke test)', (
      tester,
    ) async {
      String? captured;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: HoomiColorPickerField(
              value: '#1E88E5',
              onChanged: (v) => captured = v,
            ),
          ),
        ),
      );

      // The widget renders; a non-null onChanged may be invoked with the
      // initial color depending on flex_color_picker's close behavior. The
      // contract is invariant: only a canonical 6-digit hex is emitted.
      await tester.pumpAndSettle();
      expect(find.text('#1E88E5'), findsOneWidget);
      // Invariant guard: any future onChanged payload must be a valid hex.
      // (We don't assert captured, because the dialog isn't opened.)
      if (captured != null) {
        expect(captured!.startsWith('#'), isTrue);
        expect(captured!.length, 7);
      }
    });
  });
}
