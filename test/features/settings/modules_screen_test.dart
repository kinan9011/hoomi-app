import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/preferences/data/preferences_api.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/settings/ui/modules_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _StubPreferencesController extends PreferencesController {
  _StubPreferencesController(UserPreferences initial)
    : super(PreferencesRepository(PreferencesApi(Dio()))) {
    state = initial;
  }

  @override
  Future<void> patch(UserPreferences preferences) async {
    state = preferences;
  }
}

void main() {
  testWidgets('toggle updates preferences after debounce', (tester) async {
    final controller = _StubPreferencesController(
      const UserPreferences(
        locale: 'en',
        currency: 'USD',
        enabledModules: <String>[],
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          preferencesControllerProvider.overrideWith((ref) => controller),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ModulesScreen(),
        ),
      ),
    );

    final expenses = find.byKey(const ValueKey('settings.module.expenses'));
    await tester.ensureVisible(expenses);
    await tester.pump();
    await tester.tap(expenses);
    await tester.pump(const Duration(milliseconds: 401));

    expect(controller.state.enabledModules, <String>['expenses']);
  });
}
