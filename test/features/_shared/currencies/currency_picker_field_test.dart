import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/features/_shared/currencies/currency_picker_field.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _cache =
    '[{"code":"USD","name":"US Dollar","symbol":"\$"},'
    '{"code":"CHF","name":"Swiss Franc","symbol":"CHF"},'
    '{"code":"BGN","name":"Bulgarian Lev","symbol":"лв."}]';

Future<void> _pump(
  WidgetTester tester, {
  required String? value,
  required GlobalKey<FormState> formKey,
  ValueChanged<String?>? onChanged,
}) async {
  SharedPreferences.setMockInitialValues({'currencies_cache_v1': _cache});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Form(
            key: formKey,
            child: CurrencyPickerField(
              value: value,
              onChanged: onChanged ?? (_) {},
              validator: (v) => v == null ? 'required' : null,
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('validator sees null when nothing is picked', (tester) async {
    final formKey = GlobalKey<FormState>();
    await _pump(tester, value: null, formKey: formKey);

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('required'), findsOneWidget);
  });

  testWidgets('validator sees the code, not the display text', (tester) async {
    final formKey = GlobalKey<FormState>();
    await _pump(tester, value: 'USD', formKey: formKey);

    expect(find.text('USD - US Dollar'), findsOneWidget);
    expect(formKey.currentState!.validate(), isTrue);
  });

  testWidgets('sheet marks the selection, fits wide symbols, and searches', (
    tester,
  ) async {
    String? picked;
    await _pump(
      tester,
      value: 'CHF',
      formKey: GlobalKey<FormState>(),
      onChanged: (v) => picked = v,
    );
    await tester.tap(find.byType(TextFormField));
    await tester.pumpAndSettle();

    // Multi-letter symbols used to wrap one letter per line in the avatar.
    expect(tester.takeException(), isNull);
    final selected = tester.widget<ListTile>(
      find.ancestor(of: find.text('CHF').last, matching: find.byType(ListTile)),
    );
    expect(selected.selected, isTrue);

    await tester.enterText(find.byType(TextField).last, 'zzz');
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.search_off), findsOneWidget);

    await tester.enterText(find.byType(TextField).last, 'lev');
    await tester.pumpAndSettle();
    await tester.tap(find.text('BGN'));
    await tester.pumpAndSettle();
    expect(picked, 'BGN');
  });
}
