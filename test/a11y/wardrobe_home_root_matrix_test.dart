import 'dart:io';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_dashboard_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_items_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_looks_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/home/wardrobe_home_today.dart';
import 'package:hoomi_app/features/wardrobe/ui/wardrobe_home_screen.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:share_plus_platform_interface/share_plus_platform_interface.dart';

import '../helpers/screen_matrix.dart';

/// Never hits a real Dio adapter — only exists so
/// `wardrobeUnknownLocationCountProvider` (which watches the repository
/// provider directly, not the items controller) has something safe to call.
/// Copied from test/features/wardrobe/ui/wardrobe_home_screen_test.dart.
class _FakeWardrobeItemsRepository extends WardrobeItemsRepository {
  _FakeWardrobeItemsRepository() : super(Dio());

  @override
  Future<WardrobeUnknownLocationsResponse> fetchUnknownLocations({
    CancelToken? cancelToken,
  }) async => const WardrobeUnknownLocationsResponse();

  @override
  Future<WardrobeRebuildStatsResponse> rebuildStats({
    CancelToken? cancelToken,
  }) async => const WardrobeRebuildStatsResponse(stats: []);
}

/// path_provider has no platform side under `flutter_test` (its default
/// `MethodChannelPathProvider` hangs forever waiting for a native reply
/// that never comes) — fake the platform directly, the way the plugin's
/// own tests do.
class _FakePathProviderPlatform extends PathProviderPlatform {
  @override
  Future<String?> getTemporaryPath() async => Directory.systemTemp.path;
}

/// Same rationale as [_FakePathProviderPlatform] — share_plus's
/// `MethodChannelShare` has no native side under `flutter_test` either.
class _FakeSharePlatform extends SharePlatform {
  @override
  Future<ShareResult> shareXFiles(
    List<XFile> files, {
    String? subject,
    String? text,
    Rect? sharePositionOrigin,
    List<String>? fileNameOverrides,
  }) async => const ShareResult('ok', ShareResultStatus.success);
}

class _FakeWardrobeTransferRepository extends WardrobeTransferRepository {
  _FakeWardrobeTransferRepository() : super(Dio());
}

class _ScreenItemsController extends WardrobeItemsController {
  _ScreenItemsController({required WardrobeItemsState initialState})
    : super(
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

  @override
  Future<void> loadSavedViews() async {}

  @override
  void scheduleQuietReload({Duration delay = Duration.zero}) {}
}

class _ScreenDashboardController extends WardrobeDashboardController {
  _ScreenDashboardController({required WardrobeDashboardState initialState})
    : super(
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

/// Wave 10: the "{m} outfits" count and Outfits segment read the looks list.
class _ScreenLooksController extends WardrobeLooksController {
  _ScreenLooksController()
    : super(
        repository: WardrobePlanningRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = const WardrobeLooksState.initial().copyWith(
      status: WardrobeLooksListStatus.empty,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

const _blazer = WardrobeItem(
  id: 'item-1',
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(
    wardrobeType: 'clothing',
    category: 'outerwear',
  ),
);

const _pinnedView = WardrobeSavedView(
  id: 'view-1',
  userId: 'u',
  groupId: 'g',
  name: 'Weekend picks',
  pinned: true,
);

const _loadedItemsState = WardrobeItemsState(
  status: WardrobeItemsStatus.loaded,
  items: [_blazer],
  typeFilter: null,
  isRefreshing: false,
  pendingDeleteIds: {},
  createStatus: WardrobeMutationStatus.idle,
  searchQuery: '',
  searchStatus: WardrobeSearchStatus.idle,
  searchHits: [],
  isSearchingMore: false,
  savedViews: [_pinnedView],
  savedViewsLoading: false,
  savedViewMutationStatus: WardrobeMutationStatus.idle,
);

const _capabilities = WardrobeCapabilities(
  canRead: true,
  canManageItems: true,
  canManageLifecycle: true,
  canManagePlanning: true,
  canManageSharing: true,
  canManageAI: false,
);

void main() {
  PathProviderPlatform.instance = _FakePathProviderPlatform();
  SharePlatform.instance = _FakeSharePlatform();

  List<Override> buildOverrides() => [
    wardrobeItemsControllerProvider.overrideWith(
      (ref) => _ScreenItemsController(initialState: _loadedItemsState),
    ),
    wardrobeDashboardControllerProvider.overrideWith(
      (ref) => _ScreenDashboardController(
        initialState: const WardrobeDashboardState(
          status: WardrobeDashboardStatus.loaded,
          itemCount: 1,
          todayWornCount: 0,
          isRefreshing: false,
        ),
      ),
    ),
    wardrobeLooksControllerProvider.overrideWith(
      (ref) => _ScreenLooksController(),
    ),
    // Today's outfit card with one piece (Wave 10).
    wardrobeHomeTodayProvider.overrideWith(
      (ref) async => const WardrobeTodayResponse(
        items: [
          WardrobeTodayItem(
            profileId: 'p1',
            itemId: 'item-1',
            name: 'Navy blazer',
          ),
        ],
      ),
    ),
    wardrobeCapabilitiesProvider.overrideWithValue(_capabilities),
    wardrobeItemsRepositoryProvider.overrideWithValue(
      _FakeWardrobeItemsRepository(),
    ),
    wardrobeTransferRepositoryProvider.overrideWithValue(
      _FakeWardrobeTransferRepository(),
    ),
  ];

  testWidgets(
    'WardrobeHomeScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const WardrobeHomeScreen(),
        overrides: buildOverrides(),
      );
    },
  );

  testWidgets(
    'WardrobeHomeScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const WardrobeHomeScreen(),
        overrides: buildOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
