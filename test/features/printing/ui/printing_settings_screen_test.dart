import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_extra_field_defs_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_settings_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_settings_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Repo implements PrintingRepository {
  SettingsUpdate? last;
  @override
  Future<SettingsOut> updateSettings(
    SettingsUpdate request, {
    CancelToken? cancelToken,
  }) async {
    last = request;
    // Echo back the full SettingsUpdate so cache invalidation tests can
    // verify the loaded state reflects the toggled values.
    return SettingsOut(
      lowStockThreshold: request.lowStockThreshold ?? 0.10,
      analyticsWindowMonths: request.analyticsWindowMonths ?? 3,
      historyRetentionMonths: request.historyRetentionMonths ?? 12,
      autoArchiveEmpty: request.autoArchiveEmpty ?? true,
      externalCatalogEnabled: request.externalCatalogEnabled ?? false,
    );
  }

  @override
  Future<CatalogSyncResult> syncExternalCatalog({
    CancelToken? cancelToken,
  }) async {
    return CatalogSyncResult(synced: 0, fetchedAt: DateTime.utc(2026, 1, 1));
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _app(
  PrintingSettingsController controller,
  PrintingRepository repo, {
  Locale? locale,
}) => ProviderScope(
  overrides: [
    printingSettingsControllerProvider.overrideWith((ref) => controller),
    printingRepositoryProvider.overrideWithValue(repo),
  ],
  child: MaterialApp(
    // Disable Material 3 ripples so the test harness never tries to load
    // shaders/ink_sparkle.frag (asset bundling is off in tests).
    theme: ThemeData(
      useMaterial3: false,
      splashFactory: NoSplash.splashFactory,
      extensions: [HoomiColors.light],
    ),
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const PrintingSettingsScreen(),
  ),
);

/// Tall portrait surface so every toggle is on screen without scrolling.
void _tallSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(700, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('seeds external catalog toggle from settings', (tester) async {
    final repo = _Repo();
    final controller = PrintingSettingsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingSettingsStatus.loaded,
      settings: const SettingsOut(externalCatalogEnabled: true),
    );
    _tallSurface(tester);
    await tester.pumpWidget(_app(controller, repo));
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile).last).value,
      isTrue,
    );
  });

  testWidgets(
    'opt-in confirmation appears when toggling externalCatalogEnabled ON',
    (tester) async {
      final repo = _Repo();
      final controller = PrintingSettingsController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      controller.state = controller.state.copyWith(
        status: PrintingSettingsStatus.loaded,
        settings: const SettingsOut(externalCatalogEnabled: false),
      );
      _tallSurface(tester);
      await tester.pumpWidget(_app(controller, repo));
      await tester.tap(find.byType(SwitchListTile).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      // The opt-in confirmation dialog appears when externalCatalogEnabled
      // transitions OFF→ON. Cancel keeps the toggle off; we never invoke
      // the post-save sync flow because that triggers navigation which the
      // bare MaterialApp harness can't service.
      expect(find.text('Enable external catalog?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.last, isNull);
      controller.state = controller.state.copyWith(
        settings: const SettingsOut(externalCatalogEnabled: true),
      );
    },
  );

  testWidgets('toggling externalCatalogEnabled OFF skips confirmation', (
    tester,
  ) async {
    final repo = _Repo();
    final controller = PrintingSettingsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingSettingsStatus.loaded,
      settings: const SettingsOut(externalCatalogEnabled: true),
    );
    _tallSurface(tester);
    await tester.pumpWidget(_app(controller, repo));
    await tester.tap(find.byType(SwitchListTile).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    // OFF→ON did not happen, so no opt-in dialog is shown.
    expect(find.text('Enable external catalog?'), findsNothing);
    expect(repo.last?.externalCatalogEnabled, isFalse);
  });

  testWidgets(
    'autoArchiveEmpty toggle seeds from settings and PUTs new value',
    (tester) async {
      final repo = _Repo();
      final controller = PrintingSettingsController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      controller.state = controller.state.copyWith(
        status: PrintingSettingsStatus.loaded,
        settings: const SettingsOut(autoArchiveEmpty: true),
      );
      _tallSurface(tester);
      await tester.pumpWidget(_app(controller, repo));

      // Visual state matches the seeded value: first SwitchListTile is
      // autoArchive, last is externalCatalog.
      final autoArchiveTile = tester.widget<SwitchListTile>(
        find.byType(SwitchListTile).first,
      );
      expect(autoArchiveTile.value, isTrue);

      // Toggle off and save — repo should receive the new value via PUT.
      await tester.tap(find.byType(SwitchListTile).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(repo.last, isNotNull);
      expect(repo.last!.autoArchiveEmpty, isFalse);
      // PUT body uses backend field names; autoArchiveEmpty must be present.
      expect(repo.last!.toJson().containsKey('autoArchiveEmpty'), isTrue);
    },
  );

  testWidgets(
    'autoArchiveEmpty save invalidates cached settings — loaded state reflects new value',
    (tester) async {
      final repo = _Repo();
      final controller = PrintingSettingsController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      controller.state = controller.state.copyWith(
        status: PrintingSettingsStatus.loaded,
        settings: const SettingsOut(autoArchiveEmpty: true),
      );
      _tallSurface(tester);
      await tester.pumpWidget(_app(controller, repo));

      await tester.tap(find.byType(SwitchListTile).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      // The mock repo echoes back a SettingsOut carrying the saved value; the
      // controller copies it into state, which means the next render reflects
      // the toggled position (no stale cache).
      expect(controller.state.settings?.autoArchiveEmpty, isFalse);
      final afterSaveTile = tester.widget<SwitchListTile>(
        find.byType(SwitchListTile).first,
      );
      expect(afterSaveTile.value, isFalse);
    },
  );

  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets(
      'general tab fits a 360px phone at 1.5x text with unsaved banner '
      '(${locale.languageCode})',
      (tester) async {
        final repo = _Repo();
        final controller = PrintingSettingsController(
          repository: repo,
          cancelToken: CancelToken(),
        );
        controller.state = controller.state.copyWith(
          status: PrintingSettingsStatus.loaded,
          settings: const SettingsOut(),
        );
        tester.view.physicalSize = const Size(360, 1400);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(360, 1400),
              textScaler: TextScaler.linear(1.5),
            ),
            child: _app(controller, repo, locale: locale),
          ),
        );
        await tester.tap(find.byType(SwitchListTile).first);
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        final l10n = lookupAppLocalizations(locale);
        expect(find.text(l10n.printingSettingsUnsavedBanner), findsOne);
        expect(find.text(l10n.printingSettingsSave), findsOne);
      },
    );
  }

  testWidgets('leaving with unsaved changes asks to discard', (tester) async {
    final repo = _Repo();
    final controller = PrintingSettingsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingSettingsStatus.loaded,
      settings: const SettingsOut(),
    );
    _tallSurface(tester);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          printingSettingsControllerProvider.overrideWith((ref) => controller),
          printingRepositoryProvider.overrideWithValue(repo),
        ],
        child: MaterialApp(
          theme: ThemeData(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const PrintingSettingsScreen(),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(SwitchListTile).first);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Discard unsaved changes?'), findsOne);

    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.byType(PrintingSettingsScreen), findsOne);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Discard'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(PrintingSettingsScreen), findsNothing);
    expect(repo.last, isNull);
  });

  testWidgets('extra fields tab: localized type badge, fits 360px in German', (
    tester,
  ) async {
    final repo = _Repo();
    final settings = PrintingSettingsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    settings.state = settings.state.copyWith(
      status: PrintingSettingsStatus.loaded,
      settings: const SettingsOut(),
    );
    final defs = PrintingExtraFieldDefsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    defs.state = defs.state.copyWith(
      status: PrintingExtraFieldDefsStatus.loaded,
      defs: [
        ExtraFieldDefOut(
          id: 'd1',
          entityType: 'spool',
          name: 'Durchmesser der Filamentspule laut Hersteller',
          fieldType: 'multiselect',
          choices: const ['a', 'b'],
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        ),
      ],
    );
    tester.view.physicalSize = const Size(360, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const de = Locale('de');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          printingSettingsControllerProvider.overrideWith((ref) => settings),
          printingExtraFieldDefsControllerProvider.overrideWith((ref) => defs),
          printingRepositoryProvider.overrideWithValue(repo),
        ],
        child: MaterialApp(
          theme: ThemeData(extensions: [HoomiColors.light]),
          locale: de,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const MediaQuery(
            data: MediaQueryData(
              size: Size(360, 900),
              textScaler: TextScaler.linear(1.5),
            ),
            child: PrintingSettingsScreen(),
          ),
        ),
      ),
    );
    final l10n = lookupAppLocalizations(de);
    // Scrollable tab bar: the third tab starts off-screen on a phone.
    await tester.ensureVisible(
      find.text(l10n.printingSettingsExtraFieldsLabel),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.printingSettingsExtraFieldsLabel));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text(l10n.printingExtraFieldTypeMultiselect), findsOne);
    expect(find.text('multiselect'), findsNothing);
  });
}
