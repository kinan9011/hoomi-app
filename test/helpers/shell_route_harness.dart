// Shared harness for "every <module> route builds" table tests (wave 10).
//
// Pumps a manifest route through the real route tree (`buildShell`'s
// branches: same paths, nesting, redirects and screen factories as the app)
// inside a light test shell that draws the shell's top bar with the real
// chrome rule (`chromeVariantFor` / `isTabRoot` / `shellBack`), the way
// `AdaptiveShell` does on a phone. The real `AdaptiveShell` is not used: it
// keeps the sync engine, websocket and printing listener alive, which the
// full-app tests already cover. Reads that the given overrides don't answer
// hit a Dio that answers 503, so those screens land in their error state —
// which must not throw and must keep a bar. `fixtures` feed chosen GETs.

import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/adaptive_shell.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/shell_factory.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// GETs whose path is a key of [fixtures] answer 200 with that value as
/// JSON (models via `toJson`); every other request gets a 503.
class OfflineAdapter implements HttpClientAdapter {
  OfflineAdapter([this.fixtures = const {}]);

  final Map<String, Object> fixtures;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final hit = options.method == 'GET' ? fixtures[options.uri.path] : null;
    return ResponseBody.fromString(
      hit == null ? '{"detail":"offline"}' : jsonEncode(hit),
      hit == null ? 503 : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

const harnessUser = AuthUser(
  id: 'me',
  name: 'Mara',
  email: 'mara@example.com',
  isSuperuser: true,
  isBlocked: false,
  defaultGroupId: 'g',
  isOwner: true,
  groupRole: 'Owner',
);

class HarnessAuthController extends AuthController {
  HarnessAuthController({required super.read, AuthUser? user})
    : super(tokenStore: AuthTokenStore(const FlutterSecureStorage())) {
    state = user == null
        ? const AuthState(status: AuthStatus.unauthenticated)
        : AuthState(status: AuthStatus.authenticated, user: user);
  }

  @override
  Future<void> checkSession() async {}
}

/// Manifest routes of [module] that render inside the shell (skips
/// `redirect_to` routes and standalone screens registered outside it).
List<RouteSpec> shellRoutesOf(String module) => [
  for (final r in routeManifest)
    if (r.module == module && r.redirectTo == null && isShellRoute(r.path)) r,
];

RouteSpec _rootOf(RouteSpec spec) {
  var root = spec;
  while (root.parent != null) {
    root = routeManifest.firstWhere((r) => r.id == root.parent);
  }
  return root;
}

/// [spec]'s path with every `:param` replaced by [param].
String concretePath(RouteSpec spec, {String param = 'x1'}) =>
    spec.path.replaceAllMapped(RegExp(r':(\w+)'), (_) => param);

/// The shell's phone chrome (`AdaptiveShell`, compact): a drawer, and a
/// [GlassTopBar] only for `show_drawer` / `show_back_button` routes.
Widget _testShell(BuildContext context, StatefulNavigationShell shell) {
  final path = GoRouterState.of(context).uri.path;
  final atRoot = isTabRoot(path);
  final PreferredSizeWidget? bar = switch (chromeVariantFor(path)) {
    ChromeVariant.moduleBar => const GlassTopBar(),
    ChromeVariant.backButton when atRoot => const GlassTopBar(),
    ChromeVariant.backButton => GlassTopBar(
      leading: TopBarLeading.back,
      onLeading: () => shellBack(context, shell),
    ),
    ChromeVariant.none => null,
  };
  return Scaffold(
    appBar: bar,
    drawer: const Drawer(child: Text('module drawer')),
    body: shell,
  );
}

/// Real route tree + test shell, plus [extra] top-level routes.
GoRouter harnessRouter({
  required String initialLocation,
  List<RouteBase> extra = const [],
  GoRouterRedirect? redirect,
}) {
  final real = buildShell(() => false, routeManifest);
  return GoRouter(
    initialLocation: initialLocation,
    redirect: redirect,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, _, shell) => _testShell(context, shell),
        branches: real.branches,
      ),
      ...extra,
    ],
  );
}

/// Overrides every route test needs: offline Dio (answering [fixtures]),
/// prefs, base URL, an owner/superuser (all permissions) and an active
/// collection.
Future<List<Override>> harnessOverrides({
  AuthUser? user = harnessUser,
  Map<String, Object> fixtures = const {},
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final dio = Dio()..httpClientAdapter = OfflineAdapter(fixtures);
  return [
    dioProvider.overrideWithValue(dio),
    sharedPreferencesProvider.overrideWithValue(prefs),
    currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(read: ref.read, user: user),
    ),
    activeGroupNotifierProvider.overrideWith(
      (_) =>
          ActiveGroupNotifier()
            ..state = const GroupInfo(id: 'g', name: 'Home', currency: 'EUR'),
    ),
  ];
}

/// Pumps [router] in a phone-sized app with [overrides].
Future<void> pumpHarness(
  WidgetTester tester,
  GoRouter router,
  List<Override> overrides,
) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await pumpFrames(tester);
}

/// A few frames, not pumpAndSettle: loaders and charts may animate forever.
Future<void> pumpFrames(WidgetTester tester, [int n = 6]) async {
  for (var i = 0; i < n; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Any top bar: the shell's or the screen's own (AppBar, GlassTopBar, form
/// and detail bars are all [PreferredSizeWidget]s; tab strips are not bars).
final Finder topBars = find.byWidgetPredicate(
  (w) =>
      (w is PreferredSizeWidget && w is! TabBar && w is! PreferredSize) ||
      w is SliverAppBar,
  description: 'top bar',
);

/// The back / close control of the visible bar.
Finder backControl(AppLocalizations l10n, MaterialLocalizations m) {
  final labels = {
    l10n.commonBack,
    l10n.commonClose,
    l10n.commonCancel,
    m.backButtonTooltip,
    m.closeButtonTooltip,
  };
  return find.byWidgetPredicate(
    (w) =>
        w is BackButton ||
        w is CloseButton ||
        (w is Tooltip && labels.contains(w.message)),
    description: 'back control',
  );
}

/// Path of the top-most page (pushed pages included).
String routerPath(GoRouter router) => router.state.uri.path;

/// Branch root path for [spec].
String rootPathOf(RouteSpec spec) => _rootOf(spec).path;
