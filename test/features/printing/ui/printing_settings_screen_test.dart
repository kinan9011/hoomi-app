import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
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
    return CatalogSyncResult(
      synced: 0,
      fetchedAt: DateTime.utc(2026, 1, 1),
    );
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}


Widget _app(PrintingSettingsController controller, PrintingRepository repo) =>
  ProviderScope(
    overrides: [
      printingSettingsControllerProvider.overrideWith((ref) => controller),
      printingRepositoryProvider.overrideWithValue(repo),
    ],
    child: MaterialApp(
      // Disable Material 3 ripples so the test harness never tries to load
      // shaders/ink_sparkle.frag (asset bundling is off in tests).
      theme: ThemeData.light().copyWith(
        useMaterial3: false,
        splashFactory: NoSplash.splashFactory,
        extensions: [HoomiColors.light],
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const PrintingSettingsScreen(),
    ),
  );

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
    await tester.pumpWidget(_app(controller, repo));
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile).last).value,
      isTrue,
    );
  });

  testWidgets('opt-in confirmation appears when toggling externalCatalogEnabled ON',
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
    await tester.pumpWidget(_app(controller, repo));
    await tester.tap(find.byType(SwitchListTile).last);
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pump();
    // The opt-in confirmation dialog appears when externalCatalogEnabled
    // transitions OFF→ON. Cancel keeps the toggle off; we never invoke
    // the post-save sync flow because that triggers navigation which the
    // bare MaterialApp harness can't service.
    expect(find.text('Enable external catalog?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    expect(repo.last, isNull);
    controller.state = controller.state.copyWith(
      settings: const SettingsOut(externalCatalogEnabled: true),
    );
  });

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
    await tester.pumpWidget(_app(controller, repo));
    await tester.tap(find.byType(SwitchListTile).last);
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pump();
    // OFF→ON did not happen, so no opt-in dialog is shown.
    expect(find.text('Enable external catalog?'), findsNothing);
    expect(repo.last?.externalCatalogEnabled, isFalse);
  });

  testWidgets('autoArchiveEmpty toggle seeds from settings and PUTs new value',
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
    await tester.pumpWidget(_app(controller, repo));

    // Visual state matches the seeded value: first SwitchListTile is
    // autoArchive, last is externalCatalog.
    final autoArchiveTile = tester.widget<SwitchListTile>(
      find.byType(SwitchListTile).first,
    );
    expect(autoArchiveTile.value, isTrue);

    // Toggle off and save — repo should receive the new value via PUT.
    await tester.tap(find.byType(SwitchListTile).first);
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pump();

    expect(repo.last, isNotNull);
    expect(repo.last!.autoArchiveEmpty, isFalse);
    // PUT body uses backend field names; autoArchiveEmpty must be present.
    expect(repo.last!.toJson().containsKey('autoArchiveEmpty'), isTrue);
  });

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
    await tester.pumpWidget(_app(controller, repo));

    await tester.tap(find.byType(SwitchListTile).first);
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pump();

    // The mock repo echoes back a SettingsOut carrying the saved value; the
    // controller copies it into state, which means the next render reflects
    // the toggled position (no stale cache).
    expect(controller.state.settings?.autoArchiveEmpty, isFalse);
    final afterSaveTile = tester.widget<SwitchListTile>(
      find.byType(SwitchListTile).first,
    );
    expect(afterSaveTile.value, isFalse);
  });
}
