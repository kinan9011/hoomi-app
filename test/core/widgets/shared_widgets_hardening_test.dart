import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show FlutterQuillLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/hoomi_color_picker_field.dart';
import 'package:hoomi_app/core/widgets/image_viewer/image_viewer.dart';
import 'package:hoomi_app/core/widgets/image_viewer/viewer_image.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/core/widgets/one_ui.dart';
import 'package:hoomi_app/core/widgets/quill_editor.dart';
import 'package:hoomi_app/core/widgets/safe_async_boundary.dart';
import 'package:hoomi_app/core/widgets/section_header.dart';
import 'package:hoomi_app/core/widgets/shimmer_box.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _app(
  Widget home, {
  Locale locale = const Locale('en'),
  Brightness brightness = Brightness.light,
  double textScale = 1,
  Size size = const Size(400, 800),
}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: const [
      ...AppLocalizations.localizationsDelegates,
      FlutterQuillLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    theme: AppTheme.buildTheme(
      state: AppearanceState(),
      brightness: brightness,
    ),
    home: Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(size: size, textScaler: TextScaler.linear(textScale)),
        child: home,
      ),
    ),
  );
}

void _setView(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

/// Pushes a route under the sheet so a stray second pop is observable.
Future<void> _openSheet(
  WidgetTester tester,
  Widget Function(BuildContext sheetContext) builder, {
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  await tester.pumpWidget(
    _app(
      locale: locale,
      textScale: textScale,
      Navigator(
        onGenerateRoute: (_) => MaterialPageRoute<void>(
          builder: (context) => Scaffold(
            body: Column(
              children: [
                const Text('HOME'),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => Scaffold(
                        body: Builder(
                          builder: (context) => TextButton(
                            onPressed: () => showModalBottomSheet<bool>(
                              context: context,
                              builder: builder,
                            ),
                            child: const Text('OPEN'),
                          ),
                        ),
                      ),
                    ),
                  ),
                  child: const Text('GO'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('GO'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('OPEN'));
  await tester.pumpAndSettle();
}

void main() {
  group('ConfirmDeleteSheet', () {
    testWidgets('default labels are localized (Arabic)', (tester) async {
      await _openSheet(
        tester,
        (_) => ConfirmDeleteSheet(
          icon: Icons.delete,
          title: 't',
          description: 'd',
          onConfirm: () {},
        ),
        locale: const Locale('ar'),
      );
      expect(find.text('حذف'), findsOneWidget);
      expect(find.text('إبقاء'), findsOneWidget);
      expect(find.text('Keep item'), findsNothing);
    });

    testWidgets('double tap on Delete runs onConfirm once and pops once', (
      tester,
    ) async {
      var calls = 0;
      await _openSheet(
        tester,
        (_) => ConfirmDeleteSheet(
          icon: Icons.delete,
          title: 't',
          description: 'd',
          onConfirm: () => calls++,
        ),
      );
      await tester.tap(find.text('Delete'));
      await tester.tap(find.text('Delete'), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(calls, 1);
      // The page that opened the sheet is still there.
      expect(find.text('OPEN'), findsOneWidget);
    });

    testWidgets(
      'onConfirm that pops the sheet itself does not pop the page below',
      (tester) async {
        await _openSheet(
          tester,
          (sheetContext) => ConfirmDeleteSheet(
            icon: Icons.delete,
            title: 't',
            description: 'd',
            // Pattern used by several recipe/printing callers.
            onConfirm: () => Navigator.pop(sheetContext, true),
          ),
        );
        await tester.tap(find.text('Delete'));
        await tester.pumpAndSettle();
        expect(find.byType(ConfirmDeleteSheet), findsNothing);
        expect(find.text('OPEN'), findsOneWidget);
      },
    );

    testWidgets('no overflow at textScale 2.0 on a small phone', (
      tester,
    ) async {
      _setView(tester, const Size(320, 568));
      await _openSheet(
        tester,
        (_) => ConfirmDeleteSheet(
          icon: Icons.delete,
          title: 'Delete this very long named collection of household things?',
          description:
              'This will permanently remove the item, its photos, history, '
              'reminders and every attachment. This cannot be undone.',
          onConfirm: () {},
        ),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('ErrorView shows a localized Retry when only onRetry is given', (
    tester,
  ) async {
    var retried = false;
    await tester.pumpWidget(
      _app(
        locale: const Locale('de'),
        Scaffold(
          body: ErrorView(message: 'x', onRetry: () => retried = true),
        ),
      ),
    );
    expect(find.text('Wiederholen'), findsOneWidget);
    await tester.tap(find.text('Wiederholen'));
    expect(retried, isTrue);
  });

  testWidgets('LoadingView announces a localized label by default', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(locale: const Locale('ar'), const Scaffold(body: LoadingView())),
    );
    expect(find.bySemanticsLabel(RegExp('جار')), findsOneWidget);
    handle.dispose();
  });

  testWidgets('SafeAsyncBoundary fallback error is localized', (tester) async {
    await tester.pumpWidget(
      _app(
        locale: const Locale('de'),
        Scaffold(
          body: SafeAsyncBoundary<String>(
            snapshot: const AsyncSnapshot.withError(
              ConnectionState.done,
              'boom',
            ),
            builder: (_, _) => const SizedBox(),
          ),
        ),
      ),
    );
    expect(
      find.text('Dieser Bereich konnte nicht geladen werden.'),
      findsOneWidget,
    );
    expect(find.textContaining('boom'), findsNothing);
  });

  group('HoomiOneUiSubmitBar', () {
    testWidgets('disables submit while submitting even if onSubmit is set', (
      tester,
    ) async {
      var submits = 0;
      await tester.pumpWidget(
        _app(
          Scaffold(
            bottomNavigationBar: HoomiOneUiSubmitBar(
              isSubmitting: true,
              submitLabel: 'Save',
              cancelLabel: 'Cancel',
              onCancel: () {},
              onSubmit: () => submits++,
            ),
          ),
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      final button = tester.widget<HButton>(
        find.byWidgetPredicate(
          (w) => w is HButton && w.kind == HButtonKind.primary,
        ),
      );
      expect(button.onPressed, isNull);
      expect(find.bySemanticsLabel('Save'), findsOneWidget);
      expect(submits, 0);
    });
  });

  testWidgets('ViewingHeader keeps its action at textScale 2.0', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        textScale: 2,
        Scaffold(
          body: SingleChildScrollView(
            child: HoomiOneUiViewingHeader(
              title: 'Expenses',
              subtitle: 'All your spending',
              action: IconButton(
                tooltip: 'Add',
                onPressed: () {},
                icon: const Icon(Icons.add),
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.byTooltip('Add'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('SectionHeader action is a >=48dp button', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _app(
        Scaffold(
          body: SectionHeader(
            label: 'Recent',
            actionLabel: 'See all',
            onAction: () => taps++,
          ),
        ),
      ),
    );
    final size = tester.getSize(find.byType(TextButton));
    expect(size.height, greaterThanOrEqualTo(48));
    expect(size.width, greaterThanOrEqualTo(48));
    await tester.tap(find.text('See all'));
    expect(taps, 1);
  });

  group('HoomiColorPickerField', () {
    test('malformed 3-digit hex falls back instead of crashing', () {
      expect(hexToHoomiColor('#ZZZ'), '#000000');
      expect(() => hexStringToColor('#ZZZ'), returnsNormally);
    });

    testWidgets('field meets the 48dp tap target', (tester) async {
      var changes = 0;
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: HoomiColorPickerField(
              value: '#1E88E5',
              onChanged: (_) => changes++,
            ),
          ),
        ),
      );
      expect(
        tester.getSize(find.byType(HoomiColorPickerField)).height,
        greaterThanOrEqualTo(48),
      );
    });
  });

  testWidgets('ShimmerBox picks up new colors (theme switch)', (tester) async {
    ColorFilter painted() =>
        tester.widget<ColorFiltered>(find.byType(ColorFiltered)).colorFilter;

    Widget box(Color c) => MediaQuery(
      data: const MediaQueryData(disableAnimations: true),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: ShimmerBox(
          baseColor: c,
          highlightColor: c,
          child: const SizedBox(width: 10, height: 10),
        ),
      ),
    );

    await tester.pumpWidget(box(Colors.red));
    await tester.pumpWidget(box(const Color(0xFF00FF00)));
    expect(
      painted(),
      const ColorFilter.mode(Color(0xFF00FF00), BlendMode.srcATop),
    );
    // Reduce-motion holds still, so the tree settles.
    await tester.pumpAndSettle();
  });

  testWidgets('Quill editor ignores an echoed delta and reports no change', (
    tester,
  ) async {
    var changes = 0;
    final delta = <dynamic>[
      {'insert': 'Hello\n'},
    ];
    Widget editor(List<dynamic> d) => _app(
      Scaffold(
        body: HoomiQuillEditor(initialDelta: d, onChanged: (_) => changes++),
      ),
    );
    await tester.pumpWidget(editor(delta));
    // Same content, new list instance — what a parent that stores the
    // emitted delta and rebuilds passes back.
    await tester.pumpWidget(
      editor(<dynamic>[
        {'insert': 'Hello\n'},
      ]),
    );
    // Genuinely new content (e.g. async prefill) is applied silently.
    await tester.pumpWidget(
      editor(<dynamic>[
        {'insert': 'World\n'},
      ]),
    );
    expect(tester.takeException(), isNull);
    expect(changes, 0);
    // Let flutter_quill's post-frame zero-duration timers drain.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 1));
  });

  group('ImageViewerScreen', () {
    testWidgets('many images show a counter instead of overflowing dots', (
      tester,
    ) async {
      _setView(tester, const Size(320, 640));
      await tester.pumpWidget(
        _app(
          ImageViewerScreen(
            images: [
              for (var i = 0; i < 30; i++)
                ViewerImage.url('https://example.com/$i.jpg'),
            ],
            initialIndex: 0,
          ),
        ),
      );
      expect(find.text('1 / 30'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('restores edge-to-edge system UI on close', (tester) async {
      final modes = <Object?>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'SystemChrome.setEnabledSystemUIMode') {
            modes.add(call.arguments);
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.pumpWidget(
        _app(
          const ImageViewerScreen(
            images: [ViewerImage.url('https://example.com/a.jpg')],
            initialIndex: 0,
          ),
        ),
      );
      await tester.pumpWidget(_app(const SizedBox()));
      expect(modes.last, 'SystemUiMode.edgeToEdge');
    });

    testWidgets('set-primary failure shows a message and keeps the viewer', (
      tester,
    ) async {
      var calls = 0;
      await tester.pumpWidget(
        _app(
          ImageViewerScreen(
            images: const [ViewerImage.url('https://example.com/a.jpg')],
            initialIndex: 0,
            onSetPrimary: () async {
              calls++;
              throw StateError('offline');
            },
          ),
        ),
      );
      await tester.tap(find.byIcon(Icons.star_border));
      await tester.pump();
      await tester.pump();
      expect(calls, 1);
      expect(find.text("Couldn't update the main photo"), findsOneWidget);
      expect(find.byType(ImageViewerScreen), findsOneWidget);
    });
  });
}
