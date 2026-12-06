// Wave 12 (12.5): shared setup for the redesign golden tests.
//
// - Fonts: Plus Jakarta Sans (static OFL weights 400–800 in `fonts/`,
//   the same files google_fonts fetches at runtime) is loaded with
//   [FontLoader], plus every family in the test FontManifest (Material
//   icons). No network: in tests `HoomiTypography` skips google_fonts and
//   the theme text falls back to Material's default family, so the font is
//   registered under that name too. Runtime font loading is untouched.
// - Clock: [HoomiClock] pinned to [kGoldenNow] (2026-10-19 09:00), the
//   Home Today clock ([attentionClockProvider]) too; Home's date/greeting
//   header (`DateTime.now()` in dashboard_screen.dart) is re-rendered with
//   the pinned date by [pinHomeHeader].
// - Motion: reduce motion on (the background blobs stand still).

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/network/connectivity_service.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/time/hoomi_clock.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/dashboard/home/today_attention_provider.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../../helpers/fake_network_image_http.dart';
import '../../helpers/shell_route_harness.dart' show OfflineAdapter;
import '../../helpers/still_background.dart';
import '../redesign_screens.dart';

/// Prototype artboards: phone and desktop.
const kGoldenPhone = Size(402, 874);
const kGoldenDesk = Size(1440, 900);

/// The pinned "now" of every golden.
final kGoldenNow = DateTime(2026, 10, 19, 9);

/// Frost (light) and Aurora (dark) presets, as the app applies them.
final kFrost = AppearanceState.presets[HoomiPreset.frost]!;
final kAurora = AppearanceState.presets[HoomiPreset.aurora]!;

const _fontDir = 'test/redesign/goldens/fonts';
const _jakarta = [
  'PlusJakartaSans-Regular.ttf',
  'PlusJakartaSans-Medium.ttf',
  'PlusJakartaSans-SemiBold.ttf',
  'PlusJakartaSans-Bold.ttf',
  'PlusJakartaSans-ExtraBold.ttf',
];

bool _fontsLoaded = false;

