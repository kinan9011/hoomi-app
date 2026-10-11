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
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_item_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_lifecycle_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeWardrobeItemsRepository extends WardrobeItemsRepository {
  _FakeWardrobeItemsRepository() : super(Dio());
}

class _StubItemDetailController extends WardrobeItemDetailController {
  _StubItemDetailController({required WardrobeItemDetailState initialState})
    : super(
        itemId: initialState.itemId,
        repository: _FakeWardrobeItemsRepository(),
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
  }) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = _StubItemDetailController(initialState: state);
    final lifecycleController = _StubLifecycleController(itemId: state.itemId);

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
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: WardrobeItemDetailScreen(itemId: state.itemId),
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
}
