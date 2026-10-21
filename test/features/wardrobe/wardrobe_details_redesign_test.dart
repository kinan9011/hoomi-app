// Wave 10 slice S4: the redesigned clothing detail (`ClothDetail`) and
// outfit detail (`OutfitDetail`). Keep-list expectations (one per action
// the screens had before the redesign, DESIGN_HANDOFF.md:1798-1836) come
// first, then the design's new actions, the D8 omissions and a 320 px / 2x
// text pass.

import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_item_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_lifecycle_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_picker_providers.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_resale_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/home/wardrobe_home_today.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_detail_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_look_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
// ignore: depend_on_referenced_packages
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:mocktail/mocktail.dart';

// ─── Fakes ───────────────────────────────────────────────────────────────────

class _FakeItemsRepository extends WardrobeItemsRepository {
  _FakeItemsRepository() : super(Dio());

  final wears = <String>[];
  final moves = <WardrobeMoveRequest>[];
  final statusChanges = <String>[];

  @override
  Future<WardrobeLogWearResult> logWear(
    String itemId,
    WardrobeWearRequest request, {
    CancelToken? cancelToken,
  }) async {
    wears.add(itemId);
    return const WardrobeLogWearResult(idempotent: false);
  }

  @override
  Future<WardrobeTodayCountResponse> fetchTodayCount(
    String itemId, {
    CancelToken? cancelToken,
  }) async => WardrobeTodayCountResponse(count: wears.length);

  @override
  Future<WardrobeCostPerWearDashboard> fetchCostPerWearDashboard({
    String? sort,
    String? order,
    CancelToken? cancelToken,
  }) async => WardrobeCostPerWearDashboard(
    headline: const WardrobeCostPerWearHeadline(),
    coverage: const WardrobeCoverage(),
    rows: [_row(timesWorn: 4 + wears.length)],
  );

  @override
  Future<WardrobeLocationCurrent> moveItem(
    String id,
    WardrobeMoveRequest request, {
    CancelToken? cancelToken,
  }) async {
    moves.add(request);
    return WardrobeLocationCurrent(
      wardrobeProfileId: 'p1',
      pseudoLocation: request.pseudoLocation,
    );
  }

  @override
  Future<WardrobeStatusChangeResponse> changeStatus(
    String itemId,
    WardrobeStatusChangeRequest request, {
    CancelToken? cancelToken,
  }) async {
    statusChanges.add(request.newStatus);
    return WardrobeStatusChangeResponse(
      event: WardrobeStatusEvent(
        id: 'e2',
        groupId: 'g',
        itemId: itemId,
        wardrobeProfileId: 'p1',
        status: request.newStatus,
        previousStatus: 'owned',
        source: 'manual',
        transitionedAt: DateTime.utc(2026, 3, 1),
      ),
      timeline: WardrobeTimeline(currentStatus: request.newStatus),
    );
  }
}

class _FakeResaleRepository extends WardrobeResaleRepository {
  _FakeResaleRepository() : super(Dio());

  @override
  Future<WardrobeResaleGetListingResponse> fetchListing(
    String itemId, {
    CancelToken? cancelToken,
  }) async => const WardrobeResaleGetListingResponse();
}

class _StubItemDetailController extends WardrobeItemDetailController {
  _StubItemDetailController({
    required WardrobeItemDetailState initialState,
    required super.repository,
  }) : super(itemId: initialState.itemId, cancelToken: CancelToken()) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}
}

/// Counts uploads and holds each one open until [gate] completes.
class _GatedUploadController extends _StubItemDetailController {
  _GatedUploadController({
    required super.initialState,
    required super.repository,
    required this.gate,
  });

  final Completer<bool> gate;
  int uploads = 0;

  @override
  Future<bool> uploadPhoto(FormData formData) {
    uploads++;
    return gate.future;
  }
}

/// Hands back one in-memory image without opening a native picker.
class _FakeImagePicker extends ImagePickerPlatform {
  @override
  Future<XFile?> getImageFromSource({
    required ImageSource source,
    ImagePickerOptions options = const ImagePickerOptions(),
  }) async => XFile.fromData(Uint8List.fromList([1, 2, 3]), name: 'a.jpg');
}

