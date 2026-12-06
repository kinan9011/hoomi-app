import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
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

  setUpAll(() {
    registerFallbackValue(
      const WardrobeAiSettingsUpdate(
        provider: '',
        baseUrl: '',
        model: '',
        requestTimeoutSeconds: 90,
        providerEnabled: false,
        generativeEnabled: false,
        perceptionEnabled: false,
      ),
    );
    registerFallbackValue(const WardrobeAiConnectionTestRequest());
  });

  setUp(() {
    repository = _MockWardrobeAiRepository();
  });

  Finder fieldLabelled(String label) => find.byWidgetPredicate(
    (w) => w is TextField && w.decoration?.labelText == label,
  );

  Future<void> pumpScreen(
    WidgetTester tester, {
    required bool canManageAI,
    WardrobeAiSettings settings = _readySettings,
    Locale locale = const Locale('en'),
    double textScale = 1,
    Size size = const Size(800, 2000),
  }) async {
    when(() => repository.fetchSettings()).thenAnswer((_) async => settings);
    // The form has enough fields to exceed the default test viewport plus
    // ListView's cache extent — grow the surface so every field (including
    // the Save button at the bottom) actually builds, instead of silently
    // staying off the sliver's cache window.
    tester.view.physicalSize = size;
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
          locale: locale,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const WardrobeAiSettingsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a member sees no fields and no save/test button (WR52: the '
      'settings GET 403s for members)', (tester) async {
    await pumpScreen(tester, canManageAI: false);

    expect(find.byType(TextField), findsNothing);
    expect(find.widgetWithText(HButton, 'Save'), findsNothing);
    expect(find.widgetWithText(HButton, 'Test connection'), findsNothing);
  });

  testWidgets('an owner sees an enabled Save button', (tester) async {
    await pumpScreen(tester, canManageAI: true);

    expect(find.widgetWithText(HButton, 'Save'), findsOneWidget);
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
      expect(find.textContaining('secure credential storage'), findsOneWidget);
    },
  );

  testWidgets('clearing the key asks first, then sends clear_api_key with '
      'the provider off and confirms', (tester) async {
    when(() => repository.updateSettings(any())).thenAnswer(
      (_) async => _readySettings.copyWith(
        apiKeyConfigured: false,
        providerEnabled: false,
        generativeEnabled: false,
      ),
    );
    await pumpScreen(tester, canManageAI: true);

    await tester.tap(find.byTooltip('Clear API key'));
    await tester.pumpAndSettle();
    expect(find.text('Remove the API key?'), findsOneWidget);
    await tester.tap(find.widgetWithText(HButton, 'Remove'));
    await tester.pumpAndSettle();

    final sent =
        verify(() => repository.updateSettings(captureAny())).captured.single
            as WardrobeAiSettingsUpdate;
    expect(sent.clearApiKey, isTrue);
    expect(sent.apiKey, isNull);
    expect(sent.providerEnabled, isFalse);
    expect(find.text('API key removed'), findsOneWidget);
    final providerSwitch = tester.widget<HToggle>(
      find.descendant(
        of: find.widgetWithText(HRow, 'Provider enabled'),
        matching: find.byType(HToggle),
      ),
    );
    expect(providerSwitch.value, isFalse);
  });

  testWidgets('cancelling the clear-key dialog sends nothing', (tester) async {
    await pumpScreen(tester, canManageAI: true);

    await tester.tap(find.byTooltip('Clear API key'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    verifyNever(() => repository.updateSettings(any()));
  });

  testWidgets('saving with the provider on and no model is caught inline', (
    tester,
  ) async {
    await pumpScreen(tester, canManageAI: true);

    await tester.enterText(fieldLabelled('Model'), '');
    await tester.enterText(fieldLabelled('Provider base URL'), 'ftp://x?y=1');
    await tester.tap(find.widgetWithText(HButton, 'Save'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a model to turn on the provider'), findsOneWidget);
    expect(
      find.text('Enter a valid http(s) address without query or credentials'),
      findsOneWidget,
    );
    verifyNever(() => repository.updateSettings(any()));
  });

  testWidgets('a failed flag toggle shows a snackbar and keeps the switch', (
    tester,
  ) async {
    when(
      () => repository.setSuggestionsFlag(false),
    ).thenThrow(const ServerException(message: 'boom'));
    await pumpScreen(tester, canManageAI: true);

    await tester.tap(find.text('Suggestions enabled'));
    await tester.pumpAndSettle();

    expect(
      find.text("Couldn't change this setting. Try again."),
      findsOneWidget,
    );
    final toggle = tester.widget<HToggle>(
      find.descendant(
        of: find.widgetWithText(HRow, 'Suggestions enabled'),
        matching: find.byType(HToggle),
      ),
    );
    expect(toggle.value, isTrue);
  });

  testWidgets('provider error codes are shown as localized reasons', (
    tester,
  ) async {
    await pumpScreen(
      tester,
      canManageAI: true,
      settings: _readySettings.copyWith(
        lastCheck: const WardrobeAiLastCheck(
          status: 'error',
          errorCode: 'invalid_api_key',
        ),
      ),
    );

    expect(
      find.text('Last check failed: the API key was rejected'),
      findsOneWidget,
    );
    expect(find.textContaining('invalid_api_key'), findsNothing);
  });

  testWidgets(
    'tapping a model from the connection test fills the model field',
    (tester) async {
      when(() => repository.testSettings(any())).thenAnswer(
        (_) async => const WardrobeAiConnectionTestResult(
          status: 'ready',
          models: [
            WardrobeAiModelOption(id: 'gpt-5-mini', displayName: 'GPT-5 mini'),
            WardrobeAiModelOption(id: 'gpt-5-pro'),
          ],
          selectedModelAvailable: true,
        ),
      );
      await pumpScreen(tester, canManageAI: true);

      await tester.tap(find.widgetWithText(HButton, 'Test connection'));
      await tester.pumpAndSettle();
      expect(find.text('Connection ready'), findsOneWidget);
      // A model without display_name falls back to its id.
      expect(find.text('gpt-5-pro'), findsOneWidget);

      await tester.tap(find.text('GPT-5 mini'));
      await tester.pump();

      final model = tester.widget<TextField>(fieldLabelled('Model'));
      expect(model.controller?.text, 'gpt-5-mini');
    },
  );

  testWidgets('a member is told only the owner can change settings', (
    tester,
  ) async {
    await pumpScreen(tester, canManageAI: false);

    expect(
      find.text('Only the collection owner can change AI settings.'),
      findsOneWidget,
    );
  });

  testWidgets('Arabic RTL at 2x text on a 320 px phone lays out without '
      'overflow', (tester) async {
    await pumpScreen(
      tester,
      canManageAI: true,
      locale: const Locale('ar'),
      textScale: 2,
      size: const Size(320, 640),
    );

    expect(tester.takeException(), isNull);
  });
}
