// Widget coverage for the Wardrobe item detail screen's terminal load
// states — plan section 9's verification list calls for "403 fallback" and
// "deleted detail" widget coverage alongside the loaded/owner/member cases
// already covered at the controller level
// (wardrobe_item_detail_controller_test.dart). Per the Phase 0 blockers
// ledger (docs/wardrobe/CONTRACT.md), a soft-deleted item's GET 500s rather
// than 404s, so "deleted detail" here means: a plain load failure must never
// be special-cased as a "deleted" empty state — it renders the same generic
// retryable ErrorView as any other failure.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_item_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_lifecycle_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_resale_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeWardrobeItemsRepository extends WardrobeItemsRepository {
  _FakeWardrobeItemsRepository() : super(Dio());

  int deleteCalls = 0;

  @override
  Future<void> deleteItem(String id, {CancelToken? cancelToken}) async {
    deleteCalls++;
  }
}

/// No listing — keeps the resale section from hitting the network (its
/// loading spinner would otherwise never settle).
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
    required _FakeWardrobeItemsRepository repository,
  }) : super(
         itemId: initialState.itemId,
         repository: repository,
         cancelToken: CancelToken(),
       ) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}
}

/// The item detail screen also watches [wardrobeLifecycleControllerProvider]
/// (Phase 4 care/wash/damage/lending sections) — stub it here the same way
/// as the item detail controller so these widget tests never hit the real
/// Dio/auth provider chain.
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

const _blazerId = 'item-1';
const _blazer = WardrobeItem(
  id: _blazerId,
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(
    wardrobeType: 'clothing',
    category: 'outerwear',
  ),
);