class _StubLifecycleController extends WardrobeLifecycleController {
  _StubLifecycleController({required super.itemId})
    : super(
        lifecycleRepository: WardrobeLifecycleRepository(Dio()),
        planningRepository: WardrobePlanningRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = state.copyWith(isLoading: false);
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _MockPlanning extends Mock implements WardrobePlanningRepository {}

// ─── Fixtures ────────────────────────────────────────────────────────────────

const _owner = WardrobeCapabilities(
  canRead: true,
  canManageItems: true,
  canManageLifecycle: true,
  canManagePlanning: true,
  canManageSharing: true,
  canManageAI: true,
);

const _member = WardrobeCapabilities(
  canRead: true,
  canManageItems: false,
  canManageLifecycle: false,
  canManagePlanning: false,
  canManageSharing: false,
  canManageAI: false,
);

const _itemId = 'item-1';

WardrobeCostPerWearRow _row({int timesWorn = 4}) => WardrobeCostPerWearRow(
  profileId: 'p1',
  itemId: _itemId,
  name: 'Navy blazer',
  priceMinor: 8000,
  currency: 'EUR',
  timesWorn: timesWorn,
  lastWorn: DateTime(2026, 10, 12, 12),
  costPerWearMinor: 2000,
);

final _blazer = WardrobeItem(
  id: _itemId,
  groupId: 'g',
  name: 'Navy blazer',
  brand: 'Hugo',
  attributes: const WardrobeItemAttributes(
    wardrobeType: 'clothing',
    category: 'outerwear',
    primaryColor: 'navy',
    sizeLabel: 'M',
  ),
  purchase: WardrobeItemPurchase(
    priceMinor: 8000,
    currency: 'EUR',
    returnStatus: 'none',
    purchaseDate: DateTime(2024, 9, 3),
  ),
);

WardrobeItemDetailState _loaded({
  String status = 'owned',
  List<String> next = const ['in_use', 'donated'],
  String? pseudoLocation,
}) => WardrobeItemDetailState.initial(_itemId).copyWith(
  status: WardrobeItemDetailStatus.loaded,
  item: _blazer,
  timeline: WardrobeTimeline(currentStatus: status, validNextStatuses: next),
  location: WardrobeLocationCurrent(
    wardrobeProfileId: 'p1',
    pseudoLocation: pseudoLocation,
    placed: pseudoLocation != null,
  ),
  todayWornCount: 0,
  costPerWearRow: _row(),
);

Future<AppLocalizations> _l10n(Locale locale) =>
    AppLocalizations.delegate.load(locale);

Widget _app({
  required GoRouter router,
  required List<Override> overrides,
  Locale locale = const Locale('en'),
  double textScale = 1,
}) => ProviderScope(
  overrides: overrides,
  child: MaterialApp.router(
    routerConfig: router,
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
  ),
);

void _setSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

GoRouter _router(
  String initial, {
  Widget Function(String id)? item,
  Widget Function(String id)? look,
}) {
  final router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(
        path: '/wardrobe',
        builder: (_, _) => const Scaffold(body: Text('wardrobe home')),
        routes: [
          GoRoute(
            path: 'items/:id',
            builder: (_, s) =>
                item?.call(s.pathParameters['id']!) ??
                Scaffold(body: Text('item ${s.pathParameters['id']}')),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (_, _) => const Scaffold(body: Text('item form')),
              ),
            ],
          ),
          GoRoute(
            path: 'looks',
            builder: (_, _) => const Scaffold(body: Text('looks list')),
            routes: [
              GoRoute(
                path: ':id',
                builder: (_, s) => look!(s.pathParameters['id']!),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (_, _) => const Scaffold(body: Text('look form')),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: 'trips',
            builder: (_, _) => const Scaffold(body: Text('trips list')),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  return router;
}

void main() {
  setUpAll(() {
    registerFallbackValue(
      WardrobePlanCreateRequest(lookId: 'x', plannedOn: DateTime(2026)),
    );
  });

  // ─── Clothing detail ──────────────────────────────────────────────────────

  group('Clothing detail', () {
    late _FakeItemsRepository repository;

    setUp(() => repository = _FakeItemsRepository());

    Future<void> pumpItem(
      WidgetTester tester, {
      WardrobeItemDetailState? state,
      WardrobeCapabilities capabilities = _owner,
      Size size = const Size(800, 5000),
      Locale locale = const Locale('en'),
      double textScale = 1,
      _StubItemDetailController? stub,
      List<Override> extra = const [],
    }) async {
      _setSize(tester, size);
      final initial = state ?? _loaded();
      final controller =
          stub ??
          _StubItemDetailController(
            initialState: initial,
            repository: repository,
          );
      final lifecycle = _StubLifecycleController(itemId: _itemId);
      await tester.pumpWidget(
        _app(
          router: _router(
            '/wardrobe/items/$_itemId',
            item: (id) => WardrobeItemDetailScreen(itemId: id),
          ),
          locale: locale,
          textScale: textScale,
          overrides: [
            wardrobeItemDetailControllerProvider(
              _itemId,
            ).overrideWith((ref) => controller),
            wardrobeLifecycleControllerProvider(
              _itemId,
            ).overrideWith((ref) => lifecycle),
            wardrobeCapabilitiesProvider.overrideWithValue(capabilities),
            wardrobeResaleRepositoryProvider.overrideWithValue(
              _FakeResaleRepository(),
            ),
            ...extra,
          ],
        ),
      );
      await tester.pumpAndSettle();
    }

    // Keep-list (Step 0): every action the old screen offered is still there.
    testWidgets('keep-list: Edit opens the item form', (tester) async {
      await pumpItem(tester);
      await tester.tap(find.byTooltip('Edit item'));
      await tester.pumpAndSettle();
      expect(find.text('item form'), findsOneWidget);
    });

    testWidgets('keep-list: Delete asks for confirmation', (tester) async {
      await pumpItem(tester);
      await tester.tap(find.byTooltip('Delete item'));
      await tester.pumpAndSettle();
      expect(find.text('Delete this item?'), findsOneWidget);
    });

    testWidgets('keep-list: every section and its owner actions stay', (
      tester,
    ) async {
      await pumpItem(tester);
      final l10n = await _l10n(const Locale('en'));
      for (final title in [
        l10n.wardrobeDetailAttributesSection,
        l10n.wardrobeDetailPurchaseSection,
        l10n.wardrobeDetailPhotosSection,
        l10n.wardrobeDetailLocationSection,
        l10n.wardrobeDetailTimelineSection,
        l10n.wardrobeDetailWearSection,
        l10n.wardrobeDetailCareSection,
        l10n.wardrobeDetailLendingSection,
        l10n.wardrobeResaleHeading,
        l10n.wardrobeDedupHeading,
      ]) {
        expect(find.text(title), findsOneWidget, reason: title);
      }
      // Add photo: section button + hero pill.
      expect(find.text(l10n.wardrobeDetailPhotosAddAction), findsNWidgets(2));
      // Not placed yet: "Place item" (placed items get "Move item").
      expect(find.text(l10n.wardrobeDetailLocationPlaceAction), findsOneWidget);
      expect(find.text(l10n.wardrobeDetailChangeStatusAction), findsOneWidget);
      expect(find.text(l10n.wardrobeDetailLogWearAction), findsOneWidget);
      expect(find.text(l10n.wardrobeCareSetUpAction), findsOneWidget);
      expect(find.text(l10n.wardrobeWashLogAction), findsOneWidget);
      expect(find.text(l10n.wardrobeDamageLogAction), findsOneWidget);
      // Lend out: hero quick action + lending section.
      expect(find.text(l10n.wardrobeLendOutAction), findsNWidgets(2));
      expect(find.text(l10n.wardrobeResaleCreateAction), findsOneWidget);
      expect(find.text(l10n.wardrobeDedupCheckAction), findsOneWidget);
    });

    testWidgets('keep-list: Change status opens the status dialog', (
      tester,
    ) async {
      await pumpItem(tester);
      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.text(l10n.wardrobeDetailChangeStatusAction));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
    });

    testWidgets('hero: photo swatch, brand · size, category and clean pills', (
      tester,
    ) async {
      await pumpItem(tester);
      final l10n = await _l10n(const Locale('en'));
      expect(find.text('Navy blazer'), findsOneWidget);
      expect(find.text('Hugo · Size M'), findsOneWidget);
      expect(find.text(l10n.wardrobeDetailCategoryOuterwear), findsOneWidget);
      expect(find.text(l10n.wardrobeDetailCleanState), findsOneWidget);
    });

    testWidgets('an item in the laundry basket shows "Needs washing" and no '
        'Wash action', (tester) async {
      await pumpItem(
        tester,
        state: _loaded(status: 'in_laundry', pseudoLocation: 'laundry_basket'),
      );
      final l10n = await _l10n(const Locale('en'));
      expect(find.text(l10n.wardrobeDetailNeedsWashState), findsOneWidget);
      expect(find.text(l10n.wardrobeDetailCleanState), findsNothing);
      expect(find.text(l10n.wardrobeDetailWashAction), findsNothing);
    });

    testWidgets("I'm wearing this today logs wear", (tester) async {
      await pumpItem(tester);
      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.text(l10n.wardrobeDetailWearingToday));
      await tester.pumpAndSettle();
      expect(repository.wears, [_itemId]);
      expect(find.text(l10n.wardrobeDetailWearLogSuccess), findsOneWidget);
      // The facts pick up the refreshed cost-per-wear row.
      expect(find.text(l10n.wardrobeDetailFactWornTimes(5)), findsOneWidget);
    });

    // S11: a deep-linked detail must not leave the home Today card stale.
    testWidgets("I'm wearing this today also refreshes the home Today card", (
      tester,
    ) async {
      var fetches = 0;
      await pumpItem(
        tester,
        extra: [
          wardrobeHomeTodayProvider.overrideWith((ref) async {
            fetches++;
            return const WardrobeTodayResponse();
          }),
        ],
      );
      final container = ProviderScope.containerOf(
        tester.element(find.byType(WardrobeItemDetailScreen)),
      );
      final sub = container.listen(wardrobeHomeTodayProvider, (_, _) {});
      addTearDown(sub.close);
      await tester.pump();
      expect(fetches, 1);

      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.text(l10n.wardrobeDetailWearingToday));
      await tester.pumpAndSettle();
      expect(repository.wears, [_itemId]);
      expect(fetches, 2);
    });

    // S11 (S4 minor 6): one upload at a time from the hero pill.
    testWidgets('hero Add photo is disabled while its upload runs', (
      tester,
    ) async {
      final previous = ImagePickerPlatform.instance;
      ImagePickerPlatform.instance = _FakeImagePicker();
      addTearDown(() => ImagePickerPlatform.instance = previous);
      final gate = Completer<bool>();
      final stub = _GatedUploadController(
        initialState: _loaded(),
        repository: repository,
        gate: gate,
      );
      await pumpItem(tester, stub: stub);
      final l10n = await _l10n(const Locale('en'));
      final pill = find.descendant(
        of: find.byType(HeroBox),
        matching: find.text(l10n.wardrobeDetailPhotosAddAction),
      );
      final gallery = find.text(l10n.wardrobeDetailPhotoSourceGallery);

      await tester.tap(pill);
      await tester.pumpAndSettle();
      await tester.tap(gallery);
      await tester.pumpAndSettle();
      expect(stub.uploads, 1);

      // Busy: a second tap opens nothing.
      await tester.tap(pill, warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(gallery, findsNothing);

      gate.complete(true);
      await tester.pumpAndSettle();
      await tester.tap(pill);
      await tester.pumpAndSettle();
      expect(gallery, findsOneWidget);
      expect(stub.uploads, 1);
    });

    // S11 (S4 minor 2): no Wash for an item that isn't in normal use.
    testWidgets('Wash is hidden for a lent item', (tester) async {
      await pumpItem(tester, state: _loaded(status: 'lent'));
      final l10n = await _l10n(const Locale('en'));
      expect(find.text(l10n.wardrobeDetailWashAction), findsNothing);
      expect(find.text(l10n.wardrobeDetailCleanState), findsNothing);
    });

    testWidgets('Wash moves the item to the laundry basket', (tester) async {
      await pumpItem(tester);
      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.text(l10n.wardrobeDetailWashAction));
      await tester.pumpAndSettle();
      expect(repository.moves.single.pseudoLocation, 'laundry_basket');
      expect(find.text(l10n.wardrobeDetailMovedToLaundry), findsOneWidget);
    });

    testWidgets('Give away confirms, then changes the status to donated', (
      tester,
    ) async {
      await pumpItem(tester);
      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.text(l10n.wardrobeDetailGiveAwayAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeDetailGiveAwayTitle), findsWidgets);
      expect(repository.statusChanges, isEmpty);

      await tester.tap(find.text(l10n.wardrobeDetailGiveAwayAction).last);
      await tester.pumpAndSettle();
      expect(repository.statusChanges, ['donated']);
      expect(find.text(l10n.wardrobeDetailGaveAway), findsOneWidget);
    });

    testWidgets('Give away is offered only when donated is a valid next '
        'status', (tester) async {
      await pumpItem(tester, state: _loaded(next: const ['in_use']));
      final l10n = await _l10n(const Locale('en'));
      expect(find.text(l10n.wardrobeDetailGiveAwayAction), findsNothing);
    });

    testWidgets('Lend out (hero) opens the lend-out dialog', (tester) async {
      await pumpItem(tester);
      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.text(l10n.wardrobeLendOutAction).first);
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeLendingDueBackLabel), findsOneWidget);
    });

