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
    return SettingsOut(
      externalCatalogEnabled: request.externalCatalogEnabled ?? false,
    );
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _app(PrintingSettingsController controller) => ProviderScope(
  overrides: [
    printingSettingsControllerProvider.overrideWith((ref) => controller),
  ],
  child: MaterialApp(
    theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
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
    await tester.pumpWidget(_app(controller));
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile).last).value,
      isTrue,
    );
  });

  testWidgets('toggle enables save and sends externalCatalogEnabled', (
    tester,
  ) async {
    final repo = _Repo();
    final controller = PrintingSettingsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingSettingsStatus.loaded,
      settings: const SettingsOut(externalCatalogEnabled: false),
    );
    await tester.pumpWidget(_app(controller));
    await tester.tap(find.byType(SwitchListTile).last);
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(repo.last?.externalCatalogEnabled, isTrue);
  });
}
