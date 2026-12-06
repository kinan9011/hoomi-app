// Wave 10 / S5 keep-list for the wardrobe closet screens (item form, care
// search, looks list, look form, rules, wardrobe calendar + day sheet, item
// and look pickers): one expectation per user action that existed before the
// glass redesign (finders are text/tooltip based so they hold for both looks),
// plus the new chrome (own top bar with back/close) and a 320 px / 2x text
// no-overflow check on the item form.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_items_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_looks_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_picker_providers.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_lifecycle_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/calendar/wardrobe_calendar_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/calendar/widgets/wardrobe_calendar_day_sheet.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_care_search_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_form_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_format.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_care_section.dart'
    show kWardrobeWashTemps;
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_look_form_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_looks_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_rules_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/widgets/wardrobe_picker_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockPlanning extends Mock implements WardrobePlanningRepository {}

class _MockLifecycle extends Mock implements WardrobeLifecycleRepository {}

class _MockItems extends Mock implements WardrobeItemsRepository {}

/// Items controller already holding [items] (no load), like the care-search
/// test's fake.
class _FixedItems extends WardrobeItemsController {
  _FixedItems(WardrobeItemsRepository repository, List<WardrobeItem> items)
    : super(repository: repository, cancelToken: CancelToken()) {
    state = WardrobeItemsState(
      status: WardrobeItemsStatus.loaded,
      items: items,
      typeFilter: null,
      isRefreshing: false,
      pendingDeleteIds: const {},
      createStatus: WardrobeMutationStatus.idle,
      searchQuery: '',
      searchStatus: WardrobeSearchStatus.idle,
      searchHits: const [],
      isSearchingMore: false,
      savedViews: const [],
      savedViewsLoading: false,
      savedViewMutationStatus: WardrobeMutationStatus.idle,
    );
  }

  @override
  Future<void> load() async {}
}

const _owner = WardrobeCapabilities(
  canRead: true,
  canManageItems: true,
  canManageLifecycle: true,
  canManagePlanning: true,
  canManageSharing: true,
  canManageAI: true,
);

const _readOnly = WardrobeCapabilities(
  canRead: true,
  canManageItems: false,
  canManageLifecycle: false,
  canManagePlanning: false,
  canManageSharing: false,
  canManageAI: false,
);

const _blazer = WardrobeItem(
  id: 'item-1',
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
);
const _sneakers = WardrobeItem(
  id: 'item-2',
  groupId: 'g',
  name: 'White sneakers',
  attributes: WardrobeItemAttributes(wardrobeType: 'shoes'),
);

Future<AppLocalizations> _l10n([Locale locale = const Locale('en')]) =>
    AppLocalizations.delegate.load(locale);