void main() {
  late _FakeWardrobeItemsRepository itemsRepository;

  setUp(() => itemsRepository = _FakeWardrobeItemsRepository());

  Future<void> pumpDetail(
    WidgetTester tester, {
    required WardrobeItemDetailState state,
    WardrobeCapabilities capabilities = const WardrobeCapabilities(
      canRead: true,
      canManageItems: true,
      canManageLifecycle: true,
      canManagePlanning: true,
      canManageSharing: false,
      canManageAI: false,
    ),
    Size size = const Size(800, 2400),
    double textScale = 1,
    Locale locale = const Locale('en'),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = _StubItemDetailController(
      initialState: state,
      repository: itemsRepository,
    );
    final lifecycleController = _StubLifecycleController(itemId: state.itemId);

    final router = GoRouter(
      initialLocation: '/items/${state.itemId}',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => const Scaffold(body: Text('wardrobe home')),
          routes: [
            GoRoute(
              path: 'items/:id',
              builder: (context, routeState) => WardrobeItemDetailScreen(
                itemId: routeState.pathParameters['id']!,
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeItemDetailControllerProvider(
            state.itemId,
          ).overrideWith((ref) => controller),
          wardrobeLifecycleControllerProvider(
            state.itemId,
          ).overrideWith((ref) => lifecycleController),
          wardrobeCapabilitiesProvider.overrideWithValue(capabilities),
          wardrobeResaleRepositoryProvider.overrideWithValue(
            _FakeResaleRepository(),
          ),
        ],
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
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a loaded item shows its sections and owner edit/delete '
      'actions', (tester) async {
    await pumpDetail(
      tester,
      state: WardrobeItemDetailState.initial(
        _blazerId,
      ).copyWith(status: WardrobeItemDetailStatus.loaded, item: _blazer),
    );

    expect(find.text('Navy blazer'), findsOneWidget);
    expect(find.text('Attributes'), findsOneWidget);
    expect(find.text('Purchase'), findsOneWidget);
    expect(find.text('Location'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    expect(find.text('Status & timeline'), findsOneWidget);
    expect(find.text('Wear'), findsOneWidget);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
  });

  testWidgets('member read-only mode hides the edit/delete actions on a '
      'loaded item', (tester) async {
    await pumpDetail(
      tester,
      state: WardrobeItemDetailState.initial(
        _blazerId,
      ).copyWith(status: WardrobeItemDetailStatus.loaded, item: _blazer),
      capabilities: const WardrobeCapabilities(
        canRead: true,
        canManageItems: false,
        canManageLifecycle: false,
        canManagePlanning: false,
        canManageSharing: false,
        canManageAI: false,
      ),
    );

    expect(find.byIcon(Icons.edit_outlined), findsNothing);
    expect(find.byIcon(Icons.delete_outline), findsNothing);
  });

  testWidgets('a forbidden (403) load result shows the forbidden fallback, '
      'never the item content', (tester) async {
    await pumpDetail(
      tester,
      state: WardrobeItemDetailState.initial(_blazerId).copyWith(
        status: WardrobeItemDetailStatus.forbidden,
        error: const ForbiddenException(message: 'forbidden'),
      ),
    );

    expect(find.text("You can't view this item"), findsOneWidget);
    expect(find.text('Go back'), findsOneWidget);
    expect(find.text('Navy blazer'), findsNothing);
    expect(find.byIcon(Icons.delete_outline), findsNothing);
  });

  testWidgets('a not-found load result shows the not-found fallback', (
    tester,
  ) async {
    await pumpDetail(
      tester,
      state: WardrobeItemDetailState.initial(_blazerId).copyWith(
        status: WardrobeItemDetailStatus.notFound,
        error: const NotFoundException(message: 'not found'),
      ),
    );

    expect(find.text('Item not found'), findsOneWidget);
    expect(find.text('Go back'), findsOneWidget);
  });

  testWidgets(
    'a plain load failure (the soft-deleted-item 500 blocker included) '
    'shows the generic retryable error view, never a special "deleted" '
    'message',
    (tester) async {
      await pumpDetail(
        tester,
        state: WardrobeItemDetailState.initial(_blazerId).copyWith(
          status: WardrobeItemDetailStatus.failure,
          error: const ServerException(message: 'server error'),
        ),
      );

      expect(find.text("Couldn't load this item"), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
      expect(find.text('Item not found'), findsNothing);
      expect(find.text("You can't view this item"), findsNothing);
    },
  );

  final richItem = WardrobeItem(
    id: _blazerId,
    groupId: 'g',
    name: 'Navy blazer',
    attributes: const WardrobeItemAttributes(
      wardrobeType: 'clothing',
      category: 'outerwear',
      pattern: 'checked',
      fit: 'other',
      fitOther: 'Boxy',
      usageFrequency: 'weekly',
    ),
    purchase: WardrobeItemPurchase(
      priceMinor: 42000,
      currency: 'EUR',
      discountMinor: 5000,
      paymentMethod: 'credit_card',
      returnStatus: 'partially_refunded',
      refundMinor: 1000,
      purchaseDate: DateTime(2025, 11, 2),
    ),
  );

  WardrobeItemDetailState loadedState(WardrobeItem item) =>
      WardrobeItemDetailState.initial(item.id).copyWith(
        status: WardrobeItemDetailStatus.loaded,
        item: item,
        timeline: WardrobeTimeline(
          currentStatus: 'in_laundry',
          validNextStatuses: const ['owned'],
          events: [
            WardrobeStatusEvent(
              id: 'e1',
              groupId: 'g',
              itemId: item.id,
              wardrobeProfileId: 'p1',
              status: 'in_laundry',
              previousStatus: 'owned',
              source: 'manual',
              reason: 'Coffee stain',
              transitionedAt: DateTime.utc(2026, 2, 1, 10),
            ),
          ],
        ),
        location: const WardrobeLocationCurrent(
          wardrobeProfileId: 'p1',
          pseudoLocation: 'laundry_basket',
        ),
      );

  testWidgets('backend enum values are shown as localized labels (de)', (
    tester,
  ) async {
    await pumpDetail(
      tester,
      state: loadedState(richItem),
      locale: const Locale('de'),
    );

    expect(find.text('Oberbekleidung'), findsOneWidget);
    expect(find.text('Kariert'), findsOneWidget);
    expect(find.text('Sonstiges: Boxy'), findsOneWidget);
    expect(find.text('Wöchentlich'), findsOneWidget);
    // Status chip + timeline entry.
    expect(find.text('In der Wäsche'), findsNWidgets(2));
    expect(find.text('Coffee stain'), findsOneWidget);
    expect(find.byType(WardrobeItemDetailScreen), findsOneWidget);
  });

  testWidgets('the purchase section shows every recorded purchase field', (
    tester,
  ) async {
    await pumpDetail(tester, state: loadedState(richItem));

    expect(find.text('€420.00'), findsOneWidget);
    expect(find.text('Discount'), findsOneWidget);
    expect(find.text('€50.00'), findsOneWidget);
    expect(find.text('Payment method'), findsOneWidget);
    expect(find.text('Credit card'), findsOneWidget);
    expect(find.text('Partially refunded'), findsOneWidget);
    expect(find.text('€10.00'), findsOneWidget);
    expect(find.text('Laundry basket'), findsOneWidget);
  });

  testWidgets('a member sees no log-wear, move or change-status actions', (
    tester,
  ) async {
    await pumpDetail(
      tester,
      state: loadedState(richItem),
      capabilities: const WardrobeCapabilities(
        canRead: true,
        canManageItems: false,
        canManageLifecycle: false,
        canManagePlanning: false,
        canManageSharing: false,
        canManageAI: false,
      ),
    );

    expect(find.text('Log wear'), findsNothing);
    expect(find.text('Move item'), findsNothing);
    expect(find.text('Change status'), findsNothing);
    expect(find.text('Add photo'), findsNothing);
  });

  testWidgets('deleting asks for confirmation, then leaves the screen', (
    tester,
  ) async {
    await pumpDetail(tester, state: loadedState(richItem));

    await tester.tap(find.byTooltip('Delete item'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this item?'), findsOneWidget);
    expect(itemsRepository.deleteCalls, 0);

    await tester.tap(find.widgetWithText(HButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(itemsRepository.deleteCalls, 1);
    expect(tester.takeException(), isNull);
    expect(find.text('wardrobe home'), findsOneWidget);
    expect(find.text('Item deleted'), findsOneWidget);
  });

  for (final locale in const [Locale('en'), Locale('ar')]) {
    testWidgets('renders at 320 px with text scale 2 without overflow '
        '(${locale.languageCode})', (tester) async {
      await pumpDetail(
        tester,
        state: loadedState(richItem),
        size: const Size(320, 6000),
        textScale: 2,
        locale: locale,
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(WardrobeItemDetailScreen), findsOneWidget);
    });
  }
}
