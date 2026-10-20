// Wave 10 Task 10.4 Step 1 — every wardrobe route builds through the router.
//
// Table over the manifest routes with module `wardrobe` (read from the
// generated manifest, `redirect_to` routes skipped). Each route is pumped at
// its path through the real route tree inside a test shell that draws the
// shell bar by the manifest chrome flags (see shell_route_harness.dart):
// no exceptions, a top bar (shell-drawn or the screen's own), and Back
// returns to the branch root it was pushed over. Reads land on an offline
// Dio, so data screens show their error state — which keeps its bar too.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/wardrobe_api_paths.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_public_share_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/sharing/wardrobe_public_share_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../helpers/shell_route_harness.dart';
import '../../helpers/still_background.dart';

final _en = lookupAppLocalizations(const Locale('en'));

/// The item, outfit, trip and wishlist entry every `:id` route opens, as
/// the server sends them (GET by id → JSON).
final _fixtures = <String, Object>{
  WardrobeApiPaths.item('x1'): const WardrobeItem(
    id: 'x1',
    groupId: 'g',
    name: 'Navy blazer',
    attributes: WardrobeItemAttributes(
      wardrobeType: 'clothing',
      category: 'outerwear',
      primaryColor: 'navy',
    ),
  ),
  WardrobeApiPaths.look('x1'): const WardrobeLookDetail(
    look: {'id': 'x1', 'name': 'Casual Friday', 'occasion': 'casual'},
  ),
  WardrobeApiPaths.trip('x1'): WardrobeTripDetailResponse(
    trip: WardrobeTrip(
      id: 'x1',
      groupId: 'g',
      destination: 'Lisbon',
      startDate: DateTime.utc(2030, 11, 2),
      endDate: DateTime.utc(2030, 11, 6),
      createdAt: DateTime.utc(2030),
      updatedAt: DateTime.utc(2030),
    ),
  ),
  WardrobeApiPaths.wishlistItem('x1'): WardrobeWishlistDetailResponse(
    item: WardrobeWishlistItem(
      id: 'x1',
      groupId: 'g',
      product: 'Trench coat',
      createdAt: DateTime.utc(2030),
      updatedAt: DateTime.utc(2030),
    ),
  ),
};

/// Text the loaded `:id` screen shows from [_fixtures].
const _loadedText = {
  'wardrobeItemDetail': 'Navy blazer',
  'wardrobeLookDetail': 'Casual Friday',
  'wardrobeTripDetail': 'Lisbon',
  'wardrobeWishlistDetail': 'Trench coat',
};

/// Pumps the branch root, pushes [spec] over it, checks the bar, taps Back
/// and expects the root again.
Future<void> _pushAndBack(
  WidgetTester tester,
  RouteSpec spec, {
  Map<String, Object> fixtures = const {},
}) async {
  final root = rootPathOf(spec);
  final router = harnessRouter(initialLocation: root);
  await pumpHarness(tester, router, await harnessOverrides(fixtures: fixtures));
  expect(tester.takeException(), isNull);

  if (spec.path == root) {
    expect(topBars, findsWidgets, reason: '${spec.id} has no top bar');
    return;
  }

  final location = concretePath(spec);
  router.push(location);
  await pumpFrames(tester);
  expect(tester.takeException(), isNull, reason: spec.id);
  expect(routerPath(router), location);
  expect(topBars, findsWidgets, reason: '${spec.id} has no top bar');
  final loaded = fixtures.isEmpty ? null : _loadedText[spec.id];
  if (loaded != null) expect(find.text(loaded), findsWidgets);

  final context = tester.element(find.byType(Navigator).last);
  final back = backControl(_en, MaterialLocalizations.of(context));
  expect(back, findsWidgets, reason: '${spec.id} has no Back');
  await tester.tap(back.last, warnIfMissed: false);
  await pumpFrames(tester, 8);
  expect(tester.takeException(), isNull, reason: spec.id);
  expect(
    routerPath(router),
    root,
    reason: 'Back on ${spec.id} did not return to $root',
  );
}

void main() {
  setUp(stillGlassBackground);

  final routes = shellRoutesOf('wardrobe');

  test('wardrobe route table is not empty', () {
    expect(routes.length, greaterThan(20));
  });

  group('every wardrobe route builds, has a bar and goes back', () {
    for (final spec in routes) {
      testWidgets('wardrobe route ${spec.id}', (tester) async {
        await _pushAndBack(tester, spec);
      });
    }
  });

  group('every wardrobe :id route builds loaded, has a bar and goes back', () {
    for (final spec in routes.where((r) => r.path.contains(':'))) {
      testWidgets('wardrobe route ${spec.id} (loaded)', (tester) async {
        await _pushAndBack(tester, spec, fixtures: _fixtures);
      });
    }
  });

  testWidgets(
    'public share /shared/wardrobe/:token renders signed out, no shell chrome',
    (tester) async {
      final router = harnessRouter(
        initialLocation: '/shared/wardrobe/tok-1',
        // The real bypass: /shared is public; everything else needs login.
        redirect: (_, s) =>
            s.uri.path.startsWith('/shared') || s.uri.path == '/login'
            ? null
            : '/login',
        extra: [
          wardrobePublicShareRoute,
          GoRoute(path: '/login', builder: (_, _) => const Text('login')),
        ],
      );
      await pumpHarness(tester, router, [
        ...await harnessOverrides(user: null),
        wardrobePublicShareViewProvider('tok-1').overrideWith(
          (ref) async => const WardrobePublicShareView(
            share: WardrobePublicShare(
              id: 's1',
              recipientLabel: 'Mom',
              policy: WardrobeSharePolicy(),
            ),
            items: [],
          ),
        ),
      ]);

      expect(tester.takeException(), isNull);
      expect(routerPath(router), '/shared/wardrobe/tok-1');
      expect(find.text('login'), findsNothing);
      expect(find.byType(WardrobePublicShareScreen), findsOneWidget);
      // No shell: no shell bar, drawer, search, bell or quick add.
      expect(find.byType(GlassTopBar), findsNothing);
      expect(find.byType(Drawer), findsNothing);
      expect(find.byType(ShellSearchButton), findsNothing);
      expect(find.byType(ShellAddButton), findsNothing);
      expect(find.byIcon(Icons.menu_rounded), findsNothing);
    },
  );
}
