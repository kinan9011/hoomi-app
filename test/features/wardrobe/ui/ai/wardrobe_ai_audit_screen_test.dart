// Widget tests for WardrobeAiAuditScreen: localized kind/status labels
// (never raw backend tokens), local-time timestamps, and layout at 320 px,
// RTL and 2x text.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_ai_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_ai_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/ai/wardrobe_ai_audit_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeAiRepository extends Mock implements WardrobeAiRepository {}

final _occurredAt = DateTime.utc(2026, 9, 28, 22, 30);

final _audit = WardrobeSuggestionAuditEntry(
  id: 'a1',
  kind: 'packing_list',
  provider: 'codex_chatgpt_web',
  modelVersion: 'gpt-5',
  durationMs: 1250,
  status: 'unavailable',
  correlationId: 'c1',
  occurredAt: _occurredAt,
);

final _batch = WardrobePerceptionBatch(
  id: 'b1',
  itemId: 'item-1',
  kind: 'receipt',
  status: 'succeeded',
  startedAt: _occurredAt,
  proposalsTotal: 4,
  proposalsSuppressed: 0,
  proposalsAccepted: 3,
  proposalsRejected: 1,
);

void main() {
  late _MockWardrobeAiRepository repository;

  setUp(() {
    repository = _MockWardrobeAiRepository();
    when(
      () => repository.fetchSuggestionAudit(
        kind: any(named: 'kind'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => [_audit]);
    when(
      () => repository.fetchPerceptionBatches(
        itemId: any(named: 'itemId'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => [_batch]);
  });

  Future<void> pumpScreen(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    double textScale = 1,
    bool canManageAI = true,
  }) async {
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
          home: const WardrobeAiAuditScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('rows use localized kind and status labels, never raw tokens', (
    tester,
  ) async {
    await pumpScreen(tester);

    expect(find.text('Packing list'), findsOneWidget);
    expect(find.text('Provider unavailable'), findsOneWidget);
    expect(find.text('Receipt'), findsOneWidget);
    expect(find.text('Completed'), findsOneWidget);
    expect(find.textContaining('packing_list'), findsNothing);
    expect(find.textContaining('unavailable ·'), findsNothing);
    expect(find.textContaining('3 of 4 accepted'), findsOneWidget);
    expect(find.textContaining('1,250 ms'), findsOneWidget);
  });

  testWidgets('a member sees an owner-only state and nothing is fetched '
      '(WR52: the audit 403s for members)', (tester) async {
    await pumpScreen(tester, canManageAI: false);

    expect(
      find.text('Only the collection owner can open this.'),
      findsOneWidget,
    );
    verifyNever(
      () => repository.fetchSuggestionAudit(
        kind: any(named: 'kind'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets('timestamps are shown in the local time zone', (tester) async {
    await pumpScreen(tester);

    final expected = DateFormat.yMMMd(
      'en',
    ).add_jm().format(_occurredAt.toLocal());
    expect(find.textContaining(expected), findsNWidgets(2));
  });

  testWidgets('empty history keeps the app bar and shows the empty state', (
    tester,
  ) async {
    when(
      () => repository.fetchSuggestionAudit(
        kind: any(named: 'kind'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => []);
    when(
      () => repository.fetchPerceptionBatches(
        itemId: any(named: 'itemId'),
        limit: any(named: 'limit'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => []);

    await pumpScreen(tester);

    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.byIcon(Icons.history), findsOneWidget);
  });

  testWidgets('Arabic RTL at 2x text on a 320 px phone lays out without '
      'overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpScreen(tester, locale: const Locale('ar'), textScale: 2);

    expect(tester.takeException(), isNull);
  });
}