    testWidgets('Details facts: worn, last worn, bought, cost per wear', (
      tester,
    ) async {
      await pumpItem(tester);
      final l10n = await _l10n(const Locale('en'));
      expect(find.text(l10n.wardrobeDetailFactWornTimes(4)), findsOneWidget);
      expect(
        find.text(DateFormat.yMMMd('en').format(DateTime(2026, 10, 12))),
        findsOneWidget,
      );
      expect(find.text('Sep 2024'), findsOneWidget);
      expect(find.text('€20.00'), findsOneWidget);
    });

    testWidgets('omitted (D8): Outfit action and "In these outfits"', (
      tester,
    ) async {
      await pumpItem(tester);
      expect(find.text('Outfit'), findsNothing);
      expect(find.text('In these outfits'), findsNothing);
    });

    testWidgets('a member sees no wear, quick actions or add photo', (
      tester,
    ) async {
      await pumpItem(tester, capabilities: _member);
      final l10n = await _l10n(const Locale('en'));
      expect(find.text(l10n.wardrobeDetailWearingToday), findsNothing);
      expect(find.text(l10n.wardrobeDetailWashAction), findsNothing);
      expect(find.text(l10n.wardrobeDetailGiveAwayAction), findsNothing);
      expect(find.text(l10n.wardrobeLendOutAction), findsNothing);
      expect(find.text(l10n.wardrobeDetailPhotosAddAction), findsNothing);
      expect(find.byTooltip('Edit item'), findsNothing);
    });

    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets('320 px, 2x text, ${locale.languageCode}: no overflow', (
        tester,
      ) async {
        await pumpItem(
          tester,
          size: const Size(320, 9000),
          textScale: 2,
          locale: locale,
        );
        expect(tester.takeException(), isNull);
      });
    }
  });

  // ─── Outfit detail ────────────────────────────────────────────────────────

  group('Outfit detail', () {
    late _MockPlanning planning;
    late _FakeItemsRepository repository;
    late List<Map<String, dynamic>> plans;

    final tomorrow = () {
      final now = DateTime.now();
      return DateTime(now.year, now.month, now.day + 1);
    }();
    String dayKey(DateTime d) => DateFormat('yyyy-MM-dd').format(d);

    setUp(() {
      planning = _MockPlanning();
      repository = _FakeItemsRepository();
      plans = [];
      when(
        () => planning.fetchLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeLookDetail.fromJson({
          'look': {'id': 'look-1', 'name': 'Office', 'occasion': 'work'},
          'items': [
            {
              'item_id': 'item-1',
              'role': 'outerwear',
              'slot': '',
              'position': 0,
              'required': true,
            },
            {
              'item_id': 'item-2',
              'role': 'shoes',
              'slot': '',
              'position': 1,
              'required': true,
            },
          ],
        }),
      );
      when(
        () => planning.fetchMonth(
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => WardrobeCalendarMonthResponse.fromJson({
          'month': invocation.namedArguments[#month],
          'coverage': const <String, dynamic>{},
          'days': [
            for (final plan in plans)
              {
                'date': plan['date'],
                'plans': [plan['plan']],
                'actuals': const <Object>[],
                'plan_states': const <Object>[],
              },
          ],
        }),
      );
      when(
        () =>
            planning.createPlan(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((invocation) async {
        final request =
            invocation.positionalArguments.first as WardrobePlanCreateRequest;
        final plan = {
          'id': 'plan-1',
          'look_id': request.lookId,
          'look_name': 'Office',
          'note': '',
          'created_at': '2026-01-01T00:00:00Z',
        };
        plans.add({'date': dayKey(request.plannedOn), 'plan': plan});
        return WardrobePlanEntry.fromJson(plan);
      });
    });

    Future<void> pumpLook(
      WidgetTester tester, {
      WardrobeCapabilities capabilities = _owner,
      Size size = const Size(800, 2400),
      Locale locale = const Locale('en'),
      double textScale = 1,
      List<Override> extra = const [],
    }) async {
      _setSize(tester, size);
      await tester.pumpWidget(
        _app(
          router: _router(
            '/wardrobe/looks/look-1',
            look: (id) => WardrobeLookDetailScreen(lookId: id),
          ),
          locale: locale,
          textScale: textScale,
          overrides: [
            wardrobePlanningRepositoryProvider.overrideWithValue(planning),
            wardrobeItemsRepositoryProvider.overrideWithValue(repository),
            wardrobeCapabilitiesProvider.overrideWithValue(capabilities),
            wardrobePickableItemsProvider.overrideWith(
              (ref) async => [
                _blazer,
                const WardrobeItem(
                  id: 'item-2',
                  groupId: 'g',
                  name: 'White sneakers',
                  attributes: WardrobeItemAttributes(
                    wardrobeType: 'shoes',
                    primaryColor: 'white',
                  ),
                ),
              ],
            ),
            ...extra,
          ],
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('keep-list: Edit opens the look form', (tester) async {
      await pumpLook(tester);
      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.byTooltip(l10n.wardrobeLookEditTitle));
      await tester.pumpAndSettle();
      expect(find.text('look form'), findsOneWidget);
    });

    testWidgets('keep-list: overflow offers Duplicate and Delete', (
      tester,
    ) async {
      await pumpLook(tester);
      final l10n = await _l10n(const Locale('en'));
      await tester.tap(
        find.byTooltip(l10n.wardrobePlanningActionsFor('Office')),
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeLookCloneAction), findsOneWidget);
      expect(find.text(l10n.wardrobeLookDeleteAction), findsOneWidget);
    });

    testWidgets('keep-list: Add item, and Swap / Remove per piece', (
      tester,
    ) async {
      await pumpLook(tester);
      final l10n = await _l10n(const Locale('en'));
      expect(find.text(l10n.wardrobeLookItemAddAction), findsOneWidget);
      await tester.tap(
        find.byTooltip(l10n.wardrobePlanningActionsFor('White sneakers')),
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeLookItemSwapAction), findsOneWidget);
      expect(find.text(l10n.wardrobeLookItemRemoveAction), findsOneWidget);
    });

    testWidgets('keep-list: tapping a piece opens the item', (tester) async {
      await pumpLook(tester);
      await tester.tap(find.bySemanticsLabel('White sneakers'));
      await tester.pumpAndSettle();
      expect(find.text('item item-2'), findsOneWidget);
    });

    testWidgets('hero: piece tiles, name and occasion pill', (tester) async {
      await pumpLook(tester);
      final l10n = await _l10n(const Locale('en'));
      expect(find.text('Office'), findsOneWidget);
      expect(find.text('Navy blazer'), findsOneWidget);
      expect(find.text('White sneakers'), findsOneWidget);
      expect(find.text(l10n.wardrobeLookOccasionWork), findsOneWidget);
    });

    testWidgets('Wear this today logs outfit wear', (tester) async {
      await pumpLook(tester);
      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.text(l10n.wardrobeLookDetailWearToday));
      await tester.pumpAndSettle();
      expect(repository.wears, ['item-1', 'item-2']);
      expect(find.text(l10n.wardrobeDetailWearLogSuccess), findsOneWidget);
    });

    // FINAL review Important 2: a deep-linked look detail must not leave the
    // Wardrobe home's Today card stale (it would offer "Wear this" again).
    testWidgets('Wear this today reloads the home Today card', (tester) async {
      var fetches = 0;
      await pumpLook(
        tester,
        extra: [
          wardrobeHomeTodayProvider.overrideWith((ref) async {
            fetches++;
            return const WardrobeTodayResponse();
          }),
        ],
      );
      final container = ProviderScope.containerOf(
        tester.element(find.byType(WardrobeLookDetailScreen)),
      );
      final sub = container.listen(wardrobeHomeTodayProvider, (_, _) {});
      addTearDown(sub.close);
      await tester.pump();
      expect(fetches, 1);

      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.text(l10n.wardrobeLookDetailWearToday));
      await tester.pumpAndSettle();
      expect(repository.wears, ['item-1', 'item-2']);
      expect(fetches, 2);
    });

    testWidgets('plan chip schedules outfit', (tester) async {
      await pumpLook(tester);
      final l10n = await _l10n(const Locale('en'));
      final label = DateFormat('EEE d', 'en').format(tomorrow);
      final chip = find.widgetWithText(HChip, label);
      expect(tester.widget<HChip>(chip).selected, isFalse);

      await tester.tap(chip);
      await tester.pumpAndSettle();

      final request =
          verify(
                () => planning.createPlan(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobePlanCreateRequest;
      expect(request.lookId, 'look-1');
      expect(DateUtils.isSameDay(request.plannedOn, tomorrow), isTrue);
      expect(
        find.text(l10n.wardrobeLookDetailPlannedFor(label)),
        findsOneWidget,
      );
      expect(tester.widget<HChip>(chip).selected, isTrue);
    });

    // S11 (S4 minor 1): planned days are unknown until the month loads.
    testWidgets('plan chips stay disabled after the calendar failed to load', (
      tester,
    ) async {
      when(
        () => planning.fetchMonth(
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('offline'));
      await pumpLook(tester);
      final label = DateFormat('EEE d', 'en').format(tomorrow);
      final chip = find.widgetWithText(HChip, label);
      expect(tester.widget<HChip>(chip).onTap, isNull);

      await tester.tap(chip, warnIfMissed: false);
      await tester.pumpAndSettle();
      verifyNever(
        () =>
            planning.createPlan(any(), cancelToken: any(named: 'cancelToken')),
      );
    });

    testWidgets('Pack for a trip opens trips', (tester) async {
      await pumpLook(tester);
      final l10n = await _l10n(const Locale('en'));
      await tester.tap(find.text(l10n.wardrobeLookDetailPackForTrip));
      await tester.pumpAndSettle();
      expect(find.text('trips list'), findsOneWidget);
    });

    testWidgets('omitted (D8): no "Worn" history section', (tester) async {
      await pumpLook(tester);
      expect(find.text('Worn'), findsNothing);
    });

    testWidgets('a member can look but not wear, plan or edit', (tester) async {
      await pumpLook(tester, capabilities: _member);
      final l10n = await _l10n(const Locale('en'));
      expect(find.text(l10n.wardrobeLookDetailWearToday), findsNothing);
      expect(find.text(l10n.wardrobeLookItemAddAction), findsNothing);
      expect(find.byTooltip(l10n.wardrobeLookEditTitle), findsNothing);
      final label = DateFormat('EEE d', 'en').format(tomorrow);
      expect(
        tester.widget<HChip>(find.widgetWithText(HChip, label)).onTap,
        isNull,
      );
    });

    testWidgets('320 px, 2x text, de: no overflow', (tester) async {
      await pumpLook(
        tester,
        size: const Size(320, 3000),
        textScale: 2,
        locale: const Locale('de'),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
