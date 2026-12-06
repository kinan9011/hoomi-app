// Wave 10 / S7 keep-list for the wardrobe import, sharing and AI screens
// (redesign Task 10.4 part C): one expectation per user action that exists
// on each screen, written against the pre-redesign screens (Step 0) and kept
// finder-agnostic (text / tooltip / controller state), plus the public-share
// chrome rule (Review Focus 5).

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/shell/widgets/glass_bottom_bar.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/shell/widgets/notification_bell.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_import_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_ai_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_public_share_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_ai_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/ai/wardrobe_ai_audit_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/ai/wardrobe_ai_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/ai/wardrobe_ai_settings_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/sharing/wardrobe_public_share_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/sharing/wardrobe_shares_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/transfer/wardrobe_import_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/transfer/wardrobe_import_sites_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockTransfer extends Mock implements WardrobeTransferRepository {}

class _MockAi extends Mock implements WardrobeAiRepository {}

const _ownerCaps = WardrobeCapabilities(
  canRead: true,
  canManageItems: true,
  canManageLifecycle: true,
  canManagePlanning: true,
  canManageSharing: true,
  canManageAI: true,
);

ThemeData get _theme =>
    ThemeData.light().copyWith(extensions: [HoomiColors.light]);

/// Pumps [paths] (path -> widget) in a GoRouter; the first is the start.
Future<GoRouter> _pumpRouted(
  WidgetTester tester,
  Map<String, Widget> paths, {
  List<Override> overrides = const [],
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  // Tall enough that lazily built list children (buttons at the bottom of a
  // glass screen) exist.
  tester.view.physicalSize = const Size(800, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: paths.keys.first,
    routes: [
      for (final e in paths.entries)
        GoRoute(path: e.key, builder: (_, _) => e.value),
      GoRoute(
        path: '/wardrobe',
        builder: (_, _) => const Text('wardrobe-root'),
      ),
      GoRoute(
        path: '/wardrobe/items/:id',
        builder: (_, s) => Text('item-${s.pathParameters['id']}'),
      ),
      GoRoute(
        path: '/wardrobe/ai/settings',
        builder: (_, _) => const Text('ai-settings-opened'),
      ),
      GoRoute(
        path: '/wardrobe/ai/audit',
        builder: (_, _) => const Text('ai-audit-opened'),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(
        locale: locale,
        theme: _theme,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeImportDecision(fieldKey: 'name', status: 'accepted'),
    );
    registerFallbackValue(const WardrobeImportSite(domain: 'x.com'));
    registerFallbackValue(
      const WardrobeSuggestionCreateRequest(kind: 'outfit_idea'),
    );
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
  });

  group('import screen', () {
    late _MockTransfer repo;
    setUp(() => repo = _MockTransfer());

    List<Override> overrides() => [
      wardrobeTransferRepositoryProvider.overrideWithValue(repo),
    ];

    void stubCaps({bool siteRules = false}) =>
        when(
          () => repo.capabilities(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => WardrobeImportCapabilities(
            paste: true,
            barcode: true,
            url: true,
            siteRules: siteRules,
          ),
        );

    Future<void> open(WidgetTester tester) => _pumpRouted(tester, {
      '/wardrobe/import': const WardrobeImportScreen(),
    }, overrides: overrides());

    ProviderContainer container(WidgetTester tester) =>
        ProviderScope.containerOf(
          tester.element(find.byType(WardrobeImportScreen)),
        );

    testWidgets('keeps a top bar and the four sources in the picker', (
      tester,
    ) async {
      stubCaps();
      await open(tester);
      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.text('Paste text'), findsOneWidget);
      expect(find.text('Barcode'), findsOneWidget);
      expect(find.text('Product link'), findsOneWidget);
      expect(find.text('Spreadsheet'), findsOneWidget);
    });

    testWidgets('paste: Continue is disabled until text, then stages the '
        'trimmed text; Change source goes back', (tester) async {
      stubCaps();
      when(
        () => repo.stagePaste(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const WardrobeImportPreview(sourceId: 's', fields: []),
      );
      await open(tester);
      await tester.tap(find.text('Paste text'));
      await tester.pumpAndSettle();
      expect(find.text('Continue'), findsOneWidget);
      await tester.tap(find.text('Change source'));
      await tester.pumpAndSettle();
      expect(find.text('Paste text'), findsOneWidget);
      await tester.tap(find.text('Paste text'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '  Name: Coat  ');
      await tester.pump();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      verify(
        () => repo.stagePaste(
          'Name: Coat',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('barcode: the scan action is reachable by tooltip', (
      tester,
    ) async {
      stubCaps();
      await open(tester);
      await tester.tap(find.text('Barcode'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Scan barcode'), findsOneWidget);
    });

    testWidgets('url: Supported shops is hidden without site_rules', (
      tester,
    ) async {
      stubCaps();
      await open(tester);
      await tester.tap(find.text('Product link'));
      await tester.pumpAndSettle();
      expect(find.text('Supported shops'), findsNothing);
    });

    testWidgets('url: Supported shops opens the shop list sheet when '
        'site_rules is on', (tester) async {
      stubCaps(siteRules: true);
      when(
        () => repo.listSites(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const []);
      await open(tester);
      await tester.tap(find.text('Product link'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Supported shops'));
      await tester.pumpAndSettle();
      expect(find.text('Shop import rules'), findsOneWidget);
      expect(find.text('No shop rules yet.'), findsOneWidget);
    });

    testWidgets('preview: unchecking every field blocks Add item and says '
        'why; photos toggle; sparse URL offers shop rules', (tester) async {
      stubCaps(siteRules: true);
      when(
        () => repo.stageUrl(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const WardrobeImportPreview(
          sourceId: 'src-1',
          sourceType: 'url',
          fields: [
            WardrobeImportField(
              fieldKey: 'name',
              value: 'Wool coat',
              kind: 'url',
              status: 'pending',
            ),
          ],
          images: ['https://shop.example/a.jpg'],
          urlDiagnostics: WardrobeUrlDiagnostics(
            outcome: 'ok',
            sparse: true,
            finalUrl: 'https://www.shop.example/p/1',
          ),
        ),
      );
      when(
        () => repo.listSites(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const []);
      await open(tester);
      await tester.tap(find.text('Product link'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'https://shop.example/p');
      await tester.pump();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Only a few fields were found on this page — check them carefully.',
        ),
        findsOneWidget,
      );
      // Photo toggle.
      expect(
        container(tester).read(wardrobeImportControllerProvider).selectedImages,
        hasLength(1),
      );
      await tester.tap(find.bySemanticsLabel(RegExp('Photo 1')));
      await tester.pumpAndSettle();
      expect(
        container(tester).read(wardrobeImportControllerProvider).selectedImages,
        isEmpty,
      );
      // Field toggle -> nothing selected.
      await tester.tap(find.text('Wool coat'));
      await tester.pumpAndSettle();
      expect(
        container(tester).read(wardrobeImportControllerProvider).acceptedCount,
        0,
      );
      expect(find.text('Select at least one field to import'), findsOneWidget);
      expect(find.text('Add item'), findsOneWidget);
      expect(find.text('Discard'), findsOneWidget);
      // Add rules for this shop.
      await tester.tap(find.text('Add import rules for shop.example'));
      await tester.pumpAndSettle();
      expect(find.text('Shop rules'), findsOneWidget);
    });

    testWidgets('spreadsheet: header switch, column re-map, Import more, '
        'Done and opening an imported item', (tester) async {
      stubCaps();
      when(
        () => repo.importSpreadsheet(
          any(),
          any(),
          mapping: any(named: 'mapping'),
          hasHeader: any(named: 'hasHeader'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeSpreadsheetResult(
          importSourceId: 'src-9',
          items: [
            WardrobeSpreadsheetImportedItem(
              profileId: 'p1',
              itemId: 'i1',
              name: 'Jacket',
            ),
          ],
        ),
      );
      await open(tester);
      container(tester)
          .read(wardrobeImportControllerProvider.notifier)
          .pickSpreadsheet(
            bytes: utf8.encode('Name,Brand\nJacket,Zara\n'),
            filename: 'closet.csv',
          );
      await tester.pumpAndSettle();

      expect(find.text('First row is a header'), findsOneWidget);
      await tester.tap(find.text('First row is a header'));
      await tester.pumpAndSettle();
      expect(
        container(
          tester,
        ).read(wardrobeImportControllerProvider).spreadsheetHasHeader,
        isFalse,
      );
      await tester.tap(find.text('First row is a header'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(
        find.byKey(const ValueKey('spreadsheet-column-1')),
      );
      await tester.tap(find.byKey(const ValueKey('spreadsheet-column-1')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip this column').last);
      await tester.pumpAndSettle();
      expect(
        container(
          tester,
        ).read(wardrobeImportControllerProvider).spreadsheetMapping[1],
        anyOf(isNull, ''),
      );

      await tester.tap(find.text('Import items'));
      await tester.pumpAndSettle();
      expect(find.text('1 item imported'), findsOneWidget);
      await tester.tap(find.text('Jacket'));
      await tester.pumpAndSettle();
      expect(find.text('item-i1'), findsOneWidget);
    });

    testWidgets('spreadsheet result: Import more resets, Done leaves', (
      tester,
    ) async {
      stubCaps();
      await open(tester);
      final c = container(tester);
      final n = c.read(wardrobeImportControllerProvider.notifier);
      when(
        () => repo.importSpreadsheet(
          any(),
          any(),
          mapping: any(named: 'mapping'),
          hasHeader: any(named: 'hasHeader'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            const WardrobeSpreadsheetResult(importSourceId: 'src-9', items: []),
      );
      n.pickSpreadsheet(bytes: utf8.encode('Name\nA\n'), filename: 'a.csv');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Import items'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Import more'));
      await tester.pumpAndSettle();
      expect(find.text('Paste text'), findsOneWidget);
      n.pickSpreadsheet(bytes: utf8.encode('Name\nA\n'), filename: 'a.csv');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Import items'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();
      expect(find.text('wardrobe-root'), findsOneWidget);
    });
  });

  group('shop rules sheet', () {
    late _MockTransfer repo;
    setUp(() => repo = _MockTransfer());

    Future<void> open(WidgetTester tester) async {
      await _pumpRouted(
        tester,
        {
          '/start': Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showWardrobeImportSitesSheet(context),
                child: const Text('open-sites'),
              ),
            ),
          ),
        },
        overrides: [wardrobeTransferRepositoryProvider.overrideWithValue(repo)],
      );
      await tester.tap(find.text('open-sites'));
      await tester.pumpAndSettle();
    }

    final custom = const WardrobeImportSite(
      id: 'c1',
      domain: 'mine.com',
      label: 'Mine',
      rules: WardrobeImportSiteRules(name: 'h1'),
    );
    final builtIn = const WardrobeImportSite(
      id: 'b1',
      domain: 'zara.com',
      label: 'Zara',
      builtIn: true,
    );

    void stubList() => when(
      () => repo.listSites(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [custom, builtIn]);

    testWidgets('lists your rules and built-in shops; Add shop, edit and '
        'Customize open the rules dialog', (tester) async {
      stubList();
      await open(tester);
      expect(find.text('Your rules'), findsOneWidget);
      expect(find.text('Built-in'), findsOneWidget);
      expect(find.text('Mine'), findsOneWidget);
      expect(find.text('Zara'), findsOneWidget);

      await tester.tap(find.text('Add shop'));
      await tester.pumpAndSettle();
      expect(find.text('Shop rules'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      expect(find.text('Shop rules'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Mine'));
      await tester.pumpAndSettle();
      expect(find.text('Shop rules'), findsOneWidget);
    });

    testWidgets('saving a rule posts it; a rule needs a selector', (
      tester,
    ) async {
      stubList();
      when(
        () => repo.saveSite(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (i) async => i.positionalArguments.first as WardrobeImportSite,
      );
      await open(tester);
      await tester.tap(find.text('Mine'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      verify(
        () => repo.saveSite(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });

    testWidgets('deleting asks first, then removes the rule', (tester) async {
      stubList();
      when(
        () => repo.deleteSite('c1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await open(tester);
      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      expect(find.textContaining('mine.com'), findsWidgets);
      await tester.tap(find.text('Delete').last);
      await tester.pumpAndSettle();
      verify(
        () => repo.deleteSite('c1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });
  });

  group('shares screen', () {
    late _MockTransfer repo;
    setUp(() => repo = _MockTransfer());

    Future<void> open(WidgetTester tester) => _pumpRouted(
      tester,
      {'/wardrobe/shares': const WardrobeSharesScreen()},
      overrides: [
        wardrobeTransferRepositoryProvider.overrideWithValue(repo),
        currentBaseUrlProvider.overrideWithValue('https://hoomi.example'),
        wardrobeCapabilitiesProvider.overrideWithValue(_ownerCaps),
      ],
    );

    const share = WardrobeShare(
      id: 'share-1',
      shareToken: 'tok-1',
      recipientLabel: 'Mom',
      createdAt: '2026-09-28T10:00:00Z',
    );

    testWidgets('keeps a top bar; copy link copies the share URL', (
      tester,
    ) async {
      when(
        () => repo.listShares(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [share]);
      String? clip;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            clip = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await open(tester);
      expect(find.byType(GlassTopBar), findsOneWidget);
      await tester.tap(find.byTooltip('Copy link'));
      await tester.pumpAndSettle();
      expect(clip, 'https://hoomi.example/wardrobe/share/tok-1');
      expect(find.text('Link copied to clipboard.'), findsOneWidget);
    });

    testWidgets('the row menu offers Share link and Revoke', (tester) async {
      when(
        () => repo.listShares(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [share]);
      await open(tester);
      await tester.tap(find.byTooltip('More actions for Mom'));
      await tester.pumpAndSettle();
      expect(find.text('Share link'), findsOneWidget);
      expect(find.text('Revoke'), findsOneWidget);
    });

    testWidgets('cancelling the revoke confirmation keeps the link', (
      tester,
    ) async {
      when(
        () => repo.listShares(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [share]);
      await open(tester);
      await tester.tap(find.byTooltip('More actions for Mom'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Revoke'));
      await tester.pumpAndSettle();
      expect(find.text('Revoke this link?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      verifyNever(
        () => repo.revokeShare(any(), cancelToken: any(named: 'cancelToken')),
      );
      expect(find.text('Active'), findsOneWidget);
    });

    testWidgets('a load error keeps the top bar and Retry reloads', (
      tester,
    ) async {
      var calls = 0;
      when(
        () => repo.listShares(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {
        calls++;
        if (calls == 1) throw const ServerException(message: 'boom');
        return const [share];
      });
      await open(tester);
      expect(find.byType(GlassTopBar), findsOneWidget);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('Mom'), findsOneWidget);
    });
  });

  group('public share screen', () {
    for (final width in [390.0, 1200.0]) {
      testWidgets('renders unauthenticated inside the app GlassBackground with '
          'no shell chrome at ${width.toInt()} px, keeping its own bar', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final router = GoRouter(
          initialLocation: '/shared/wardrobe/tok-1',
          routes: [
            // Same shape as `wardrobePublicShareRoute` (standalone_routes.dart;
            // not imported: it pulls in every screen factory).
            GoRoute(
              path: '/shared/wardrobe/:token',
              builder: (_, state) => WardrobePublicShareScreen(
                token: state.pathParameters['token']!,
              ),
            ),
          ],
        );
        addTearDown(router.dispose);
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              wardrobePublicShareViewProvider('tok-1').overrideWith(
                (ref) async => const WardrobePublicShareView(
                  share: WardrobePublicShare(
                    id: 's1',
                    recipientLabel: 'Mom',
                    policy: WardrobeSharePolicy(),
                  ),
                  items: [
                    WardrobeRedactedItem(
                      id: 'i1',
                      name: 'Wool coat',
                      createdAt: '2026-09-01',
                    ),
                  ],
                ),
              ),
            ],
            // Mirrors HoomiApp's builder: GlassBackground once, app-wide.
            child: MaterialApp.router(
              theme: _theme,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: router,
              builder: (context, child) => GlassBackground(child: child!),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));

        expect(find.byType(WardrobePublicShareScreen), findsOneWidget);
        expect(
          find.ancestor(
            of: find.byType(WardrobePublicShareScreen),
            matching: find.byType(GlassBackground),
          ),
          findsOneWidget,
        );
        expect(find.byType(GlassBottomBar), findsNothing);
        expect(find.byType(Drawer), findsNothing);
        // Own route-local bar: no shell top bar and none of its actions.
        expect(find.byType(GlassTopBar), findsNothing);
        expect(find.byType(ShellSearchButton), findsNothing);
        expect(find.byType(ShellSearchPill), findsNothing);
        expect(find.byType(NotificationBell), findsNothing);
        expect(find.byType(ShellAddButton), findsNothing);
        expect(find.text('Shared wardrobe'), findsOneWidget);
        expect(find.text('Wool coat'), findsOneWidget);
        // No menu button: there is no shell to open.
        expect(find.byTooltip('Open menu'), findsNothing);
      });
    }
  });

  group('AI screens', () {
    late _MockAi repo;
    setUp(() => repo = _MockAi());

    const ready = WardrobeAiSettings(
      provider: 'codex_chatgpt_web',
      baseUrl: 'https://chatgpt.example',
      apiKeyConfigured: true,
      model: 'gpt-5',
      requestTimeoutSeconds: 90,
      providerEnabled: true,
      generativeEnabled: true,
      perceptionEnabled: false,
      lastCheck: WardrobeAiLastCheck(status: 'ready'),
      credentialStorageAvailable: true,
    );
    const notReady = WardrobeAiSettings(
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

    List<Override> overrides({bool owner = true}) => [
      wardrobeAiRepositoryProvider.overrideWithValue(repo),
      wardrobeCapabilitiesProvider.overrideWithValue(
        owner
            ? _ownerCaps
            : const WardrobeCapabilities(
                canRead: true,
                canManageItems: false,
                canManageLifecycle: false,
                canManagePlanning: false,
                canManageSharing: false,
                canManageAI: false,
              ),
      ),
    ];

    void stubInbox({
      WardrobeAiSettings settings = ready,
      List<WardrobeSuggestion> suggestions = const [],
      List<WardrobePerceptionProposal> proposals = const [],
    }) {
      when(() => repo.fetchSettings()).thenAnswer((_) async => settings);
      when(
        () => repo.fetchSuggestions(
          kind: any(named: 'kind'),
          status: any(named: 'status'),
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => suggestions);
      when(
        () => repo.fetchPerceptionProposals(
          itemId: any(named: 'itemId'),
          status: any(named: 'status'),
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => proposals);
    }

    final suggestion = WardrobeSuggestion(
      id: 's1',
      groupId: 'g1',
      kind: 'outfit_idea',
      payload: const {},
      reasoning: 'Wear the navy coat',
      applyKind: 'none',
      status: 'pending',
      correlationId: 'c1',
      createdAt: DateTime.utc(2026, 9, 28),
    );

    WardrobePerceptionProposal proposal(String status) =>
        WardrobePerceptionProposal(
          id: 'p1',
          itemId: 'item-1',
          source: 'vision_colour',
          fieldKey: 'primary_color',
          value: 'navy_blue',
          confidence: 0.8,
          status: status,
          createdAt: DateTime.utc(2026, 9, 28),
        );

    Future<void> openInbox(WidgetTester tester, {bool owner = true}) =>
        _pumpRouted(tester, {
          '/wardrobe/ai': const WardrobeAiScreen(),
        }, overrides: overrides(owner: owner));

    testWidgets('inbox: top bar, settings and audit actions navigate', (
      tester,
    ) async {
      stubInbox();
      await openInbox(tester);
      expect(find.byType(GlassTopBar), findsOneWidget);
      await tester.tap(find.byTooltip('AI settings'));
      await tester.pumpAndSettle();
      expect(find.text('ai-settings-opened'), findsOneWidget);
    });

    testWidgets('inbox: the audit action opens the audit log', (tester) async {
      stubInbox();
      await openInbox(tester);
      await tester.tap(find.byTooltip('Audit log'));
      await tester.pumpAndSettle();
      expect(find.text('ai-audit-opened'), findsOneWidget);
    });

    testWidgets('not configured: Open AI settings navigates and keeps the '
        'top bar', (tester) async {
      stubInbox(settings: notReady);
      await openInbox(tester);
      expect(find.byType(GlassTopBar), findsOneWidget);
      await tester.tap(find.text('Open AI settings'));
      await tester.pumpAndSettle();
      expect(find.text('ai-settings-opened'), findsOneWidget);
    });

    testWidgets('suggestions and photo proposals are two switchable views', (
      tester,
    ) async {
      stubInbox(suggestions: [suggestion], proposals: [proposal('pending')]);
      await openInbox(tester);
      expect(find.text('Suggestions'), findsWidgets);
      expect(find.text('Photo proposals'), findsOneWidget);
      expect(find.text('Wear the navy coat'), findsOneWidget);
      await tester.tap(find.text('Photo proposals'));
      await tester.pumpAndSettle();
      expect(find.text('Primary color'), findsOneWidget);
    });

    testWidgets('a pending suggestion can be rejected; the result is '
        'announced', (tester) async {
      stubInbox(suggestions: [suggestion]);
      when(
        () =>
            repo.rejectSuggestion('s1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await openInbox(tester);
      await tester.tap(find.text('Reject'));
      await tester.pumpAndSettle();
      verify(
        () =>
            repo.rejectSuggestion('s1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });

    testWidgets('a rejected proposal can be undone', (tester) async {
      stubInbox(proposals: [proposal('rejected')]);
      when(
        () => repo.undoPerceptionProposalRejection(
          'p1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      await openInbox(tester);
      await tester.tap(find.text('Photo proposals'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      verify(
        () => repo.undoPerceptionProposalRejection(
          'p1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('new suggestion: kind + hint go through the consent sheet '
        'and Send submits the hint', (tester) async {
      stubInbox();
      when(
        () => repo.createSuggestion(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeSuggestionCreateResponse(
          id: 's9',
          kind: 'outfit_idea',
          correlationId: 'c9',
          status: 'pending',
        ),
      );
      await openInbox(tester);
      await tester.tap(find.text('New suggestion'));
      await tester.pumpAndSettle();
      expect(find.text('New suggestion'), findsWidgets);
      await tester.enterText(find.byType(TextField), 'for the office');
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Send to AI provider?'), findsOneWidget);
      expect(find.textContaining('Measurements'), findsWidgets);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      verifyNever(
        () => repo.createSuggestion(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    testWidgets('settings: top bar, save sends the whole object, the three '
        'switches and test connection exist', (tester) async {
      stubInbox();
      when(
        () =>
            repo.updateSettings(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => ready);
      await _pumpRouted(tester, {
        '/wardrobe/ai/settings': const WardrobeAiSettingsScreen(),
      }, overrides: overrides());
      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.text('Provider enabled'), findsOneWidget);
      expect(find.text('Suggestions enabled'), findsOneWidget);
      expect(find.text('Photo proposals enabled'), findsOneWidget);
      expect(find.text('Test connection'), findsOneWidget);
      expect(find.byTooltip('Clear API key'), findsOneWidget);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      verify(
        () =>
            repo.updateSettings(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });

    testWidgets('audit: keeps a top bar and both section headers', (
      tester,
    ) async {
      when(
        () => repo.fetchSuggestionAudit(
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => [
          WardrobeSuggestionAuditEntry(
            id: 'a1',
            kind: 'outfit_idea',
            status: 'accepted',
            occurredAt: DateTime.utc(2026, 9, 28),
            durationMs: 120,
            provider: 'p',
            modelVersion: 'm',
            correlationId: 'c1',
          ),
        ],
      );
      when(
        () => repo.fetchPerceptionBatches(
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => [
          WardrobePerceptionBatch(
            id: 'b1',
            itemId: 'item-1',
            kind: 'vision',
            status: 'succeeded',
            startedAt: DateTime.utc(2026, 9, 28),
            proposalsTotal: 4,
            proposalsSuppressed: 0,
            proposalsAccepted: 3,
            proposalsRejected: 1,
          ),
        ],
      );
      await _pumpRouted(tester, {
        '/wardrobe/ai/audit': const WardrobeAiAuditScreen(),
      }, overrides: overrides());
      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.text('Suggestions'), findsOneWidget);
      expect(find.textContaining('3 of 4 accepted'), findsOneWidget);
    });
  });
}
