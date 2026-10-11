import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_ai_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_ai_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/ai/wardrobe_ai_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeAiRepository extends Mock implements WardrobeAiRepository {}

const _notReadySettings = WardrobeAiSettings(
  provider: '',
  baseUrl: '',
  apiKeyConfigured: false,
  model: '',
  requestTimeoutSeconds: 90,
  providerEnabled: false,
  generativeEnabled: false,
  perceptionEnabled: false,
  lastCheck: WardrobeAiLastCheck(status: 'never'),
  credentialStorageAvailable: true,
);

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
      const WardrobeSuggestionCreateRequest(kind: 'outfit_idea'),
    );
  });

  setUp(() {
    repository = _MockWardrobeAiRepository();
  });

  Future<void> pumpScreen(
    WidgetTester tester, {
    required bool canManageAI,
    WardrobeAiSettings settings = _readySettings,
  }) async {
    when(() => repository.fetchSettings()).thenAnswer((_) async => settings);
    when(
      () => repository.fetchSuggestions(
        kind: any(named: 'kind'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => []);
    when(
      () => repository.fetchPerceptionProposals(
        itemId: any(named: 'itemId'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => []);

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
          home: const WardrobeAiScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'when AI is not configured, shows an honest empty state instead of '
    'an empty inbox or a crash',
    (tester) async {
      await pumpScreen(tester, canManageAI: true, settings: _notReadySettings);

      expect(find.text("AI isn't set up yet"), findsOneWidget);
      expect(find.byType(TabBar), findsNothing);
      expect(find.byType(FloatingActionButton), findsNothing);
    },
  );

  testWidgets('a member never sees the new-suggestion FAB', (tester) async {
    await pumpScreen(tester, canManageAI: false);

    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets(
    'an owner sees the FAB when the provider is ready and suggestions are '
    'enabled',
    (tester) async {
      await pumpScreen(tester, canManageAI: true);

      expect(find.byType(FloatingActionButton), findsOneWidget);
    },
  );

  testWidgets(
    'creating a suggestion requires explicit consent — cancelling the '
    'consent sheet never calls the repository',
    (tester) async {
      await pumpScreen(tester, canManageAI: true);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      expect(find.text('New suggestion'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Send to AI provider?'), findsOneWidget);

      await tester.tap(find.widgetWithText(OutlinedButton, 'Cancel'));
      await tester.pumpAndSettle();

      verifyNever(() => repository.createSuggestion(any()));
    },
  );

  testWidgets('accepting consent submits the suggestion request', (
    tester,
  ) async {
    when(() => repository.createSuggestion(any())).thenAnswer(
      (_) async => const WardrobeSuggestionCreateResponse(
        id: 's1',
        kind: 'outfit_idea',
        correlationId: 'c1',
        status: 'pending',
      ),
    );
    await pumpScreen(tester, canManageAI: true);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Send'));
    await tester.pumpAndSettle();

    verify(() => repository.createSuggestion(any())).called(1);
  });
}
