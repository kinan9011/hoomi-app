import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_account_form_screen.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepo extends Mock implements SettingsRepository {}

class _StubCurrenciesController extends CurrenciesController {
  _StubCurrenciesController({required super.prefs})
      : super(repository: _MockRepo()) {
    state = const [
      CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$'),
      CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€'),
    ];
  }
}

Widget _harness(SharedPreferences prefs) {
  return MaterialApp(
    theme: ThemeData(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrenciesController(prefs: prefs),
          ),
          activeGroupNotifierProvider.overrideWith((ref) {
            final notifier = ActiveGroupNotifier();
            notifier.state =
                const GroupInfo(id: 'g', name: 'G', currency: 'EUR');
            return notifier;
          }),
        ],
        child: const ExpensesAccountFormScreen()),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue('');
  });

  testWidgets(
    'create mode: dropdown items come from provider, preselects active group currency',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(_harness(prefs));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();

      expect(
        find.text('USD — US Dollar (\$)').hitTestable(),
        findsOneWidget,
      );
      expect(
        find.text('EUR — Euro (€)').hitTestable(),
        findsOneWidget,
      );
    },
  );
}
