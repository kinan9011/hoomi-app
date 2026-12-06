// Widget tests for WardrobeReportsScreen: localized verb tabs and
// candidate facts, Buy "gap" candidates (nil item id) not linking to an
// item page, the stale-coverage note, the owner-only style profile inside
// the scroll view, and layout at 320 px in Arabic with 2x text.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/reports/wardrobe_reports_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/reports/widgets/wardrobe_style_profile_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockPlanningRepository extends Mock
    implements WardrobePlanningRepository {}

class _MockItemsRepository extends Mock implements WardrobeItemsRepository {}

WardrobeCapabilities _caps({required bool owner}) => WardrobeCapabilities(
  canRead: true,
  canManageItems: owner,
  canManageLifecycle: owner,
  canManagePlanning: owner,
  canManageSharing: owner,
  canManageAI: owner,
);

void main() {
  late _MockPlanningRepository planning;
  late _MockItemsRepository items;

  setUp(() {
    planning = _MockPlanningRepository();
    items = _MockItemsRepository();
    when(
      () => items.fetchStyleProfile(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeStyleProfileResponse(empty: true));
    when(
      () => planning.fetchReport(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((invocation) async {
      final verb = invocation.positionalArguments.first as String;
      return switch (verb) {
        'keep' => const WardrobeReport(
          verb: 'keep',
          coverage: WardrobeCoverage(
            wornAtLeastOnce: 1200,
            loggedFraction: 0.84,
            stale: true,
          ),
          candidates: [
            WardrobeReportCandidate(
              itemId: '8f14e45f-ceea-4b6d-8e0c-1a2b3c4d5e6f',
              name: 'Wool overcoat',
              reason: 'High rotation — keep wearing.',
              metric: '28.40 per wear',
              daysOwned: 412,
              wears: 3,
              costPerWearMinor: 2840,
            ),
          ],
        ),
        'buy' => const WardrobeReport(
          verb: 'buy',
          coverage: WardrobeCoverage(),
          candidates: [
            WardrobeReportCandidate(
              itemId: '00000000-0000-0000-0000-000000000000',
              name: 'shoes',
              reason: 'Rule requires category "shoes".',
              metric: 'from outfit rule',
            ),
          ],
        ),
        _ => WardrobeReport(verb: verb, coverage: const WardrobeCoverage()),
      };
    });
  });

  Future<void> pump(
    WidgetTester tester, {
    bool owner = true,
    Locale locale = const Locale('en'),
    Size size = const Size(800, 1400),
    double textScale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobePlanningRepositoryProvider.overrideWithValue(planning),
          wardrobeItemsRepositoryProvider.overrideWithValue(items),
          wardrobeCapabilitiesProvider.overrideWithValue(_caps(owner: owner)),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const WardrobeReportsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('candidate facts are built from the structured fields', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('Wool overcoat'), findsOneWidget);
    expect(
      find.text('Owned 412 days · Worn 3 times · 28.40 per wear'),
      findsOneWidget,
    );
    expect(find.text('1,200'), findsOneWidget);
    expect(find.text('84%'), findsOneWidget);
    expect(
      find.text('Few wears logged recently, so this report may be incomplete.'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });

  testWidgets('a Buy gap candidate is labelled and does not link', (
    tester,
  ) async {
    await pump(tester);

    await tester.tap(find.text('Buy'));
    await tester.pumpAndSettle();

    expect(
      find.text('Gaps found by your outfit rules and looks.'),
      findsOneWidget,
    );
    expect(find.text('Not in your wardrobe yet'), findsOneWidget);
    expect(find.textContaining('from outfit rule'), findsNothing);
    expect(find.byIcon(Icons.chevron_right), findsNothing);
  });

  testWidgets('the style profile shows for the owner only', (tester) async {
    await pump(tester);
    expect(find.byType(WardrobeStyleProfileCard), findsOneWidget);

    await pump(tester, owner: false);
    expect(find.byType(WardrobeStyleProfileCard), findsNothing);
  });

  testWidgets('German verb tabs and number formats', (tester) async {
    await pump(tester, locale: const Locale('de'));

    expect(find.text('1.200'), findsOneWidget);
    expect(find.textContaining('28,40'), findsOneWidget);
  });

  testWidgets('fits 320 px in Arabic with 2x text', (tester) async {
    await pump(
      tester,
      locale: const Locale('ar'),
      size: const Size(320, 800),
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -2000));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  test('candidate reasons are localized by code with the item currency, '
      'and unknown codes fall back to the English reason (WR37/WR38)', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final de = lookupAppLocalizations(const Locale('de'));
    const sell = WardrobeReportCandidate(
      itemId: 'i-1',
      name: 'Coat',
      reason: 'Not worn in 180 days; roughly 12.34.',
      code: 'sell_underused',
      params: {'stale_days': 180, 'price_minor': 1234},
      currency: 'USD',
    );

    final text = wardrobeReportCandidateReason(en, sell, 'en');
    expect(text, contains('180'));
    expect(text, contains(r'$12.34'));
    expect(wardrobeReportCandidateReason(de, sell, 'de'), isNot(sell.reason));

    const unknown = WardrobeReportCandidate(
      itemId: 'i-2',
      name: 'Hat',
      reason: 'Server text',
      code: 'something_new',
    );
    expect(wardrobeReportCandidateReason(en, unknown, 'en'), 'Server text');
  });
}