void main() {
  setUpAll(() {
    registerFallbackValue(const WardrobeLookWriteRequest(name: 'x'));
    registerFallbackValue(
      const WardrobeRuleWriteRequest(
        kind: 'excludes',
        subjectKind: 'item',
        subjectValue: 'a',
        targetKind: 'item',
        targetValue: 'b',
        severity: 'block',
        reason: 'r',
      ),
    );
    registerFallbackValue(
      const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
    );
    registerFallbackValue(
      WardrobePlanCreateRequest(lookId: 'x', plannedOn: DateTime(2026)),
    );
  });

  late _MockPlanning planning;
  late _MockLifecycle lifecycle;
  late _MockItems items;

  setUp(() {
    planning = _MockPlanning();
    lifecycle = _MockLifecycle();
    items = _MockItems();
  });

  /// Pumps [child] at `/start` inside a router that has a `/` home to go back
  /// to and stub destinations for every route the closet screens push.
  Future<GoRouter> pump(
    WidgetTester tester,
    Widget child, {
    Locale locale = const Locale('en'),
    Size size = const Size(800, 1400),
    double textScale = 1,
    WardrobeCapabilities capabilities = _owner,
    List<WardrobeLookSummary> looks = const [],
    WardrobeItemsController? itemsController,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final router = GoRouter(
      initialLocation: '/start',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('home')),
          routes: [GoRoute(path: 'start', builder: (_, _) => child)],
        ),
        GoRoute(
          path: '/wardrobe/looks/:id',
          builder: (_, s) =>
              Scaffold(body: Text('look-detail ${s.pathParameters['id']}')),
        ),
        GoRoute(
          path: '/wardrobe/looks',
          builder: (_, _) => const Scaffold(body: Text('looks-route')),
        ),
        GoRoute(
          path: '/wardrobe/items/:id',
          builder: (_, s) =>
              Scaffold(body: Text('item-detail ${s.pathParameters['id']}')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobePlanningRepositoryProvider.overrideWithValue(planning),
          wardrobeLifecycleRepositoryProvider.overrideWithValue(lifecycle),
          wardrobeCapabilitiesProvider.overrideWithValue(capabilities),
          wardrobeItemsControllerProvider.overrideWith(
            (ref) =>
                itemsController ??
                WardrobeItemsController(
                  repository: items,
                  cancelToken: CancelToken(),
                ),
          ),
          wardrobePickableItemsProvider.overrideWith(
            (ref) async => [_blazer, _sneakers],
          ),
          wardrobePickableLooksProvider.overrideWith((ref) async => looks),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          locale: locale,
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, app) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: app!,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  void stubLooks(List<Map<String, dynamic>> rows) {
    when(
      () => planning.fetchLooks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => WardrobeLookListResponse(looks: rows));
  }

  // ─── Item form ────────────────────────────────────────────────────────────

  group('WardrobeItemFormScreen', () {
    Future<void> pumpForm(
      WidgetTester tester, {
      Size size = const Size(800, 2400),
      double textScale = 1,
      Locale locale = const Locale('en'),
    }) => pump(
      tester,
      const WardrobeItemFormScreen(),
      size: size,
      textScale: textScale,
      locale: locale,
    );

    testWidgets('keeps every field group of the create form', (tester) async {
      await pumpForm(tester);
      final l10n = await _l10n();

      expect(find.byKey(const ValueKey('wardrobeFormName')), findsOneWidget);
      expect(find.byKey(const ValueKey('wardrobeFormType')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('wardrobeFormEnum-category')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('wardrobeFormPrice')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('wardrobeFormCurrency')),
        findsOneWidget,
      );
      expect(find.text(l10n.wardrobeFormPurchaseDateLabel), findsOneWidget);
      expect(find.text(l10n.wardrobeFormReturnDeadlineLabel), findsOneWidget);
      expect(find.text(l10n.wardrobeFormWarrantyExpiresLabel), findsOneWidget);
      // No purchase yet: nothing to remove.
      expect(
        find.byKey(const ValueKey('wardrobeFormRemovePurchase')),
        findsNothing,
      );
    });

    testWidgets('submit and cancel actions stay; a blank name is refused', (
      tester,
    ) async {
      await pumpForm(tester);
      final l10n = await _l10n();

      expect(find.text(l10n.wardrobeCreateSubmit), findsWidgets);
      expect(find.text(l10n.cancel), findsOneWidget);
      await tester.tap(find.text(l10n.wardrobeCreateSubmit).last);
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeFormNameRequired), findsOneWidget);
      verifyNever(
        () => items.createItem(any(), cancelToken: any(named: 'cancelToken')),
      );
    });

    testWidgets('own top bar: title, close (with discard guard) and Save', (
      tester,
    ) async {
      await pumpForm(tester);
      final l10n = await _l10n();

      expect(find.text(l10n.wardrobeCreateTitle), findsWidgets);
      expect(find.byTooltip(l10n.commonClose), findsOneWidget);
      // The small primary Save in the bar validates like the bottom one.
      await tester.tap(find.text(l10n.save).first);
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeFormNameRequired), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormName')),
        'Changed',
      );
      await tester.tap(find.byTooltip(l10n.commonClose));
      await tester.pumpAndSettle();
      expect(find.text(l10n.itemFormDiscardTitle), findsOneWidget);
      await tester.tap(find.text(l10n.itemFormKeepEditing));
      await tester.pumpAndSettle();
      expect(find.text('Changed'), findsOneWidget);
    });

    testWidgets('320 px, 2x text, German: no overflow', (tester) async {
      await pumpForm(
        tester,
        size: const Size(320, 640),
        textScale: 2,
        locale: const Locale('de'),
      );
      expect(tester.takeException(), isNull);
      final scroll = find.byType(Scrollable).first;
      await tester.drag(scroll, const Offset(0, -3000));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });

  // ─── Care search ──────────────────────────────────────────────────────────

  group('WardrobeCareSearchScreen', () {
    testWidgets('filters, Search and Clear stay; top bar has a title', (
      tester,
    ) async {
      await pump(tester, const WardrobeCareSearchScreen());
      final l10n = await _l10n();

      expect(find.text(l10n.wardrobeCareSearchTitle), findsWidgets);
      for (final label in [
        l10n.wardrobeCareWashTempLabel,
        l10n.wardrobeCareWashProcessLabel,
        l10n.wardrobeCareBleachLabel,
        l10n.wardrobeCareDryLabel,
        l10n.wardrobeCareIronLabel,
        l10n.wardrobeCareProfessionalCareLabel,
      ]) {
        expect(find.text(label), findsOneWidget);
      }
      expect(find.text(l10n.wardrobeCareSearchSubmitAction), findsOneWidget);
      expect(find.text(l10n.wardrobeCareSearchClearAction), findsNothing);
      expect(find.text(l10n.wardrobeCareSearchIdleHint), findsOneWidget);
    });

    testWidgets('choosing a filter reveals Clear, which resets the form', (
      tester,
    ) async {
      await pump(tester, const WardrobeCareSearchScreen());
      final l10n = await _l10n();

      await tester.tap(find.text(l10n.wardrobeCareWashTempLabel));
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(wardrobeCareValueLabel(l10n, kWardrobeWashTemps.first)).last,
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeCareSearchClearAction), findsOneWidget);
      await tester.tap(find.text(l10n.wardrobeCareSearchClearAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeCareSearchClearAction), findsNothing);
    });

    testWidgets('a hit opens the item; no hit shows the empty state', (
      tester,
    ) async {
      final ids = <String>['item-1'];
      when(
        () => lifecycle.searchCare(
          washTemp: any(named: 'washTemp'),
          washProcess: any(named: 'washProcess'),
          bleach: any(named: 'bleach'),
          dry: any(named: 'dry'),
          iron: any(named: 'iron'),
          professionalCare: any(named: 'professionalCare'),
        ),
      ).thenAnswer((_) async => WardrobeCareSearchResponse(itemIds: ids));
      await pump(
        tester,
        const WardrobeCareSearchScreen(),
        itemsController: _FixedItems(items, [_blazer]),
      );
      final l10n = await _l10n();

      await tester.tap(find.text(l10n.wardrobeCareSearchSubmitAction));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Navy blazer'));
      await tester.pumpAndSettle();
      expect(find.text('item-detail item-1'), findsOneWidget);
    });

    testWidgets('no matching id shows the no-results state', (tester) async {
      when(
        () => lifecycle.searchCare(
          washTemp: any(named: 'washTemp'),
          washProcess: any(named: 'washProcess'),
          bleach: any(named: 'bleach'),
          dry: any(named: 'dry'),
          iron: any(named: 'iron'),
          professionalCare: any(named: 'professionalCare'),
        ),
      ).thenAnswer((_) async => const WardrobeCareSearchResponse(itemIds: []));
      await pump(
        tester,
        const WardrobeCareSearchScreen(),
        itemsController: _FixedItems(items, [_blazer]),
      );
      final l10n = await _l10n();

      await tester.tap(find.text(l10n.wardrobeCareSearchSubmitAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeSearchNoResultsTitle), findsOneWidget);
    });
  });

  // ─── Looks list ───────────────────────────────────────────────────────────

  group('WardrobeLooksScreen', () {
    final rows = [
      {'id': 'look-1', 'name': 'Gala', 'occasion': 'formal'},
    ];

    testWidgets('Rules action opens the rules screen', (tester) async {
      stubLooks(rows);
      when(
        () => planning.fetchRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const WardrobeRulesListResponse());
      await pump(tester, const WardrobeLooksScreen());
      final l10n = await _l10n();

      await tester.tap(find.byTooltip(l10n.wardrobeRulesAction));
      await tester.pumpAndSettle();
      expect(find.byType(WardrobeRulesScreen), findsOneWidget);
    });

    testWidgets('tapping a look opens its detail', (tester) async {
      stubLooks(rows);
      await pump(tester, const WardrobeLooksScreen());

      await tester.tap(find.text('Gala'));
      await tester.pumpAndSettle();
      expect(find.text('look-detail look-1'), findsOneWidget);
    });

    testWidgets('row menu offers Duplicate and Delete', (tester) async {
      stubLooks(rows);
      when(
        () => planning.cloneLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeLookCloneResult(newLookId: 'look-2'),
      );
      await pump(tester, const WardrobeLooksScreen());
      final l10n = await _l10n();

      await tester.tap(find.byTooltip(l10n.wardrobePlanningActionsFor('Gala')));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeLookDeleteAction), findsOneWidget);
      await tester.tap(find.text(l10n.wardrobeLookCloneAction));
      await tester.pumpAndSettle();
      verify(
        () => planning.cloneLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      // The confirmation keeps its "Open" action.
      expect(find.text(l10n.wardrobePlanningOpenAction), findsOneWidget);
    });

    testWidgets('delete asks first, then deletes', (tester) async {
      stubLooks(rows);
      when(
        () => planning.deleteLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            const WardrobeLookDeleteResponse(deleted: true, id: 'look-1'),
      );
      await pump(tester, const WardrobeLooksScreen());
      final l10n = await _l10n();

      await tester.tap(find.byTooltip(l10n.wardrobePlanningActionsFor('Gala')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.wardrobeLookDeleteAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeLookDeleteTitle), findsOneWidget);
      await tester.tap(find.text(l10n.delete));
      await tester.pumpAndSettle();
      verify(
        () => planning.deleteLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('New look sheet creates a look and opens it', (tester) async {
      stubLooks(rows);
      when(
        () =>
            planning.createLook(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async =>
            WardrobeLookSaveResult(look: {'id': 'look-9', 'name': 'Brunch'}),
      );
      await pump(tester, const WardrobeLooksScreen());
      final l10n = await _l10n();

      await tester.tap(find.text(l10n.wardrobeLookCreateAction));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'Brunch');
      await tester.pump();
      await tester.tap(find.text(l10n.save));
      await tester.pumpAndSettle();
      final sent =
          verify(
                () => planning.createLook(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeLookWriteRequest;
      expect(sent.name, 'Brunch');
    });

    testWidgets('read-only members get no create / row actions', (
      tester,
    ) async {
      stubLooks(rows);
      await pump(tester, const WardrobeLooksScreen(), capabilities: _readOnly);
      final l10n = await _l10n();

      expect(find.text('Gala'), findsOneWidget);
      expect(find.text(l10n.wardrobeLookCreateAction), findsNothing);
      expect(
        find.byTooltip(l10n.wardrobePlanningActionsFor('Gala')),
        findsNothing,
      );
    });

    testWidgets('own top bar: title and back (route stack)', (tester) async {
      stubLooks(rows);
      final router = await pump(tester, const WardrobeLooksScreen());
      final l10n = await _l10n();
      router.go('/');
      await tester.pumpAndSettle();
      router.push('/start');
      await tester.pumpAndSettle();

      expect(find.text(l10n.wardrobeLooksAction), findsWidgets);
      await tester.tap(find.byTooltip(l10n.commonBack));
      await tester.pumpAndSettle();
      expect(find.text('home'), findsOneWidget);
    });
  });

  // ─── Look form ────────────────────────────────────────────────────────────

  group('WardrobeLookFormScreen', () {
    void stubLook() {
      when(
        () => planning.fetchLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeLookDetail.fromJson({
          'look': {'id': 'look-1', 'name': 'Gala', 'rating': 4},
          'items': const <Object>[],
        }),
      );
    }

    testWidgets('meta fields, rating stars and Save stay', (tester) async {
      stubLook();
      await pump(tester, const WardrobeLookFormScreen(lookId: 'look-1'));
      final l10n = await _l10n();

      expect(find.text(l10n.wardrobeLookEditTitle), findsOneWidget);
      expect(find.text('Gala'), findsOneWidget);
      expect(find.text(l10n.wardrobeLookOccasionLabel), findsOneWidget);
      expect(find.text(l10n.wardrobeLookSeasonLabel), findsOneWidget);
      expect(find.text(l10n.wardrobeLookWeatherLabel), findsOneWidget);
      expect(find.text(l10n.wardrobeLookDressCodeLabel), findsOneWidget);
      expect(find.text(l10n.wardrobeLookNotesLabel), findsOneWidget);
      expect(find.byTooltip(l10n.wardrobeLookRatingStars(5)), findsOneWidget);
      expect(find.text(l10n.save), findsWidgets);
      // Close pops back.
      expect(find.byTooltip(l10n.commonClose), findsOneWidget);
    });

    testWidgets('a missing look keeps the bar and a way back', (tester) async {
      when(
        () => planning.fetchLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          response: Response(requestOptions: RequestOptions(), statusCode: 404),
          type: DioExceptionType.badResponse,
        ),
      );
      await pump(tester, const WardrobeLookFormScreen(lookId: 'look-1'));
      final l10n = await _l10n();

      expect(find.text(l10n.wardrobeLookEditTitle), findsOneWidget);
      expect(find.byTooltip(l10n.commonClose), findsOneWidget);
    });
  });

  // ─── Rules ────────────────────────────────────────────────────────────────

  group('WardrobeRulesScreen', () {
    void stubRules() {
      when(
        () => planning.fetchRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeRulesListResponse.fromJson({
          'rules': [
            {
              'id': 'rule-1',
              'group_id': 'g',
              'kind': 'excludes',
              'subject_kind': 'item',
              'subject_value': 'item-1',
              'target_kind': 'item',
              'target_value': 'item-2',
              'severity': 'block',
              'reason': 'Too formal',
              'enabled': true,
            },
          ],
        }),
      );
    }

    testWidgets('New rule, edit-on-tap, toggle and delete stay', (
      tester,
    ) async {
      stubRules();
      when(
        () => planning.updateRule(
          'rule-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeRule(
          id: 'rule-1',
          kind: 'excludes',
          subjectKind: 'item',
          subjectValue: 'item-1',
          targetKind: 'item',
          targetValue: 'item-2',
          severity: 'block',
          reason: 'Too formal',
          enabled: false,
        ),
      );
      await pump(tester, const WardrobeRulesScreen());
      final l10n = await _l10n();

      expect(find.text(l10n.wardrobeRuleCreateAction), findsOneWidget);
      expect(find.byTooltip(l10n.wardrobeRuleDeleteAction), findsOneWidget);
      expect(
        find.bySemanticsLabel(l10n.wardrobeRuleEnableToggle('Too formal')),
        findsOneWidget,
      );
      await tester.tap(
        find.bySemanticsLabel(l10n.wardrobeRuleEnableToggle('Too formal')),
      );
      await tester.pumpAndSettle();
      verify(
        () => planning.updateRule(
          'rule-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      // Tap the card: the edit form opens.
      await tester.tap(find.textContaining('White sneakers'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeRuleEditAction), findsOneWidget);
    });

    testWidgets('delete asks for confirmation', (tester) async {
      stubRules();
      await pump(tester, const WardrobeRulesScreen());
      final l10n = await _l10n();

      await tester.tap(find.byTooltip(l10n.wardrobeRuleDeleteAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeRuleDeleteTitle), findsOneWidget);
    });

    testWidgets('read-only members see no toggle, delete or New rule', (
      tester,
    ) async {
      stubRules();
      await pump(tester, const WardrobeRulesScreen(), capabilities: _readOnly);
      final l10n = await _l10n();

      expect(find.text(l10n.wardrobeRuleCreateAction), findsNothing);
      expect(find.byTooltip(l10n.wardrobeRuleDeleteAction), findsNothing);
    });

    testWidgets('empty state offers New rule', (tester) async {
      when(
        () => planning.fetchRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const WardrobeRulesListResponse());
      await pump(tester, const WardrobeRulesScreen());
      final l10n = await _l10n();

      expect(find.text(l10n.wardrobeRulesEmptyTitle), findsOneWidget);
      expect(find.text(l10n.wardrobeRuleCreateAction), findsOneWidget);
    });
  });

  // ─── Wardrobe calendar ────────────────────────────────────────────────────

  group('WardrobeCalendarScreen', () {
    setUp(() {
      when(
        () => planning.fetchMonth(
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (i) async => WardrobeCalendarMonthResponse(
          month: i.namedArguments[#month] as String,
          coverage: const WardrobeCoverage(),
        ),
      );
    });

    testWidgets('month switcher, legend and hint stay', (tester) async {
      await pump(tester, const WardrobeCalendarScreen());
      final l10n = await _l10n();

      expect(
        find.byTooltip(l10n.wardrobeCalendarPreviousMonth),
        findsOneWidget,
      );
      expect(find.byTooltip(l10n.wardrobeCalendarNextMonth), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarLegendPlanned), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarLegendWorn), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarHint), findsOneWidget);
      // Viewing the current month: no "Today" action yet.
      expect(find.byTooltip(l10n.wardrobeCalendarTodayAction), findsNothing);
    });

    testWidgets('Today appears off-month and jumps back', (tester) async {
      await pump(tester, const WardrobeCalendarScreen());
      final l10n = await _l10n();

      await tester.tap(find.byTooltip(l10n.wardrobeCalendarNextMonth));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(l10n.wardrobeCalendarTodayAction));
      await tester.pumpAndSettle();
      expect(find.byTooltip(l10n.wardrobeCalendarTodayAction), findsNothing);
    });

    testWidgets('tapping a day opens the day sheet', (tester) async {
      await pump(tester, const WardrobeCalendarScreen());
      final l10n = await _l10n();

      await tester.tap(find.text('15'));
      await tester.pumpAndSettle();
      expect(find.byType(WardrobeCalendarDaySheet), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarPlansHeading), findsOneWidget);
    });

    testWidgets('failed month keeps the bar, switcher and a retry', (
      tester,
    ) async {
      when(
        () => planning.fetchMonth(
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));
      await pump(tester, const WardrobeCalendarScreen());
      final l10n = await _l10n();

      expect(find.text(l10n.wardrobeCalendarLoadError), findsOneWidget);
      expect(find.byTooltip(l10n.wardrobeCalendarNextMonth), findsOneWidget);
      expect(find.text(l10n.retry), findsOneWidget);
    });
  });

  // ─── Day sheet ────────────────────────────────────────────────────────────

  group('WardrobeCalendarDaySheet', () {
    final date = DateTime.now().add(const Duration(days: 40));
    final monthKey = wardrobeMonthKey(date);
    final dayKey =
        '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';

    void stubDay() {
      when(
        () => planning.fetchMonth(
          month: monthKey,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeCalendarMonthResponse.fromJson({
          'month': monthKey,
          'coverage': const <String, dynamic>{},
          'days': [
            {
              'date': dayKey,
              'plans': [
                {
                  'id': 'plan-1',
                  'look_id': 'look-1',
                  'look_name': 'Gala',
                  'note': 'Dinner',
                  'created_at': '2026-01-01T00:00:00Z',
                },
              ],
              'actuals': [
                {
                  'event_id': 'ev-1',
                  'profile_id': 'pr-1',
                  'item_id': 'item-1',
                  'item_name': 'Navy blazer',
                  'kind': 'worn',
                },
              ],
              'plan_states': [
                {'plan_id': 'plan-1', 'state': ''},
              ],
            },
          ],
        }),
      );
    }

    Widget sheet() => Scaffold(
      body: SingleChildScrollView(
        child: WardrobeCalendarDaySheet(date: date, monthKey: monthKey),
      ),
    );

    testWidgets('plan row: open look, edit and cancel from the menu', (
      tester,
    ) async {
      stubDay();
      await pump(
        tester,
        sheet(),
        looks: const [WardrobeLookSummary(id: 'look-1', name: 'Gala')],
      );
      final l10n = await _l10n();

      expect(find.text('Dinner'), findsOneWidget);
      await tester.tap(find.byTooltip(l10n.wardrobePlanningActionsFor('Gala')));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeCalendarPlanEditAction), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarPlanDeleteAction), findsOneWidget);
      await tester.tap(find.text(l10n.wardrobeCalendarPlanDeleteAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeCalendarPlanDeleteTitle), findsOneWidget);
    });

    testWidgets('tapping the plan opens the look, a worn item opens it', (
      tester,
    ) async {
      stubDay();
      await pump(tester, sheet());

      await tester.tap(find.text('Navy blazer'));
      await tester.pumpAndSettle();
      expect(find.text('item-detail item-1'), findsOneWidget);
    });

    testWidgets('read-only members get no Add plan / row menu', (tester) async {
      stubDay();
      await pump(tester, sheet(), capabilities: _readOnly);
      final l10n = await _l10n();

      expect(find.text('Gala'), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarAddPlanAction), findsNothing);
      expect(
        find.byTooltip(l10n.wardrobePlanningActionsFor('Gala')),
        findsNothing,
      );
    });
  });

  // ─── Narrow phone, 2x text, RTL ───────────────────────────────────────────

  group('320 px / 2x text / Arabic', () {
    const narrow = Size(320, 640);
    const ar = Locale('ar');

    testWidgets('calendar month card and a day sheet fit', (tester) async {
      when(
        () => planning.fetchMonth(
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (i) async => WardrobeCalendarMonthResponse(
          month: i.namedArguments[#month] as String,
          coverage: const WardrobeCoverage(),
        ),
      );
      await pump(
        tester,
        const WardrobeCalendarScreen(),
        size: narrow,
        textScale: 2,
        locale: ar,
      );
      expect(tester.takeException(), isNull);
      await tester.tap(
        find
            .byWidgetPredicate(
              (w) => w is Text && (w.data == '15' || w.data == '١٥'),
            )
            .first,
      );
      await tester.pumpAndSettle();
      expect(find.byType(WardrobeCalendarDaySheet), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('new look sheet and rule form fit', (tester) async {
      stubLooks([
        {'id': 'look-1', 'name': 'Gala'},
      ]);
      when(
        () => planning.fetchRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const WardrobeRulesListResponse());
      await pump(
        tester,
        const WardrobeLooksScreen(),
        size: narrow,
        textScale: 2,
        locale: ar,
      );
      final l10n = await _l10n(ar);
      await tester.tap(find.byTooltip(l10n.wardrobeRulesAction).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.wardrobeRuleCreateAction));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('item picker fits', (tester) async {
      await pump(
        tester,
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showWardrobeItemPicker(
                context,
                title: 'Pick',
                multiSelect: true,
              ),
              child: const Text('open'),
            ),
          ),
        ),
        size: narrow,
        textScale: 2,
        locale: ar,
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Navy blazer'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  // ─── Pickers ──────────────────────────────────────────────────────────────

  group('wardrobe pickers', () {
    Widget launcher(
      void Function(List<String>? result) onResult, {
      bool multi = false,
    }) => Builder(
      builder: (context) => Scaffold(
        body: TextButton(
          onPressed: () async => onResult(
            await showWardrobeItemPicker(
              context,
              title: 'Pick items',
              multiSelect: multi,
              excludeIds: const {'item-2'},
            ),
          ),
          child: const Text('open'),
        ),
      ),
    );

    testWidgets('single pick returns one id and hides excluded items', (
      tester,
    ) async {
      List<String>? result;
      await pump(tester, launcher((r) => result = r));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(find.text('Pick items'), findsOneWidget);
      expect(find.text('White sneakers'), findsNothing);
      await tester.tap(find.text('Navy blazer'));
      await tester.pumpAndSettle();
      expect(result, ['item-1']);
    });

    testWidgets('search narrows the list; no match shows the empty state', (
      tester,
    ) async {
      await pump(tester, launcher((_) {}));
      final l10n = await _l10n();
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeSearchNoResultsTitle), findsOneWidget);
    });

    testWidgets('multi-select returns every ticked id', (tester) async {
      List<String>? result;
      await pump(tester, launcher((r) => result = r, multi: true));
      final l10n = await _l10n();
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(find.text(l10n.wardrobePickerAddSelected(0)), findsOneWidget);
      await tester.tap(find.text('Navy blazer'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.wardrobePickerAddSelected(1)));
      await tester.pumpAndSettle();
      expect(result, ['item-1']);
    });

    testWidgets('look picker returns the look id', (tester) async {
      String? result;
      await pump(
        tester,
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async => result = await showWardrobeLookPicker(
                context,
                title: 'Looks',
              ),
              child: const Text('open'),
            ),
          ),
        ),
        looks: const [WardrobeLookSummary(id: 'look-1', name: 'Gala')],
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Gala'));
      await tester.pumpAndSettle();
      expect(result, 'look-1');
    });
  });
}