Future<void> _loadFonts() async {
  if (_fontsLoaded) return;
  _fontsLoaded = true;
  // The theme's text family in tests (Material's platform default, Roboto
  // on the test's Android platform) and the app's own family name.
  final family = ThemeData().textTheme.bodyMedium!.fontFamily!;
  for (final name in {family, 'Plus Jakarta Sans'}) {
    final loader = FontLoader(name);
    for (final file in _jakarta) {
      final bytes = File('$_fontDir/$file').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }
  // Icon fonts (MaterialIcons, CupertinoIcons) from the test asset bundle.
  final manifest =
      json.decode(await rootBundle.loadString('FontManifest.json'))
          as List<dynamic>;
  for (final entry in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(entry['family'] as String);
    for (final font in (entry['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
}

/// Call once at the top of a golden test file's `main`.
void setUpGoldens() {
  setUpAll(() async {
    registerRedesignFallbacks();
    PathProviderPlatform.instance = FakePathProviderPlatform();
    await _loadFonts();
  });
  setUp(() {
    disableGoogleFontsInTests();
    stillGlassBackground();
    HoomiClock.debugNow = () => kGoldenNow;
    addTearDown(() => HoomiClock.debugNow = null);
  });
}

final _boundary = GlobalKey();

/// Pumps [body] (behind [overrides]) at [size] in the [look] theme with the
/// app background, like `HoomiApp`. Frames are pumped by count, not
/// `pumpAndSettle` (spinners), so the result is deterministic.
Future<void> pumpGolden(
  WidgetTester tester, {
  required Widget Function() body,
  required List<Override> overrides,
  Size size = kGoldenPhone,
  AppearanceState? look,
}) async {
  final state = look ?? kFrost;
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: '/root',
    routes: [
      GoRoute(path: '/root', builder: (_, _) => body()),
      GoRoute(
        path: '/:rest(.*)',
        builder: (_, s) => Scaffold(body: Text('route ${s.uri}')),
      ),
    ],
  );
  addTearDown(router.dispose);
  final dio = Dio()..httpClientAdapter = OfflineAdapter();
  final dark = state.themeMode == ThemeMode.dark;
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: ProviderScope(
        key: UniqueKey(),
        overrides: [
          dioProvider.overrideWithValue(dio),
          currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
          wsEventStreamProvider.overrideWith(
            (ref) => const Stream<WsEvent>.empty(),
          ),
          onlineStatusProvider.overrideWith((ref) => Stream.value(true)),
          attentionClockProvider.overrideWithValue(() => kGoldenNow),
          appearanceNotifierProvider.overrideWith(
            (ref) => AppearanceNotifier(InMemoryServerStore())..state = state,
          ),
          ...overrides,
        ],
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.buildTheme(
            state: state,
            brightness: dark ? Brightness.dark : Brightness.light,
          ),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
          builder: (context, child) => GlassBackground(child: child!),
        ),
      ),
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Compares the whole window with `png/<name>.png`.
Future<void> expectGolden(String name) =>
    expectLater(find.byKey(_boundary), matchesGoldenFile('png/$name.png'));

/// Compares the bottom [height] px of the window with `png/<name>.png`
/// (the bottom bar over the screen behind it).
Future<void> expectBottomGolden(
  WidgetTester tester,
  String name, {
  double height = 128,
}) async {
  final image = await tester.runAsync(() async {
    final boundary =
        tester.renderObject(find.byKey(_boundary)) as RenderRepaintBoundary;
    final full = await boundary.toImage();
    final top = full.height - height;
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawImageRect(
      full,
      Rect.fromLTWH(0, top, full.width.toDouble(), height),
      Rect.fromLTWH(0, 0, full.width.toDouble(), height),
      Paint(),
    );
    final cropped = await recorder.endRecording().toImage(
      full.width,
      height.toInt(),
    );
    full.dispose();
    return cropped;
  });
  await expectLater(image!, matchesGoldenFile('png/$name.png'));
}

/// Home's header shows `DateTime.now()` (date + time-of-day greeting) and
/// dashboard_screen.dart has no clock seam yet: re-render those two texts
/// with [kGoldenNow]. ponytail: drop once that header reads `HoomiClock`.
Future<void> pinHomeHeader(WidgetTester tester, String? userName) async {
  final l10n = lookupAppLocalizations(const Locale('en'));
  final first = dashboardFirstName(userName);
  final now = DateTime.now();
  final swaps = {
    DateFormat.MMMMEEEEd('en').format(now): DateFormat.MMMMEEEEd(
      'en',
    ).format(kGoldenNow),
    dashboardGreeting(l10n, first, now): dashboardGreeting(
      l10n,
      first,
      kGoldenNow,
    ),
  }..removeWhere((real, pinned) => real == pinned);
  if (swaps.isEmpty) return;
  void swap() {
    for (final p in tester.renderObjectList<RenderParagraph>(
      find.byType(RichText),
    )) {
      final span = p.text;
      if (span is TextSpan && swaps.containsKey(span.text)) {
        p.text = TextSpan(text: swaps[span.text], style: span.style);
      }
    }
  }

  swap();
  await tester.pump();
  // A rebuild in that frame would have restored the real text.
  for (final p in tester.renderObjectList<RenderParagraph>(
    find.byType(RichText),
  )) {
    final text = p.text.toPlainText();
    expect(swaps.containsKey(text), isFalse, reason: 'unpinned "$text"');
  }
}

/// Unmounts the app so tickers and timers are disposed in-test.
Future<void> unmountGolden(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 5));
}

/// A golden [testWidgets]: real (blurred) shadows like the device, not the
/// flutter_test default of hard-edged ones; [body] should end with
/// [unmountGolden].
void testGolden(String description, WidgetTesterCallback body) {
  testWidgets(description, (tester) async {
    debugDisableShadows = false;
    try {
      await body(tester);
    } finally {
      debugDisableShadows = true;
    }
  });
}
