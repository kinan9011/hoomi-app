import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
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

WardrobeSuggestion _suggestion({
  String status = 'pending',
  String reasoning = 'Pairs well with your navy coat',
}) => WardrobeSuggestion(
  id: 's1',
  groupId: 'g1',
  kind: 'capsule_wardrobe',
  payload: const {
    'look_name': 'Weekend',
    'item_ids': ['a', 'b'],
  },
  reasoning: reasoning,
  applyKind: 'create_capsule_look',
  status: status,
  correlationId: 'c1',
  createdAt: DateTime.utc(2026, 9, 28, 10),
);

WardrobePerceptionProposal _proposal({String status = 'pending'}) =>
    WardrobePerceptionProposal(
      id: 'p1',
      itemId: 'item-1',
      source: 'vision_colour',
      fieldKey: 'primary_color',
      value: 'navy_blue',
      confidence: 0.82,
      status: status,
      createdAt: DateTime.utc(2026, 9, 28),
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
    List<WardrobeSuggestion> suggestions = const [],
    List<WardrobePerceptionProposal> proposals = const [],
    Locale locale = const Locale('en'),
    double textScale = 1,
  }) async {
    when(() => repository.fetchSettings()).thenAnswer((_) async => settings);
    when(
      () => repository.fetchSuggestions(
        kind: any(named: 'kind'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => suggestions);
    when(
      () => repository.fetchPerceptionProposals(
        itemId: any(named: 'itemId'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => proposals);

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
      expect(find.byType(HFab), findsNothing);
    },
  );

  testWidgets('a member never sees the new-suggestion FAB', (tester) async {
    await pumpScreen(tester, canManageAI: false);

    expect(find.byType(HFab), findsNothing);
  });

  testWidgets(
    'an owner sees the FAB when the provider is ready and suggestions are '
    'enabled',
    (tester) async {
      await pumpScreen(tester, canManageAI: true);

      expect(find.byType(HFab), findsOneWidget);
    },
  );

  testWidgets(
    'creating a suggestion requires explicit consent — cancelling the '
    'consent sheet never calls the repository',
    (tester) async {
      await pumpScreen(tester, canManageAI: true);

      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();
      // The FAB label behind the sheet plus the sheet title.
      expect(find.text('New suggestion'), findsNWidgets(2));

      await tester.tap(find.widgetWithText(HButton, 'Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Send to AI provider?'), findsOneWidget);

      await tester.tap(find.widgetWithText(HButton, 'Cancel'));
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

    await tester.tap(find.byType(HFab));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Send'));
    await tester.pumpAndSettle();

    verify(() => repository.createSuggestion(any())).called(1);
  });

  testWidgets('suggestions show localized kind/status labels, never raw '
      'backend tokens', (tester) async {
    await pumpScreen(
      tester,
      canManageAI: true,
      suggestions: [_suggestion(status: 'rejected')],
    );

    expect(find.text('Capsule wardrobe'), findsOneWidget);
    expect(find.text('Rejected'), findsOneWidget);
    expect(find.text('capsule_wardrobe'), findsNothing);
    expect(find.text('rejected'), findsNothing);
  });

  testWidgets('a pending-runner suggestion reads as waiting for the provider', (
    tester,
  ) async {
    await pumpScreen(
      tester,
      canManageAI: true,
      suggestions: [_suggestion(reasoning: 'pending-runner')],
    );

    expect(find.text('Waiting for the AI provider'), findsOneWidget);
    expect(find.text('pending-runner'), findsNothing);
  });

  testWidgets('the suggestion detail renders the payload as labelled text, '
      'not raw JSON', (tester) async {
    await pumpScreen(tester, canManageAI: true, suggestions: [_suggestion()]);

    await tester.tap(find.text('Capsule wardrobe'));
    await tester.pumpAndSettle();

    expect(find.text('Look name'), findsOneWidget);
    expect(find.text('Weekend'), findsOneWidget);
    expect(find.textContaining('{'), findsNothing);
  });

  testWidgets('proposals show the field label, readable value, source and '
      'confidence', (tester) async {
    await pumpScreen(tester, canManageAI: true, proposals: [_proposal()]);

    await tester.tap(find.text('Photo proposals'));
    await tester.pumpAndSettle();

    expect(find.text('Primary color'), findsOneWidget);
    expect(find.text('Navy blue'), findsOneWidget);
    expect(find.text('Color detection · 82% confidence'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
    expect(find.text('primary_color: navy_blue'), findsNothing);
  });

  testWidgets('a failed accept shows a snackbar and keeps the row pending', (
    tester,
  ) async {
    when(
      () => repository.acceptSuggestion(
        's1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const ValidationException(message: 'item did not resolve'));
    await pumpScreen(tester, canManageAI: true, suggestions: [_suggestion()]);

    await tester.tap(find.widgetWithText(HButton, 'Accept'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        "This suggestion can't be applied. An item it uses may have been "
        'removed.',
      ),
      findsOneWidget,
    );
    expect(find.text('Pending'), findsOneWidget);
  });

  testWidgets('an owner can reach AI settings from the inbox app bar', (
    tester,
  ) async {
    await pumpScreen(tester, canManageAI: true);
    expect(find.byTooltip('AI settings'), findsOneWidget);
  });

  testWidgets('a member sees an owner-only state: no inbox, settings or '
      'audit (WR52 — those GETs 403)', (tester) async {
    await pumpScreen(tester, canManageAI: false, suggestions: [_suggestion()]);
    expect(
      find.text('Only the collection owner can open this.'),
      findsOneWidget,
    );
    expect(find.text('Capsule wardrobe'), findsNothing);
    expect(find.byTooltip('AI settings'), findsNothing);
    expect(find.byTooltip('Audit log'), findsNothing);
    expect(find.widgetWithText(HButton, 'Accept'), findsNothing);
  });

  testWidgets('Arabic RTL at 2x text on a 320 px phone: cards and decision '
      'buttons lay out without overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpScreen(
      tester,
      canManageAI: true,
      suggestions: [_suggestion()],
      locale: const Locale('ar'),
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
    expect(find.byType(HButton), findsWidgets);
  });
}
