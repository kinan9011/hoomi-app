import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// The project's tap-target floor (>= 44 px): the design's glass bar buttons
/// (shell `HIconButton`) are 44, so Android's 48 guideline is stricter than
/// the rule. Use with `meetsGuideline`.
const kHoomiTapTargetGuideline = MinimumTapTargetGuideline(
  size: Size(44, 44),
  link: 'https://developer.apple.com/design/human-interface-guidelines/',
);

/// Never called: the notifications feed only loads when signed in.
class _NoNetworkNotificationsRepository extends Fake
    implements NotificationsRepository {}

/// Never called while `Env.paymentsEnabled` is false (the tier is free).
class _NoNetworkPaymentRepository extends Fake implements PaymentRepository {}

/// Keeps the >= 900 px top bar (notification bell, Quick add's usable
/// modules → subscription tier) from building a real Dio client. Prepended,
/// so a test's own override of the same provider wins; each uses the same
/// override kind as the existing tests (riverpod rejects a kind change when
/// the matrix re-pumps).
List<Override> get _hermeticShellOverrides => [
  notificationsRepositoryProvider.overrideWithValue(
    _NoNetworkNotificationsRepository(),
  ),
  subscriptionStatusNotifierProvider.overrideWith(
    (ref) => SubscriptionStatusNotifier(_NoNetworkPaymentRepository())..load(),
  ),
];

/// Widths exercised by the module-root responsive matrix (plan §Wave 8 Step 2).
const List<double> kMatrixWidths = [320, 390, 600, 768, 1024];

/// One locale/text-scale combo to pump a screen at.
class MatrixLocale {
  const MatrixLocale(this.locale, this.textScale);
  final Locale locale;
  final double textScale;

  @override
  String toString() => '${locale.languageCode}@${textScale}x';
}

const kMatrixLocaleEn = MatrixLocale(Locale('en'), 1.0);
const kMatrixLocaleArScaled = MatrixLocale(Locale('ar'), 2.0);

/// EN@1x and AR@2x (RTL + 200% text) — the two locale points the plan asks
/// every module root to survive.
const List<MatrixLocale> kMatrixLocales = [
  kMatrixLocaleEn,
  kMatrixLocaleArScaled,
];

/// Pumps `screenBuilder()` once, at [width]x[height], [locale] and
/// [textScale], wrapped the same way `pumpDashboard` does in
/// test/features/dashboard/dashboard_screen_test.dart: a real [GoRouter]
/// (so `context.push`/`GoRouterState.of` work) behind [ProviderScope]
/// [overrides], themed with [HoomiColors] and the real localization
/// delegates.
///
/// Returns the [GoRouter] in case a test wants to assert on navigation.
Future<GoRouter> pumpScreenAt(
  WidgetTester tester, {
  required Widget Function() screenBuilder,
  required List<Override> overrides,
  double width = 390,
  double height = 844,
  bool settle = true,
  MatrixLocale locale = kMatrixLocaleEn,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final router = GoRouter(
    initialLocation: '/root',
    routes: [
      GoRoute(path: '/root', builder: (context, state) => screenBuilder()),
      // Catch-all so an in-test `context.push`/`go` to some other route
      // doesn't crash the matrix — module roots aren't being navigation-
      // tested here, just rendered.
      GoRoute(
        path: '/:rest(.*)',
        builder: (context, state) => const SizedBox.shrink(),
      ),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [..._hermeticShellOverrides, ...overrides],
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        locale: locale.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => Directionality(
          textDirection: locale.locale.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(locale.textScale)),
            child: child!,
          ),
        ),
        routerConfig: router,
      ),
    ),
  );
  // settle: false for screens with spinners that never resolve under fake
  // async (e.g. widgets fetching over Dio).
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }
  return router;
}

/// Pumps `screenBuilder()` at every width in [widths] crossed with every
/// entry in [locales] (default: [kMatrixWidths] x en@1x/ar@2x), asserting
/// no exception was thrown at each point — the overflow/RTL/text-scale
/// smoke test the plan calls for.
Future<void> pumpScreenMatrix(
  WidgetTester tester, {
  required Widget Function() screenBuilder,
  required List<Override> overrides,
  List<double> widths = kMatrixWidths,
  List<MatrixLocale> locales = kMatrixLocales,
  double height = 844,
  bool settle = true,
}) async {
  for (final width in widths) {
    for (final locale in locales) {
      await pumpScreenAt(
        tester,
        screenBuilder: screenBuilder,
        overrides: overrides,
        width: width,
        height: height,
        locale: locale,
        settle: settle,
      );
      expect(
        tester.takeException(),
        isNull,
        reason: 'width=$width locale=$locale',
      );
    }
  }
}
