import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_ai_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_ai_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/ai/wardrobe_ai_settings_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeAiRepository extends Mock implements WardrobeAiRepository {}

const _readySettings = WardrobeAiSettings(
  provider: 'codex_chatgpt_web',
  baseUrl: 'https://chatgpt.example',
  apiKeyConfigured: true,
  model: 'gpt-5-thinking',
  requestTimeoutSeconds: 90,
  providerEnabled: true,
  generativeEnabled: true,
  perceptionEnabled: false,
  lastCheck: WardrobeAiLastCheck(status: 'ready'),
  credentialStorageAvailable: true,
);

void main() {
  late _MockWardrobeAiRepository repository;

  setUp(() {
    repository = _MockWardrobeAiRepository();
  });

  Future<void> pumpScreen(
    WidgetTester tester, {
    required bool canManageAI,
    WardrobeAiSettings settings = _readySettings,
  }) async {
    when(() => repository.fetchSettings()).thenAnswer((_) async => settings);
    // The form has enough fields to exceed the default test viewport plus
    // ListView's cache extent — grow the surface so every field (including
    // the Save button at the bottom) actually builds, instead of silently
    // staying off the sliver's cache window.
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeAiRepositoryProvider.overrideWithValue(repository),
          wardrobeCapabilitiesProvider.overrideWithValue(
            WardrobeCapabilities(
              canRead: true,
              canManageItems: canManageAI,
              canManageLifecycle: canManageAI,
              canManagePlanning: canManageAI,
              canManageSharing: canManageAI,
              canManageAI: canManageAI,
            ),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const WardrobeAiSettingsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a member sees every field disabled and no save/test button', (
    tester,
  ) async {
    await pumpScreen(tester, canManageAI: false);

    final baseUrlField = tester.widget<TextField>(
      find.byWidgetPredicate(
        (w) => w is TextField && w.controller?.text == _readySettings.baseUrl,
      ),
    );
    expect(baseUrlField.enabled, isFalse);
    expect(find.widgetWithText(FilledButton, 'Save'), findsNothing);
    expect(find.widgetWithText(OutlinedButton, 'Test connection'), findsNothing);
  });

  testWidgets('an owner sees an enabled Save button', (tester) async {
    await pumpScreen(tester, canManageAI: true);

    expect(find.widgetWithText(FilledButton, 'Save'), findsOneWidget);
  });

  testWidgets(
    'the API key is never rendered as plaintext — GET never returns it '
    'and the field starts empty even when apiKeyConfigured is true',
    (tester) async {
      await pumpScreen(tester, canManageAI: true);

      expect(find.text('sk-'), findsNothing);
      final keyField = tester.widget<TextField>(
        find.byWidgetPredicate(
          (w) =>
              w is TextField &&
              (w.decoration?.labelText?.contains('API key') ?? false),
        ),
      );
      expect(keyField.controller?.text ?? '', isEmpty);
      expect(keyField.obscureText, isTrue);
    },
  );

  testWidgets(
    'credential_storage_available: false disables the key field and shows '
    'the warning banner, even for an owner',
    (tester) async {
      await pumpScreen(
        tester,
        canManageAI: true,
        settings: _readySettings.copyWith(credentialStorageAvailable: false),
      );

      final keyField = tester.widget<TextField>(
        find.byWidgetPredicate(
          (w) =>
              w is TextField &&
              (w.decoration?.labelText?.contains('API key') ?? false),
        ),
      );
      expect(keyField.enabled, isFalse);
      expect(
        find.textContaining('secure credential storage'),
        findsOneWidget,
      );
    },
  );
}
